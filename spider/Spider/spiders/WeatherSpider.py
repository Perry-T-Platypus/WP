# # -*- coding: utf-8 -*-

# 数据爬取文件

import scrapy
import pymysql
import pymssql
from ..items import WeatherItem
import time
from datetime import datetime,timedelta
import datetime as formattime
import re
import random
import platform
import json
import os
import urllib
from urllib.parse import urlparse
import requests
import emoji
import numpy as np
import pandas as pd
from sqlalchemy import create_engine
from selenium.webdriver import ChromeOptions, ActionChains
from scrapy.http import TextResponse
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.support.wait import WebDriverWait
# 城市天气
class WeatherSpider(scrapy.Spider):
    name = 'weatherSpider'
    spiderUrl = 'https://www.tianqi.com/zhuhai/15/;https://www.tianqi.com/guangzhou/15/;https://www.tianqi.com/dongguan/15/;https://www.tianqi.com/foshan/15/;https://www.tianqi.com/shenzhen/15/;https://www.tianqi.com/jiangmen/15/;https://www.tianqi.com/zhongshan/15/;https://www.tianqi.com/huizhou/15/;https://www.tianqi.com/jiangmen/15/;https://www.tianqi.com/zhaoqing/15/;https://www.tianqi.com/hongkong/15/'
    start_urls = spiderUrl.split(";")
    protocol = ''
    hostname = ''
    realtime = False


    def __init__(self,realtime=False,*args, **kwargs):
        super().__init__(*args, **kwargs)
        self.realtime = realtime=='true'

    def start_requests(self):

        plat = platform.system().lower()
        if not self.realtime and (plat == 'linux' or plat == 'windows'):
            connect = self.db_connect()
            cursor = connect.cursor()
            if self.table_exists(cursor, '054210w5_weather') == 1:
                cursor.close()
                connect.close()
                self.temp_data()
                return
        pageNum = 1 + 1

        for url in self.start_urls:
            if '{}' in url:
                for page in range(1, pageNum):

                    next_link = url.format(page)
                    yield scrapy.Request(
                        url=next_link,
                        callback=self.parse
                    )
            else:
                yield scrapy.Request(
                    url=url,
                    callback=self.parse
                )

    # 列表解析
    def parse(self, response):
        _url = urlparse(self.spiderUrl)
        self.protocol = _url.scheme
        self.hostname = _url.netloc
        plat = platform.system().lower()
        if not self.realtime and (plat == 'linux' or plat == 'windows'):
            connect = self.db_connect()
            cursor = connect.cursor()
            if self.table_exists(cursor, '054210w5_weather') == 1:
                cursor.close()
                connect.close()
                self.temp_data()
                return
        list = response.xpath('''//ul[@class="weaul"]/li[not(contains(@class, 'wkbefore'))]''')
        for item in list:
            fields = WeatherItem()

            if '(.*?)' in '''div.weaul_q span.fl::text''':
                try:
                    fields["datetime"] = str("2024-"+ re.findall(r'''div.weaul_q span.fl::text''', item.extract(), re.DOTALL)[0].strip())

                except:
                    pass
            else:
                try:
                    fields["datetime"] = str("2024-"+ self.remove_html(item.css('''div.weaul_q span.fl::text''').extract_first()))

                except:
                    pass
            if '(.*?)' in '''div.weaul_z::text''':
                try:
                    fields["weather"] = str( re.findall(r'''div.weaul_z::text''', item.extract(), re.DOTALL)[0].strip())

                except:
                    pass
            else:
                try:
                    fields["weather"] = str( self.remove_html(item.css('''div.weaul_z::text''').extract_first()))

                except:
                    pass
            if '(.*?)' in '''div.weaul_z span:nth-child(1)::text''':
                try:
                    fields["low"] = int( re.findall(r'''div.weaul_z span:nth-child(1)::text''', item.extract(), re.DOTALL)[0].strip())
                except:
                    pass
            else:
                try:
                    fields["low"] = int( self.remove_html(item.css('div.weaul_z span:nth-child(1)::text').extract_first()))
                except:
                    pass
            if '(.*?)' in '''div.weaul_z span:nth-child(2)::text''':
                try:
                    fields["height"] = int( re.findall(r'''div.weaul_z span:nth-child(2)::text''', item.extract(), re.DOTALL)[0].strip())
                except:
                    pass
            else:
                try:
                    fields["height"] = int( self.remove_html(item.css('div.weaul_z span:nth-child(2)::text').extract_first()))
                except:
                    pass
            if '(.*?)' in '''a::attr(href)''':
                try:
                    fields["laiyuan"] = str("https://www.tianqi.com"+ re.findall(r'''a::attr(href)''', item.extract(), re.DOTALL)[0].strip())

                except:
                    pass
            else:
                try:
                    fields["laiyuan"] = str("https://www.tianqi.com"+ self.remove_html(item.css('''a::attr(href)''').extract_first()))

                except:
                    pass
            detailUrlRule = item.xpath('''.//a/@href''').extract_first()
            detailUrlRule ="https://www.tianqi.com"+ detailUrlRule 
            if self.protocol in detailUrlRule or detailUrlRule.startswith('http'):
                pass
            elif detailUrlRule.startswith('//'):
                detailUrlRule = self.protocol + ':' + detailUrlRule
            elif detailUrlRule.startswith('/'):
                detailUrlRule = self.protocol + '://' + self.hostname + detailUrlRule
            else:
                detailUrlRule = self.protocol + '://' + self.hostname + '/' + detailUrlRule
            yield scrapy.Request(url=detailUrlRule, meta={'fields': fields},  callback=self.detail_parse, dont_filter=True)

    # 详情解析
    def detail_parse(self, response):
        fields = response.meta['fields']
        try:
            fields["temperature"] = int( response.xpath('''.//dl[@class="weather_info"]//dd[@class="shidu"]//b[contains(text(),"湿度：")]//text() | .//div[@class="tips_pretext"]//span[@class="gold" and contains(text(),"湿度")]//text()''').extract()[0].strip().replace("湿度","").replace("：","").replace("%",""))
        except:
            pass
        try:
            fields["wind"] = str( response.xpath('''.//dl[@class="weather_info"]//dd[@class="shidu"]//b[contains(text(),"风向：")]//text() | .//div[@class="tips_pretext"]//span[@class="gold" and contains(text(),"风 ")]//text()''').extract()[0].strip().replace("风向：",""))

        except:
            pass
        try:
            fields["ultravioletlight"] = str( response.xpath('''.//dl[@class="weather_info"]//dd[@class="shidu"]//b[contains(text(),"紫外线：")]//text() | //div[@class='tips_pretext']//text()[contains(., '紫外线')]/following::span[1]/text()''').extract()[0].strip().replace("紫外线：",""))

        except:
            pass
        try:
            if '(.*?)' in '''dd.kongqi h5::text,div.tempbox_left span:nth-child(3)::text''':
                fields["airquality"] = str( re.findall(r'''dd.kongqi h5::text,div.tempbox_left span:nth-child(3)::text''', response.text, re.S)[0].strip().replace("空气质量：","").replace(" ",""))

            else:
                fields["airquality"] = ' '.join(response.css('''dd.kongqi h5::text,div.tempbox_left span:nth-child(3)::text''').extract()).replace("空气质量：","").replace(" ","")
        except:
            pass
        try:
            if '(.*?)' in '''dd.kongqi h6::text''':
                fields["pm"] = int( re.findall(r'''dd.kongqi h6::text''', response.text, re.S)[0].strip().replace("PM: ",""))
            else:
                if 'pm' != 'xiangqing' and 'pm' != 'detail' and 'pm' != 'pinglun' and 'pm' != 'zuofa':
                    fields["pm"] = int( self.remove_html(response.css('''dd.kongqi h6::text''').extract_first()).replace("PM: ",""))
                else:
                    try:
                        fields["pm"] = int( emoji.demojize(response.css('''dd.kongqi h6::text''').extract_first()).replace("PM: ",""))
                    except:
                        pass
        except:
            pass
        try:
            if '(.*?)' in '''dl.weather_info dd.name h2::text,div.zixun_caltitle h1::text''':
                fields["city"] = str( re.findall(r'''dl.weather_info dd.name h2::text,div.zixun_caltitle h1::text''', response.text, re.S)[0].strip()[:2])

            else:
                if 'city' != 'xiangqing' and 'city' != 'detail' and 'city' != 'pinglun' and 'city' != 'zuofa':
                    fields["city"] = str( self.remove_html(response.css('''dl.weather_info dd.name h2::text,div.zixun_caltitle h1::text''').extract_first())[:2])

                else:
                    try:
                        fields["city"] = str( emoji.demojize(response.css('''dl.weather_info dd.name h2::text,div.zixun_caltitle h1::text''').extract_first())[:2])

                    except:
                        pass
        except:
            pass
        return fields

    # 数据清洗
    def pandas_filter(self):
        engine = create_engine('mysql+pymysql://root:12345678@localhost/djangotp57o43m?charset=UTF8MB4')
        df = pd.read_sql('select * from weather limit 50', con = engine)

        # 重复数据过滤
        df.duplicated()
        df.drop_duplicates()

        #空数据过滤
        df.isnull()
        df.dropna()

        # 填充空数据
        df.fillna(value = '暂无')

        # 异常值过滤

        # 滤出 大于800 和 小于 100 的
        a = np.random.randint(0, 1000, size = 200)
        cond = (a<=800) & (a>=100)
        a[cond]

        # 过滤正态分布的异常值
        b = np.random.randn(100000)
        # 3σ过滤异常值，σ即是标准差
        cond = np.abs(b) > 3 * 1
        b[cond]

        # 正态分布数据
        df2 = pd.DataFrame(data = np.random.randn(10000,3))
        # 3σ过滤异常值，σ即是标准差
        cond = (df2 > 3*df2.std()).any(axis = 1)
        # 不满⾜条件的⾏索引
        index = df2[cond].index
        # 根据⾏索引，进⾏数据删除
        df2.drop(labels=index,axis = 0)

    # 去除多余html标签
    def remove_html(self, html):
        if html == None:
            return ''
        pattern = re.compile(r'<[^>]+>', re.S)
        return pattern.sub('', html).strip()

    # 数据库连接
    def db_connect(self):
        type = self.settings.get('TYPE', 'mysql')
        host = self.settings.get('HOST', 'localhost')
        port = int(self.settings.get('PORT', 3306))
        user = self.settings.get('USER', 'root')
        password = self.settings.get('PASSWORD', '12345678')

        try:
            database = self.databaseName
        except:
            database = self.settings.get('DATABASE', '')

        if type == 'mysql':
            connect = pymysql.connect(host=host, port=port, db=database, user=user, passwd=password, charset='utf8')
        else:
            connect = pymssql.connect(host=host, user=user, password=password, database=database)
        return connect

    # 断表是否存在
    def table_exists(self, cursor, table_name):
        cursor.execute("show tables;")
        tables = [cursor.fetchall()]
        table_list = re.findall('(\'.*?\')',str(tables))
        table_list = [re.sub("'",'',each) for each in table_list]

        if table_name in table_list:
            return 1
        else:
            return 0

    # 数据缓存源
    def temp_data(self):

        connect = self.db_connect()
        cursor = connect.cursor()
        sql = '''
            insert into `weather`(
                id
                ,datetime
                ,weather
                ,low
                ,height
                ,temperature
                ,wind
                ,ultravioletlight
                ,airquality
                ,pm
                ,city
                ,laiyuan
            )
            select
                id
                ,datetime
                ,weather
                ,low
                ,height
                ,temperature
                ,wind
                ,ultravioletlight
                ,airquality
                ,pm
                ,city
                ,laiyuan
            from `054210w5_weather`
            where(not exists (select
                id
                ,datetime
                ,weather
                ,low
                ,height
                ,temperature
                ,wind
                ,ultravioletlight
                ,airquality
                ,pm
                ,city
                ,laiyuan
            from `weather` where
                `weather`.id=`054210w5_weather`.id
            ))
            order by rand()
            limit 50;
        '''

        cursor.execute(sql)
        connect.commit()
        connect.close()
