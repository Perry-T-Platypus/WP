# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## 项目概览

这是一个天气预测与可视化分析系统，采用Django后端和Vue.js前端架构，集成了大数据处理和机器学习预测能力。系统提供天气数据采集、存储、分析、预测和可视化展示功能。

## 核心开发命令

### 系统初始化和运行
```bash
# 初始化项目（安装依赖 + 数据库设置）
./安装.bat

# 运行后端服务器 (Django在8080端口)
./运行.bat
# 等价于：python manage.py runserver --insecure 127.0.0.1:8080 --noreload

# 初始化Hive大数据库
./初始化hive数据库.bat
```

### 前端开发
```bash
# 进入前端目录并安装依赖
cd templates/front
./install.bat   # cnpm install

# 运行开发服务器
./run.bat       # cnpm run serve

# 构建生产版本
cnpm run build
```

### 管理后台前端
```bash
# 进入管理后台目录
cd templates/front/admin
cnpm install
cnpm run serve  # 开发模式
cnpm run build  # 生产构建
```

### 数据爬取
```bash
cd spider
python run.py   # 运行天气数据爬虫
```

## 核心架构

### 天气预测系统架构
该系统采用**多层预测分析架构**：
- **数据采集层**: Scrapy爬虫实时采集天气数据
- **数据存储层**: MySQL存储实时数据，Hive存储历史分析数据
- **预测算法层**: 使用TensorFlow/Keras、scikit-learn进行机器学习预测
- **可视化层**: Echarts提供丰富的图表展示

### 数据库架构
- **MySQL**: 存储实时天气数据、用户数据、系统配置
- **Hive**: 大数据分析存储，通过`main/hive_v.py`从MySQL同步数据
- **HDFS**: 分布式文件存储，配合Hadoop生态系统进行大规模数据处理

数据库配置通过`config.ini`统一管理，支持MySQL和Hive双存储架构。

### 后端架构模式

#### 动态URL生成系统
`main/urls.py`实现了**自动化CRUD路由生成**，为每个模型自动创建：
- 标准CRUD端点：`/{model}/page`, `/{model}/save`, `/{model}/info/{id}`
- 认证端点：`/{model}/login`, `/{model}/register`, `/{model}/logout`  
- 特殊功能端点：`/{model}/security`, `/{model}/thumbsup`, `/{model}/vote`

#### 预测模型映射
核心预测相关模型：
- `Weather_v.py` → 实时天气数据处理，包含分析接口
- `Weatherforecast_v.py` → 天气预测模型，支持SARIMAX时间序列预测
- `News_v.py` → 天气资讯管理
- `Yonghu_v.py` → 用户管理和个性化设置

#### 中间件架构
- `xmiddleware/xparam.py`: 请求参数处理
- `xmiddleware/xauth.py`: 认证和权限控制
- `xmiddleware/hive_middleware.py`: 大数据处理中间件

### 前端可视化架构
系统提供**双界面可视化**：

1. **用户界面** (`templates/front/src/`): 
   - 天气数据展示和查询
   - 预测结果可视化
   - 个性化天气订阅

2. **分析后台** (`templates/front/admin/src/`):
   - 数据管理和分析工具
   - 预测模型调参界面
   - Echarts数据可视化仪表板

### 大数据预测处理架构

#### 预测数据流水线
1. **数据采集**: Scrapy爬虫 (`spider/`) 持续采集天气数据
2. **数据预处理**: pandas、numpy进行数据清洗和特征工程
3. **模型训练**: TensorFlow/Keras训练深度学习预测模型
4. **预测分析**: scikit-learn进行统计分析和时间序列预测
5. **结果存储**: 预测结果存入weatherforecast表
6. **可视化展示**: 前端Echarts展示预测图表

#### 预测算法集成
- `util/spark_func.py`: Spark分布式机器学习
- TensorFlow 2.11.0: 深度学习天气预测模型
- scikit-learn 1.0.2: 传统机器学习算法
- 时间序列分析: SARIMAX模型用于天气趋势预测

## 关键配置

### 数据库配置 (`config.ini`)
```ini
[sql]
type = mysql
host = 127.0.0.1  
port = 3306
user = root
passwd = 12345678
db = djangotp57o43m
charset = utf8
hasHadoop = hive    # 启用Hadoop大数据分析
```

### Django预测系统设置
- **线程池**: 20个并发线程处理预测请求
- **数据库连接池**: 60秒连接复用，优化预测性能
- **缓存系统**: 预测结果缓存，提高响应速度

## 核心预测功能端点

### 天气数据分析API
- `/weather/value/{xColumnName}/{yColumnName}/{timeStatType}`: 时间序列趋势分析
- `/weather/group/{columnName}`: 气象要素分组统计
- `/weather/count`: 数据统计和质量分析

### 天气预测API  
- `/weatherforecast/forecast`: 基于机器学习的天气预测
- `/weatherforecast/sarimax`: SARIMAX时间序列预测模型

### 大数据分析API
- `/hive/analyze`: Hive大数据分析接口
- `/weather/valueMul/{xColumnName}`: 多维数据分析
- 可视化数据接口支持Echarts图表渲染

## 预测模型特性

### 智能推荐系统
- 支持基于用户行为的个性化天气推荐
- 点击时间跟踪，优化推荐算法
- 收藏和点赞功能，提升用户体验

### 数据质量保证
- 自动数据清洗和异常值检测
- 多数据源交叉验证
- 预测结果置信度评估

## Docker部署架构

项目设计支持完整Docker容器化部署，适合WSL环境：
- Django预测服务容器
- MySQL数据库容器  
- Hadoop/Hive大数据分析集群
- Redis缓存容器
- 前端可视化服务容器

## 开发注意事项

### 预测系统特性
- 支持多种预测算法，可根据数据特征自动选择最优模型
- 预测结果实时更新，支持流式数据处理
- 集成可视化组件，预测结果直接图表展示

### 性能优化
- 预测计算采用异步处理，避免阻塞用户界面
- 大数据分析使用Spark分布式计算，提升处理效率
- 前端可视化组件懒加载，优化页面响应速度