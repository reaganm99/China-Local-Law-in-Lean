import Std

/- 《上海市促进虹桥国际中央商务区发展条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-10-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
-/

namespace LocalLaw.«上海市».«上海市促进虹桥国际中央商务区发展条例»

/- 原文
第五十六条　本市支持商务区推动长三角公共服务共享，在知识产权保护、国际贸易法律服务、国际商事仲裁等领域，为长三角的各类市场主体联通国际提供便捷、可靠的服务。
市知识产权部门在商务区设立长三角企业商标受理窗口，向长三角企业提供商标注册、续展、变更、转让等服务。
注册在长三角并在商务区功能性平台备案的企业，其依法聘请或者雇佣的外籍人员，可以在本市办理外国人工作许可。
-/

/- 第三款。在长三角注册且在商务区功能性平台备案的企业，其依法聘请或雇佣的外籍人员可以在上海办理外国人工作许可。 -/
def localWorkPermitRoute (registered filed lawfullyEngaged foreignWorker : Bool) : Bool :=
  registered && filed && lawfullyEngaged && foreignWorker

theorem noLocalWorkPermitRouteWithoutFiling (registered lawfullyEngaged foreignWorker : Bool) :
    localWorkPermitRoute registered false lawfullyEngaged foreignWorker = false := by
  cases registered <;> rfl

example : localWorkPermitRoute true true true true = true := by decide
example : localWorkPermitRoute true true false true = false := by decide

end LocalLaw.«上海市».«上海市促进虹桥国际中央商务区发展条例»


/- 《上海市促进虹桥国际中央商务区发展条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-10-28，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
-/

namespace LocalLaw.«上海市».«本级».«上海市促进虹桥国际中央商务区发展条例».Extra35

/- 原文
第三十五条　商务区加强"一带一路"建设公共服务供给，为企业提供包括信息资讯、融资平台、专业服务、项目投资、人才服务和风险防范等方面的多方位、综合性服务。
商务区应当推动建设面向"一带一路"国家和地区的专业贸易平台和国别商品交易中心。
-/

/- 全文。商务区为企业提供列举综合性公共服务。 -/
def hongqiaoBusinessSupport35 (businessDistrict servesEnterprises information finance professionalService investment talent riskPrevention : Bool) : Bool := businessDistrict && servesEnterprises && (information || finance || professionalService || investment || talent || riskPrevention)
theorem hongqiaoBusinessSupport35Positive : hongqiaoBusinessSupport35 true true false false false false false true = true := rfl
example : hongqiaoBusinessSupport35 true true false false false false false true = true := rfl
example : hongqiaoBusinessSupport35 true false false false false false false true = false := rfl

/- 原文
第四十七条　商务区构建布局合理、功能完备、优质高效的商务配套和生活服务体系，巩固区域绿色低碳发展基础，实现生产空间集约高效、生活空间便利完善、生态空间舒适宜人，打造产城融合示范区。
-/

/- 全文。商务区统筹商务生活配套、绿色基础和产城融合。 -/
def hongqiaoIntegration47 (businessDistrict commercialSupport dailyServices greenDevelopment productiveLivingEcologicalSpace : Bool) : Bool := businessDistrict && commercialSupport && dailyServices && greenDevelopment && productiveLivingEcologicalSpace
theorem hongqiaoIntegration47Positive : hongqiaoIntegration47 true true true true true = true := rfl
example : hongqiaoIntegration47 true true true true true = true := rfl
example : hongqiaoIntegration47 true true false true true = false := rfl

/- 原文
第五十三条　商务区依托政务服务"一网通办"和城市运行"一网统管"平台、国际互联网数据专用通道，加强一流数字基础设施建设，鼓励新一代通信技术推广应用，开发商务贸易、交通组织、城市运行、产业发展等方面的场景应用，以数字底座、赋能平台、数字经济等为抓手，探索具有虹桥特色的城市数字化转型建设模式，推动形成智慧交通、智慧会展、智慧商务和智慧生活功能体系，打造智慧虹桥。
-/

/- 全文。商务区依托政务平台推动数字基础设施及综合应用。 -/
def hongqiaoDigitalDevelopment53 (businessDistrict publicServicePlatforms digitalInfrastructure trade transport governance industrialApps : Bool) : Bool := businessDistrict && publicServicePlatforms && digitalInfrastructure && (trade || transport || governance || industrialApps)
theorem hongqiaoDigitalDevelopment53Positive : hongqiaoDigitalDevelopment53 true true true false false true false = true := rfl
example : hongqiaoDigitalDevelopment53 true true true false false true false = true := rfl
example : hongqiaoDigitalDevelopment53 true false true false false true false = false := rfl

/- 原文
第五十七条　本市加强与长三角政务服务的合作交流，完善"跨省通办"工作机制，推进长三角电子证照互认和数据资源共享，打造在商务区的高频优质场景应用。
-/

/- 全文。完善长三角跨省通办、证照互认及数据共享。 -/
def hongqiaoRegionalService57 (regionalCooperation crossProvincialProcessing credentialRecognition dataSharing : Bool) : Bool := regionalCooperation && crossProvincialProcessing && credentialRecognition && dataSharing
theorem hongqiaoRegionalService57Positive : hongqiaoRegionalService57 true true true true = true := rfl
example : hongqiaoRegionalService57 true true true true = true := rfl
example : hongqiaoRegionalService57 true true true false = false := rfl

/- 原文
第五十九条　本市在商务区建设长三角区域城市展示中心，协调长三角各城市共同打造"虹桥国际会客厅"。
-/

/- 全文。在商务区建长三角展示中心并跨市协调。 -/
def hongqiaoExhibitionCenter59 (businessDistrict regionalCityDisplayCenter coordinatesDeltaCities : Bool) : Bool := businessDistrict && regionalCityDisplayCenter && coordinatesDeltaCities
theorem hongqiaoExhibitionCenter59Positive : hongqiaoExhibitionCenter59 true true true = true := rfl
example : hongqiaoExhibitionCenter59 true true true = true := rfl
example : hongqiaoExhibitionCenter59 true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市促进虹桥国际中央商务区发展条例».Extra35
