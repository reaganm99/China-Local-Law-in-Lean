import Std

/- 《商洛市烟花爆竹燃放管理条例》
商洛市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada5a687fd1
-/

namespace LocalLaw.«陕西省».«商洛市».«商洛市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放管理，保护和改善生态环境，防治大气污染，保障公共安全和人身、财产安全，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的环境事项。目的包括保护和改善生态环境以及防治大气污染 -/
def environmentalPurpose (protectEcology preventAirPollution : Bool) : Bool := protectEcology || preventAirPollution
theorem environmentalPurposeCase (preventAirPollution : Bool) : environmentalPurpose true preventAirPollution = true := by simp [environmentalPurpose]
example : environmentalPurpose false true = true := by decide
example : environmentalPurpose false false = false := by decide

/- 原文
第三条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
-/

/- 定义中的成品分支。烟花爆竹制品纳入条例对烟花爆竹的定义 -/
def fireworkArticleCovered (finishedArticle coveredProductionItem : Bool) : Bool := finishedArticle || coveredProductionItem
theorem fireworkArticleCoveredCase (coveredProductionItem : Bool) : fireworkArticleCovered true coveredProductionItem = true := by simp [fireworkArticleCovered]
example : fireworkArticleCovered true false = true := by decide
example : fireworkArticleCovered false false = false := by decide

/- 原文
第六条　机关、企事业单位、社会团体、业主委员会、物业服务企业和其他组织应当协助做好烟花爆竹燃放管理工作。
无民事行为能力人、限制民事行为能力人的监护人应当加强对被监护人燃放烟花爆竹的教育和监管。
广播、电视、报刊、网络等新闻媒体，应当做好烟花爆竹燃放管理的宣传教育工作。
-/

/- 媒体宣传教育。广播、电视、报刊、网络等新闻媒体负有宣传教育义务 -/
def mediaOutreachRequired (newsOutlet isManagementOutreach : Bool) : Bool := newsOutlet && isManagementOutreach
theorem mediaOutreachRequiredCase (isManagementOutreach : Bool) : mediaOutreachRequired false isManagementOutreach = false := by simp [mediaOutreachRequired]
example : mediaOutreachRequired true true = true := by decide
example : mediaOutreachRequired false true = false := by decide

/- 原文
第七条　本市商州区G40高速引线以西，环南路北段（环西路）以东，龟山山脊线向东延伸至商鞅大道以北，环城北路以南区域以内禁止燃放烟花爆竹。
前款规定区域外，市、县（区）人民政府可以根据城市发展实际适时确定禁止燃放区域并向社会公告，同时报送同级人大常委会备案。
-/

/- 另定禁放区域的手续。在第一款区域之外另设禁放区时，应当向社会公告并向同级人大常委会备案 -/
def outsideBanProcedureComplete (outsideFixedArea publicNotice sameLevelFiling : Bool) : Bool := outsideFixedArea && publicNotice && sameLevelFiling
theorem outsideBanProcedureCompleteCase (outsideFixedArea publicNotice : Bool) : outsideBanProcedureComplete outsideFixedArea publicNotice false = false := by simp [outsideBanProcedureComplete]
example : outsideBanProcedureComplete true true true = true := by decide
example : outsideBanProcedureComplete true true false = false := by decide

/- 原文
第八条　禁止在本条例第七条规定区域以外的下列地点燃放烟花爆竹：
（一）国家机关、重要军事设施；
（二）医疗机构、学校、幼儿园、养老机构；
（三）博物馆、文物保护单位、历史建筑保护范围；
（四）旅游景点、饮用水水源地；
（五）商场、市场、广场、宾馆、影剧院、网吧、书店、图书馆、展览馆、体育馆、娱乐场所等人员密集场所；
（六）车站、机场等交通枢纽，轨道交通以及铁路线路安全保护区，机动车停车场；
（七）城市道路、高架路、过街天桥、立交桥、隧道、地下通道以及其他地下空间；
（八）建筑物、构筑物的走廊、楼梯、屋顶、阳台、窗口；
（九）易燃易爆物品生产、储存、销售、使用场所及其外部安全距离区以内；
（十）输变电、燃气、燃油设施安全保护区内；
（十一）公园、山林、草原、湿地、绿地、苗圃等自然生态保护区和重点防火区；
（十二）其他禁止燃放烟花爆竹的地点。
-/

/- 第二、三项所列地点。第七条区域以外的学校或博物馆适用本条地点禁放规定 -/
def schoolMuseumBanApplies (outsideArticleSeven school museum : Bool) : Bool := outsideArticleSeven && (school || museum)
theorem schoolMuseumBanAppliesCase (school : Bool) : schoolMuseumBanApplies true school true = true := by simp [schoolMuseumBanApplies]
example : schoolMuseumBanApplies true true false = true := by decide
example : schoolMuseumBanApplies true false false = false := by decide

/- 原文
第九条　在禁放区以外，禁止在下列时段内燃放烟花爆竹：
（一）高考、中考期间；
（二）重污染天气预警期间；
（三）市、县（区）人民政府发布的重大活动保障期间。
-/

/- 禁放区外的考试时段。在禁放区外，高考或中考期间触发本条时段禁放规定 -/
def examPeriodBanApplies (outsideBanArea collegeExam highSchoolExam : Bool) : Bool := outsideBanArea && (collegeExam || highSchoolExam)
theorem examPeriodBanAppliesCase (collegeExam : Bool) : examPeriodBanApplies true collegeExam true = true := by simp [examPeriodBanApplies]
example : examPeriodBanApplies true true false = true := by decide
example : examPeriodBanApplies false true true = false := by decide

/- 原文
第十条　除本条例第七条、第八条规定的区域和地点外，市、县（区）人民政府可以确定限制燃放烟花爆竹区域并向社会公告，同时报送同级人大常委会备案。
-/

/- 限制燃放区域设定手续。在第七、八条区域和地点外划定限放区时，应当向社会公告并向同级人大常委会备案 -/
def restrictionProcedureComplete (outsideProhibitedSites publicNotice sameLevelFiling : Bool) : Bool := outsideProhibitedSites && publicNotice && sameLevelFiling
theorem restrictionProcedureCompleteCase (outsideProhibitedSites sameLevelFiling : Bool) : restrictionProcedureComplete outsideProhibitedSites false sameLevelFiling = false := by simp [restrictionProcedureComplete]
example : restrictionProcedureComplete true true true = true := by decide
example : restrictionProcedureComplete true false true = false := by decide

/- 原文
第十一条　在限制燃放烟花爆竹区域，允许燃放烟花爆竹的时间为农历除夕至正月初五和元宵节，其他时间不得燃放烟花爆竹。
-/

/- 限放区内的节日时段。限放区内的本条许可时段是除夕至正月初五和元宵节 -/
def restrictedAreaFestivalWindow (restrictedArea eveThroughFifth lanternFestival : Bool) : Bool := restrictedArea && (eveThroughFifth || lanternFestival)
theorem restrictedAreaFestivalWindowCase (eveThroughFifth : Bool) : restrictedAreaFestivalWindow true eveThroughFifth true = true := by simp [restrictedAreaFestivalWindow]
example : restrictedAreaFestivalWindow true true false = true := by decide
example : restrictedAreaFestivalWindow true false false = false := by decide

/- 原文
第十三条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，向公安部门提出申请，依法取得《焰火燃放许可证》后，按照焰火燃放安全规程和经许可的燃放作业方案进行燃放作业。
-/

/- 大型焰火活动申请手续。主办单位按分级管理规定向公安部门申请并取得许可证 -/
def largeDisplayLicenseProcedure (appliedToCompetentPolice permitObtained : Bool) : Bool := appliedToCompetentPolice && permitObtained
theorem largeDisplayLicenseProcedureCase (appliedToCompetentPolice : Bool) : largeDisplayLicenseProcedure appliedToCompetentPolice false = false := by simp [largeDisplayLicenseProcedure]
example : largeDisplayLicenseProcedure true true = true := by decide
example : largeDisplayLicenseProcedure true false = false := by decide

/- 原文
第十八条　违反本条例第十四条规定，提供庆典、婚庆、殡仪、宴席、物业等服务的经营者和机动车销售企业，未履行告知、劝阻或者报告义务，发生燃放烟花爆竹行为的，由公安机关予以警告。
-/

/- 警告触发条件。列举经营主体未履行第十四条适用义务并发生燃放行为时由公安机关予以警告 -/
def operatorWarningTriggered (coveredOperator dutyOmitted dischargeOccurred : Bool) : Bool := coveredOperator && dutyOmitted && dischargeOccurred
theorem operatorWarningTriggeredCase (coveredOperator dutyOmitted : Bool) : operatorWarningTriggered coveredOperator dutyOmitted false = false := by simp [operatorWarningTriggered]
example : operatorWarningTriggered true true true = true := by decide
example : operatorWarningTriggered true true false = false := by decide

/- 原文
第十九条　公安等行政管理部门及其工作人员，在烟花爆竹燃放管理工作中有下列行为之一的，由其上级部门或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）违法实施行政许可的；
（二）不受理、不及时核查处理举报的；
（三）不依法查处违法燃放烟花爆竹的；
（四）其他滥用职权、玩忽职守、徇私舞弊的。
-/

/- 责令改正的报告处理分支。管理部门及其工作人员不受理或不及时核查处理举报时，由上级部门或者监察机关责令改正 -/
def reportHandlingCorrection (managementActor rejectedReport delayedReportReview : Bool) : Bool := managementActor && (rejectedReport || delayedReportReview)
theorem reportHandlingCorrectionCase (rejectedReport : Bool) : reportHandlingCorrection true rejectedReport true = true := by simp [reportHandlingCorrection]
example : reportHandlingCorrection true true false = true := by decide
example : reportHandlingCorrection true false false = false := by decide

end LocalLaw.«陕西省».«商洛市».«商洛市烟花爆竹燃放管理条例»
