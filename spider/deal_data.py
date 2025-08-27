import pandas as pd

def add_favorite_column(csv_file_path):
    # 读取 CSV 文件
    df = pd.read_csv(csv_file_path)

    # 插入一列收藏数值，默认值为 0
    df['storeupnum'] = 0

    # 保存修改后的数据到新的 CSV 文件
    new_csv_file_path = csv_file_path.replace('.csv', '_new.csv')
    df.to_csv(new_csv_file_path, index=False)

    print(f"处理完成，新文件保存为 {new_csv_file_path}")

# 使用示例
csv_file_path = '054210w5_weather.csv'
add_favorite_column(csv_file_path)