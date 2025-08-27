const base = {
    get() {
        return {
            url : "http://localhost:8080/djangotp57o43m/",
            name: "djangotp57o43m",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/front/dist/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "天气预测与可视化分析系统设计与实现"
        } 
    }
}
export default base
