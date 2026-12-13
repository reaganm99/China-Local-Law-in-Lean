import Std

/- 《玉林市销售燃放烟花爆竹管理条例》
玉林市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市销售燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强烟花爆竹安全管理，减少环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的节选。同时列明减少环境污染和保障公共安全两项目的 -/
def environmentAndPublicSafetyRule (pollutionReduction publicSafety : Bool) : Bool :=
  pollutionReduction && publicSafety
theorem environmentAndPublicSafety (pollutionReduction : Bool) : environmentAndPublicSafetyRule pollutionReduction false = false := by cases pollutionReduction <;> rfl
example : environmentAndPublicSafetyRule true true = true := by decide
example : environmentAndPublicSafetyRule true false = false := by decide

/- 原文
第五条　市、县（市、区）、镇人民政府、街道办事处应当开展禁止燃放烟花爆竹的宣传活动。
社会团体、企业事业单位和其他组织负责对本单位工作人员进行禁止燃放烟花爆竹的宣传教育。
广播、电视、报刊、网络等媒体，以及通信运营商做好禁止燃放烟花爆竹的公益宣传工作。
未成年人的监护人对未成年人、学校对学生应当加强禁止燃放烟花爆竹的宣传教育。
鼓励环境保护等社会组织和志愿者参与禁止烟花爆竹燃放管理志愿服务活动。
-/

/- 第一款宣传职责。市、县级、镇政府和街道办事处均承担宣传职责 -/
def subdistrictPublicityRule (city county town subdistrict : Bool) : Bool :=
  city || county || town || subdistrict
theorem subdistrictPublicity : subdistrictPublicityRule false false false true = true := by rfl
example : subdistrictPublicityRule false false false true = true := by decide
example : subdistrictPublicityRule false false false false = false := by decide

/- 原文
第七条　市、县（市、区）人民政府应当根据实际情况依法合理确定禁止燃放烟花爆竹的区域、地点，并向社会公布。
-/

/- 禁放区域公布程序。政府依实际情况依法划定并向社会公布 -/
def designationRequiresPublicationRule (lawfullyDesignated published : Bool) : Bool :=
  lawfullyDesignated && published
theorem designationRequiresPublication (lawfullyDesignated : Bool) : designationRequiresPublicationRule lawfullyDesignated false = false := by cases lawfullyDesignated <;> rfl
example : designationRequiresPublicationRule true true = true := by decide
example : designationRequiresPublicationRule true false = false := by decide

/- 原文
第八条　在下列地点，禁止燃放烟花爆竹:
（一）文物保护单位、博物馆、档案馆、图书馆；
（二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位和石油、天然气输送管道的安全保护区内；
（四）输变电设施安全保护区内；
（五）医疗机构、幼儿园、学校、科研机构、养老机构、疗养院、旅馆酒店、广播电台、电视台、报社；
（六）风景名胜区、公园；
（七）山林、草原等重点防火区；
（八）国家机关和事业单位办公区、产业园区、储备仓库；
（九）城市广场、商品交易市场、步行街、文化娱乐体育场所等；
（十）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他场所。
前款规定禁止燃放烟花爆竹的地点，产权所有人或者管理人应当制作设置禁止燃放烟花爆竹警示标志，警示标志由公安机关统一设计。
-/

/- 第二款标志设置责任主体。产权所有人或者管理人负责设置警示标志 -/
def managerHasSignDutyRule (owner manager : Bool) : Bool :=
  owner || manager
theorem managerHasSignDuty : managerHasSignDutyRule false true = true := by rfl
example : managerHasSignDutyRule false true = true := by decide
example : managerHasSignDutyRule false false = false := by decide

/- 原文
第十条　市、县（市、区）人民政府在禁止燃放烟花爆竹的区域或者地点以外，根据实际情况可以确定限制燃放烟花爆竹的区域、时段，并向社会公布。
因重大公共庆典需要，在禁止或者限制燃放烟花爆竹区域内举办焰火燃放活动的，主办单位应当按照分级管理的规定，依法向公安机关提出申请，经许可方可燃放。
-/

/- 第一款限制区域及限制时段公布。市、县级政府可在禁放区域或地点以外确定限制区域和时段，并向社会公布 -/
def restrictionRequiresPublicationRule (outsideProhibitedArea restrictionsDetermined published : Bool) : Bool :=
  outsideProhibitedArea && restrictionsDetermined && published
theorem restrictionRequiresPublication : restrictionRequiresPublicationRule true true false = false := by rfl
example : restrictionRequiresPublicationRule true true true = true := by decide
example : restrictionRequiresPublicationRule true true false = false := by decide

/- 原文
第十二条　在禁止燃放烟花爆竹的区域或者地点，任何单位或者个人不得销售烟花爆竹。
-/

/- 销售禁令适用主体。禁放区域或地点的销售禁令覆盖单位和个人 -/
def individualSaleInProhibitedAreaRule (prohibitedArea organization individual : Bool) : Bool :=
  prohibitedArea && (organization || individual)
theorem individualSaleInProhibitedArea : individualSaleInProhibitedAreaRule true false true = true := by rfl
example : individualSaleInProhibitedAreaRule true false true = true := by decide
example : individualSaleInProhibitedAreaRule false true true = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市销售燃放烟花爆竹管理条例»
