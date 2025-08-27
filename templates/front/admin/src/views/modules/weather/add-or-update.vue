<template>
	<div class="addEdit-block">
		<el-form
			class="add-update-preview"
			ref="ruleForm"
			:model="ruleForm"
			:rules="rules"
			label-width="180px"
		>
			<template >
				<el-form-item class="input" v-if="type!='info'"  label="城市" prop="city" >
					<el-input v-model="ruleForm.city" placeholder="城市" clearable  :readonly="ro.city"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="城市" prop="city" >
					<el-input v-model="ruleForm.city" placeholder="城市" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="时间日期" prop="datetime" >
					<el-input v-model="ruleForm.datetime" placeholder="时间日期" clearable  :readonly="ro.datetime"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="时间日期" prop="datetime" >
					<el-input v-model="ruleForm.datetime" placeholder="时间日期" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="天气" prop="weather" >
					<el-input v-model="ruleForm.weather" placeholder="天气" clearable  :readonly="ro.weather"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="天气" prop="weather" >
					<el-input v-model="ruleForm.weather" placeholder="天气" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="最低温" prop="low" >
					<el-input v-model.number="ruleForm.low" placeholder="最低温" clearable  :readonly="ro.low"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="最低温" prop="low" >
					<el-input v-model="ruleForm.low" placeholder="最低温" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="最高温" prop="height" >
					<el-input v-model.number="ruleForm.height" placeholder="最高温" clearable  :readonly="ro.height"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="最高温" prop="height" >
					<el-input v-model="ruleForm.height" placeholder="最高温" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="温度%" prop="temperature" >
					<el-input v-model.number="ruleForm.temperature" placeholder="温度%" clearable  :readonly="ro.temperature"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="温度%" prop="temperature" >
					<el-input v-model="ruleForm.temperature" placeholder="温度%" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="风向" prop="wind" >
					<el-input v-model="ruleForm.wind" placeholder="风向" clearable  :readonly="ro.wind"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="风向" prop="wind" >
					<el-input v-model="ruleForm.wind" placeholder="风向" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="紫外线" prop="ultravioletlight" >
					<el-input v-model="ruleForm.ultravioletlight" placeholder="紫外线" clearable  :readonly="ro.ultravioletlight"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="紫外线" prop="ultravioletlight" >
					<el-input v-model="ruleForm.ultravioletlight" placeholder="紫外线" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="空气质量" prop="airquality" >
					<el-input v-model="ruleForm.airquality" placeholder="空气质量" clearable  :readonly="ro.airquality"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="空气质量" prop="airquality" >
					<el-input v-model="ruleForm.airquality" placeholder="空气质量" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="PM" prop="pm" >
					<el-input v-model.number="ruleForm.pm" placeholder="PM" clearable  :readonly="ro.pm"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="PM" prop="pm" >
					<el-input v-model="ruleForm.pm" placeholder="PM" readonly></el-input>
				</el-form-item>
				<el-form-item class="input" v-if="type!='info'"  label="来源" prop="laiyuan" >
					<el-input v-model="ruleForm.laiyuan" placeholder="来源" clearable  :readonly="ro.laiyuan"></el-input>
				</el-form-item>
				<el-form-item v-else class="input" label="来源" prop="laiyuan" >
					<el-input v-model="ruleForm.laiyuan" placeholder="来源" readonly></el-input>
				</el-form-item>
			</template>
			<el-form-item class="btn">
				<el-button class="btn3"  v-if="type!='info'" type="success" @click="onSubmit">
					<span class="icon iconfont icon-xihuan"></span>
					提交
				</el-button>
				<el-button class="btn4" v-if="type!='info'" type="success" @click="back()">
					<span class="icon iconfont icon-xihuan"></span>
					取消
				</el-button>
				<el-button class="btn5" v-if="type=='info'" type="success" @click="back()">
					<span class="icon iconfont icon-xihuan"></span>
					返回
				</el-button>
			</el-form-item>
		</el-form>
    

	</div>
</template>
<script>
	import { 
		isIntNumer,
		isURL,
	} from "@/utils/validate";
	export default {
		data() {
			var validateUrl = (rule, value, callback) => {
				if(!value){
					callback();
				} else if (!isURL(value)) {
					callback(new Error("请输入正确的URL地址"));
				} else {
					callback();
				}
			};
			var validateIntNumber = (rule, value, callback) => {
				if(!value){
					callback();
				} else if (!isIntNumer(value)) {
					callback(new Error("请输入整数"));
				} else {
					callback();
				}
			};
			return {
				id: '',
				type: '',
			
			
				ro:{
					city : false,
					datetime : false,
					weather : false,
					low : false,
					height : false,
					temperature : false,
					wind : false,
					ultravioletlight : false,
					airquality : false,
					pm : false,
					laiyuan : false,
					storeupnum : false,
				},
			
				ruleForm: {
					city: '',
					datetime: '',
					weather: '',
					low: '',
					height: '',
					temperature: '',
					wind: '',
					ultravioletlight: '',
					airquality: '',
					pm: '',
					laiyuan: '',
				},
		

				rules: {
					city: [
					],
					datetime: [
					],
					weather: [
					],
					low: [
						{ validator: validateIntNumber, trigger: 'blur' },
					],
					height: [
						{ validator: validateIntNumber, trigger: 'blur' },
					],
					temperature: [
						{ validator: validateIntNumber, trigger: 'blur' },
					],
					wind: [
					],
					ultravioletlight: [
					],
					airquality: [
					],
					pm: [
						{ validator: validateIntNumber, trigger: 'blur' },
					],
					laiyuan: [
						{ validator: validateUrl, trigger: 'blur' },
					],
					storeupnum: [
						{ validator: validateIntNumber, trigger: 'blur' },
					],
				},
			};
		},
		props: ["parent"],
		computed: {



		},
		components: {
		},
		created() {
		},
		methods: {
			// 下载
			download(file){
				window.open(`${file}`)
			},
			// 初始化
			init(id,type) {
				if (id) {
					this.id = id;
					this.type = type;
				}
				if(this.type=='info'||this.type=='else'){
					this.info(id);
				}else if(this.type=='logistics'){
					this.logistics=false;
					this.info(id);
				}else if(this.type=='cross'){
					var obj = this.$storage.getObj('crossObj');
					for (var o in obj){
						if(o=='city'){
							this.ruleForm.city = obj[o];
							this.ro.city = true;
							continue;
						}
						if(o=='datetime'){
							this.ruleForm.datetime = obj[o];
							this.ro.datetime = true;
							continue;
						}
						if(o=='weather'){
							this.ruleForm.weather = obj[o];
							this.ro.weather = true;
							continue;
						}
						if(o=='low'){
							this.ruleForm.low = obj[o];
							this.ro.low = true;
							continue;
						}
						if(o=='height'){
							this.ruleForm.height = obj[o];
							this.ro.height = true;
							continue;
						}
						if(o=='temperature'){
							this.ruleForm.temperature = obj[o];
							this.ro.temperature = true;
							continue;
						}
						if(o=='wind'){
							this.ruleForm.wind = obj[o];
							this.ro.wind = true;
							continue;
						}
						if(o=='ultravioletlight'){
							this.ruleForm.ultravioletlight = obj[o];
							this.ro.ultravioletlight = true;
							continue;
						}
						if(o=='airquality'){
							this.ruleForm.airquality = obj[o];
							this.ro.airquality = true;
							continue;
						}
						if(o=='pm'){
							this.ruleForm.pm = obj[o];
							this.ro.pm = true;
							continue;
						}
						if(o=='laiyuan'){
							this.ruleForm.laiyuan = obj[o];
							this.ro.laiyuan = true;
							continue;
						}
						if(o=='storeupnum'){
							this.ruleForm.storeupnum = obj[o];
							this.ro.storeupnum = true;
							continue;
						}
					}
				}
			
			},
			// 多级联动参数

			info(id) {
				this.$http({
					url: `weather/info/${id}`,
					method: "get"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						this.ruleForm = data.data;
						//解决前台上传图片后台不显示的问题
						let reg=new RegExp('../../../upload','g')//g代表全部
					} else {
						this.$message.error(data.msg);
					}
				});
			},

			// 提交
			async onSubmit() {
var objcross = this.$storage.getObj('crossObj');
					await this.$refs["ruleForm"].validate(async valid => {
						if (valid) {
							if(this.type=='cross'){
								var statusColumnName = this.$storage.get('statusColumnName');
								var statusColumnValue = this.$storage.get('statusColumnValue');
								if(statusColumnName!='') {
									var obj = this.$storage.getObj('crossObj');
									if(statusColumnName && !statusColumnName.startsWith("[")) {
										for (var o in obj){
											if(o==statusColumnName){
												obj[o] = statusColumnValue;
											}
										}
										var table = this.$storage.get('crossTable');
										await this.$http({
											url: `${table}/update`,
											method: "post",
											data: obj
										}).then(({ data }) => {});
									}
								}
							}
							
							await this.$http({
								url: `weather/${!this.ruleForm.id ? "save" : "update"}`,
								method: "post",
								data: this.ruleForm
							}).then(async ({ data }) => {
								if (data && data.code === 0) {
									this.$message({
										message: "操作成功",
										type: "success",
										duration: 1500,
										onClose: () => {
											this.parent.showFlag = true;
											this.parent.addOrUpdateFlag = false;
											this.parent.weatherCrossAddOrUpdateFlag = false;
											this.parent.search();
											this.parent.contentStyleChange();
										}
									});
								} else {
									this.$message.error(data.msg);
								}
							});
						}
					});
			},
			// 获取uuid
			getUUID () {
				return new Date().getTime();
			},
			// 返回
			back() {
				this.parent.showFlag = true;
				this.parent.addOrUpdateFlag = false;
				this.parent.weatherCrossAddOrUpdateFlag = false;
				this.parent.contentStyleChange();
			},
		}
	};
</script>
<style lang="scss" scoped>
	.addEdit-block {
		padding: 30px;
	}
	.add-update-preview {
		padding: 40px 0 80px 0;
		margin: 0 0 0 10px;
		background: #FFFFFF;
		display: flex;
		border-color: #eee;
		border-width: 0px 0 0;
		border-style: solid;
		flex-wrap: wrap;
	}
	.amap-wrapper {
		width: 100%;
		height: 500px;
	}
	
	.search-box {
		position: absolute;
	}
	
	.el-date-editor.el-input {
		width: auto;
	}
	.add-update-preview /deep/ .el-form-item {
		border: 0px solid #eee;
		padding: 0;
		margin: 0 0 26px 0;
		display: inline-block;
		width: 49%;
	}
	.add-update-preview .el-form-item /deep/ .el-form-item__label {
		padding: 0 10px 0 0;
		color: #9E9E9E;
		font-weight: 400;
		width: 180px;
		font-size: 14px;
		line-height: 40px;
		text-align: right;
	}
	
	.add-update-preview .el-form-item /deep/ .el-form-item__content {
		margin-left: 180px;
	}
	.add-update-preview .el-form-item span.text {
		border: 1px solid #E8E8E8;
		padding: 0 10px;
		color: #333;
		background: none;
		font-weight: 500;
		display: inline-block;
		font-size: 16px;
		line-height: 40px;
		min-width: 50%;
	}
	
	.add-update-preview .el-input {
		width: 100%;
	}
	.add-update-preview .el-input /deep/ .el-input__inner {
		border: 1px dashed #ccc;
		border-radius: 0px;
		padding: 0 12px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-input /deep/ .el-input__inner[readonly="readonly"] {
		border: 1px solid #ccc;
		border-radius: 0px;
		padding: 0 12px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-input-number {
		text-align: left;
		width: 100%;
	}
	.add-update-preview .el-input-number /deep/ .el-input__inner {
		text-align: left;
		border: 1px dashed #ccc;
		border-radius: 0px;
		padding: 0 12px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-input-number /deep/ .is-disabled .el-input__inner {
		text-align: left;
		border: 1px solid #ccc;
		border-radius: 0px;
		padding: 0 12px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-input-number /deep/ .el-input-number__decrease {
		display: none;
	}
	.add-update-preview .el-input-number /deep/ .el-input-number__increase {
		display: none;
	}
	.add-update-preview .el-select {
		width: 100%;
	}
	.add-update-preview .el-select /deep/ .el-input__inner {
		border: 1px solid #ccc;
		border-radius: 0px;
		padding: 0 12px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-select /deep/ .is-disabled .el-input__inner {
		border: 1px solid #ccc;
		border-radius: 0px;
		padding: 0 12px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-date-editor {
		width: 100%;
	}
	.add-update-preview .el-date-editor /deep/ .el-input__inner {
		border: 1px solid #ccc;
		border-radius: 0px;
		padding: 0 30px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-date-editor /deep/ .el-input__inner[readonly="readonly"] {
		border: 1px solid #ccc;
		border-radius: 0px;
		padding: 0 30px;
		color: #666;
		width: auto;
		font-size: 16px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .viewBtn {
		border: 0px solid #ccc;
		cursor: pointer;
		border-radius: 0px;
		padding: 0 15px;
		margin: 0 20px 0 0;
		color: #666;
		background: #fff;
		width: auto;
		font-size: 15px;
		line-height: 34px;
		height: 34px;
		.iconfont {
			margin: 0 2px;
			color: #666;
			font-size: 16px;
			height: 34px;
		}
	}
	.add-update-preview .viewBtn:hover {
		opacity: 0.8;
	}
	.add-update-preview .downBtn {
		border: 0px solid #ccc;
		cursor: pointer;
		border-radius: 0px;
		padding: 0 15px;
		margin: 0 20px 0 0;
		color: #666;
		background: #fff;
		width: auto;
		font-size: 15px;
		line-height: 34px;
		height: 34px;
		.iconfont {
			margin: 0 2px;
			color: #666;
			font-size: 16px;
			height: 34px;
		}
	}
	.add-update-preview .downBtn:hover {
		opacity: 0.8;
	}
	.add-update-preview .unBtn {
		border: 0;
		cursor: not-allowed;
		border-radius: 4px;
		padding: 0 0px;
		margin: 0 20px 0 0;
		outline: none;
		color: #999;
		background: none;
		width: auto;
		font-size: 16px;
		line-height: 40px;
		height: 40px;
		.iconfont {
			margin: 0 2px;
			color: #fff;
			display: none;
			font-size: 14px;
			height: 34px;
		}
	}
	.add-update-preview .unBtn:hover {
		opacity: 0.8;
	}
	.add-update-preview /deep/ .el-upload--picture-card {
		background: transparent;
		border: 0;
		border-radius: 0;
		width: auto;
		height: auto;
		line-height: initial;
		vertical-align: middle;
	}
	
	.add-update-preview /deep/ .upload .upload-img {
		border: 1px dashed #ccc;
		cursor: pointer;
		border-radius: 0px;
		color: #666;
		background: #fff;
		width: 90px;
		font-size: 24px;
		line-height: 60px;
		text-align: center;
		height: 60px;
	}
	
	.add-update-preview /deep/ .el-upload-list .el-upload-list__item {
		border: 1px dashed #ccc;
		cursor: pointer;
		border-radius: 0px;
		color: #666;
		background: #fff;
		width: 90px;
		font-size: 24px;
		line-height: 60px;
		text-align: center;
		height: 60px;
	}
	
	.add-update-preview /deep/ .el-upload .el-icon-plus {
		border: 1px dashed #ccc;
		cursor: pointer;
		border-radius: 0px;
		color: #666;
		background: #fff;
		width: 90px;
		font-size: 24px;
		line-height: 60px;
		text-align: center;
		height: 60px;
	}
	.add-update-preview /deep/ .el-upload__tip {
		color: #666;
		font-size: 15px;
	}
	
	.add-update-preview .el-textarea /deep/ .el-textarea__inner {
		border: 1px solid #ccc;
		border-radius: 0px;
		padding: 0 12px;
		color: #666;
		width: auto;
		font-size: 16px;
		line-height: 40px;
		min-width: 50%;
		height: 40px;
	}
	.add-update-preview .el-textarea /deep/ .el-textarea__inner[readonly="readonly"] {
				border: 1px solid #ccc;
				border-radius: 0px;
				padding: 0 12px;
				color: #666;
				width: auto;
				font-size: 16px;
				line-height: 40px;
				min-width: 50%;
				height: 40px;
			}
	.add-update-preview .el-form-item.btn {
		padding: 0;
		margin: 20px 0 0;
		.btn1 {
			border: 0px solid #ccc;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 10px;
			margin: 0 10px 0 0;
			color: #fff;
			background: #5BAAFF;
			width: auto;
			font-size: 16px;
			min-width: 110px;
			height: 40px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 14px;
				height: 40px;
			}
		}
		.btn1:hover {
			opacity: 0.8;
		}
		.btn2 {
			border: 0px solid #ccc;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 10px;
			margin: 0 10px 0 0;
			color: #fff;
			background: #60DFE4;
			width: auto;
			font-size: 16px;
			min-width: 110px;
			height: 40px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 14px;
				height: 34px;
			}
		}
		.btn2:hover {
			opacity: 0.8;
		}
		.btn3 {
			border: 0px solid #ccc;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 10px;
			margin: 0 10px 0 0;
			color: #fff;
			background: #60E495;
			width: auto;
			font-size: 16px;
			min-width: 110px;
			height: 40px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 14px;
				height: 40px;
			}
		}
		.btn3:hover {
			opacity: 0.8;
		}
		.btn4 {
			border: 0px solid #ccc;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 10px;
			margin: 0 10px 0 0;
			color: #fff;
			background: #C3E460;
			width: auto;
			font-size: 16px;
			min-width: 110px;
			height: 40px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 14px;
				height: 40px;
			}
		}
		.btn4:hover {
			opacity: 0.8;
		}
		.btn5 {
			border: 0px solid #ccc;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 10px;
			margin: 0 10px 0 0;
			color: #fff;
			background: #E4B860;
			width: auto;
			font-size: 16px;
			min-width: 110px;
			height: 40px;
			.iconfont {
				margin: 0 2px;
				color: #fff;
				display: none;
				font-size: 14px;
				height: 40px;
			}
		}
		.btn5:hover {
			opacity: 0.8;
		}
	}
</style>
