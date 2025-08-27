# 数据容器文件

import scrapy

class SpiderItem(scrapy.Item):
    pass

class WeatherItem(scrapy.Item):
    # 时间日期
    datetime = scrapy.Field()
    # 天气
    weather = scrapy.Field()
    # 最低温
    low = scrapy.Field()
    # 最高温
    height = scrapy.Field()
    # 温度%
    temperature = scrapy.Field()
    # 风向
    wind = scrapy.Field()
    # 紫外线
    ultravioletlight = scrapy.Field()
    # 空气质量
    airquality = scrapy.Field()
    # PM
    pm = scrapy.Field()
    # 城市
    city = scrapy.Field()
    # 来源
    laiyuan = scrapy.Field()

