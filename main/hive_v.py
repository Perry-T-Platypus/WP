import configparser
import re
import json
import os
import mysql.connector
from django.http import JsonResponse
from hdfs import InsecureClient
from pyhive import hive
import csv
from util.configread import config_read
from util.CustomJSONEncoder import CustomJsonEncoder
from util.codes import normal_code, system_error_code
# 获取当前文件路径的根目录
parent_directory = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

hadoop_client = InsecureClient('http://hadoop1:9870', user='root')

dbtype, host, port, user, passwd, dbName, charset,hasHadoop = config_read(os.path.join(parent_directory,"config.ini"))

#将mysql里的相关表转成hive库里的表
def migrate_to_hive():

    mysql_conn = mysql.connector.connect(
        host=host,
        port=port,
        user=user,
        password=passwd,
        database=dbName
    )
    cursor = mysql_conn.cursor()

    hive_conn = hive.Connection(
        host='hadoop1',
        port=10000,
        username='root',
    )
    hive_cursor = hive_conn.cursor()
    #创建Hive数据库（如果不存在）
    hive_cursor.execute(f"CREATE DATABASE IF NOT EXISTS {dbName}")
    hive_cursor.execute(f"USE {dbName}")

    weather_table_path=f'/user/hive/warehouse/{dbName}.db/weather'
    #删除已有的hive表
    if hadoop_client.status(weather_table_path,strict=False):
        hadoop_client.delete(weather_table_path, recursive=True)
    # 在Hive中删除表
    weather_drop_table_query = f"""DROP TABLE weather"""
    hive_cursor.execute(weather_drop_table_query)
    cursor.execute("SELECT * FROM weather")
    weather_column_info = cursor.fetchall()
    #将数据写入 CSV 文件
    with open(os.path.join(parent_directory, "weather.csv"), 'w', newline='', encoding='utf-8') as csvfile:
        writer = csv.writer(csvfile)
        # 写入数据行
        for row in weather_column_info:
            writer.writerow(row)
    cursor.execute("DESCRIBE weather")
    weather_column_info = cursor.fetchall()
    create_table_query = "CREATE TABLE IF NOT EXISTS weather ("
    for column, data_type, _, _, _, _ in weather_column_info:
        match = re.match(r'(\w+)(\(\d+\))?', data_type)
        mysql_type = match.group(1)
        hive_data_type = get_hive_type(mysql_type)
        create_table_query += f"{column} {hive_data_type}, "
    weather_create_table_query = create_table_query[:-2] + ") row format delimited fields terminated by ','"
    hive_cursor.execute(weather_create_table_query)
    # 上传映射文件
    weather_hdfs_csv_path = f'/user/hive/warehouse/{dbName}.db/weather'
    hadoop_client.upload(weather_hdfs_csv_path, os.path.join(parent_directory, "weather.csv"))
    cursor.close()
    mysql_conn.close()
    hive_cursor.close()
    hive_conn.close()

#转换成hive的类型
def get_hive_type(mysql_type):
    type_mapping = {
        'INT': 'INT',
        'BIGINT': 'BIGINT',
        'FLOAT': 'FLOAT',
        'DOUBLE': 'DOUBLE',
        'DECIMAL': 'DECIMAL',
        'VARCHAR': 'STRING',
        'TEXT': 'STRING',
    }
    if isinstance(mysql_type, str):
        mysql_type = mysql_type.upper()
    return type_mapping.get(str(mysql_type), 'STRING')

#执行hive查询
def hive_query():
    # 连接到Hive服务器
    conn = hive.Connection(host='hadoop1', port=10000, username='root',database=dbName)
    # 创建一个游标对象
    cursor = conn.cursor()
    try:

        #定义Hive查询语句
        wind_query = "SELECT COUNT(*) AS total, wind FROM weather GROUP BY wind"
        # 执行Hive查询语句
        cursor.execute(wind_query)
        # 获取查询结果
        wind_results = cursor.fetchall()
        wind_json_list=[]
        for row in wind_results:
            wind_json_list.append({"wind":row[1],"total":row[0]})
        #将JSON数据写入文件
        with open(os.path.join(parent_directory, "weather_groupwind.json"), 'w', encoding='utf-8') as f:
            json.dump(wind_json_list, f, ensure_ascii=False, indent=4)

        where = ' WHERE 1 = 1 '
        city_query = f'''SELECT `city`, ROUND(SUM(`low`), 2) AS `total`
            FROM weather {where} GROUP BY `city`'''
        #执行Hive查询语句
        cursor.execute(city_query)
        # 获取查询结果
        city_results = cursor.fetchall()
        city_json_list=[]
        for row in city_results:
            city_json_list.append({"city":row[0],"total":row[1]})
        #将JSON数据写入文件
        with open(os.path.join(parent_directory, "weather_valuecitylow.json"), 'w', encoding='utf-8') as f:
            json.dump(city_json_list, f, ensure_ascii=False, indent=4)
        where = ' WHERE 1 = 1 '
        city_query = f'''SELECT `city`, ROUND(SUM(`height`), 2) AS `total`
            FROM weather {where} GROUP BY `city`'''
        #执行Hive查询语句
        cursor.execute(city_query)
        # 获取查询结果
        city_results = cursor.fetchall()
        city_json_list=[]
        for row in city_results:
            city_json_list.append({"city":row[0],"total":row[1]})
        #将JSON数据写入文件
        with open(os.path.join(parent_directory, "weather_valuecityheight.json"), 'w', encoding='utf-8') as f:
            json.dump(city_json_list, f, ensure_ascii=False, indent=4)
        where = ' WHERE 1 = 1 '
        city_query = f'''SELECT `city`, ROUND(SUM(`temperature`), 2) AS `total`
            FROM weather {where} GROUP BY `city`'''
        #执行Hive查询语句
        cursor.execute(city_query)
        # 获取查询结果
        city_results = cursor.fetchall()
        city_json_list=[]
        for row in city_results:
            city_json_list.append({"city":row[0],"total":row[1]})
        #将JSON数据写入文件
        with open(os.path.join(parent_directory, "weather_valuecitytemperature.json"), 'w', encoding='utf-8') as f:
            json.dump(city_json_list, f, ensure_ascii=False, indent=4)
        where = ' WHERE 1 = 1 '
        city_query = f'''SELECT `city`, ROUND(SUM(`pm`), 2) AS `total`
            FROM weather {where} GROUP BY `city`'''
        #执行Hive查询语句
        cursor.execute(city_query)
        # 获取查询结果
        city_results = cursor.fetchall()
        city_json_list=[]
        for row in city_results:
            city_json_list.append({"city":row[0],"total":row[1]})
        #将JSON数据写入文件
        with open(os.path.join(parent_directory, "weather_valuecitypm.json"), 'w', encoding='utf-8') as f:
            json.dump(city_json_list, f, ensure_ascii=False, indent=4)
    except Exception as e:
         print(f"An error occurred: {e}")
    finally:
        # 关闭游标和连接
        cursor.close()
        conn.close()

    # hive分析
def hive_analyze(request):
    if request.method in ["POST", "GET"]:
        msg = {"code": normal_code, "msg": "成功", "data": {}}
        try:
            migrate_to_hive()
            hive_query()
            return JsonResponse(msg, encoder=CustomJsonEncoder)
        except Exception as e:
            msg['code'] = system_error_code
            msg['msg'] = f"发生错误：{e}"
            return JsonResponse(msg, encoder=CustomJsonEncoder)



