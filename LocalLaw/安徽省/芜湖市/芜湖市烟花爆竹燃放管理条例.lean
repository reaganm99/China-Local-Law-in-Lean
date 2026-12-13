import Std

/- 《芜湖市烟花爆竹燃放管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2018-10-17，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹的燃放管理，保障公共安全和人身、财产安全，改善环境质量，根据有关法律、行政
HYPERLINK "http://www.110.com/fagui/"法规，结合本市实际，制定本条例。
-/

/- 立法目的。保障公共安全、人身财产安全并改善环境质量均属立法目的。 -/
def article1 (publicSafety personalAndPropertySafety environment : Bool) : Bool :=
  publicSafety && personalAndPropertySafety && environment
theorem environmentalPurposeRequired (p q : Bool) : article1 p q false = false := by simp [article1]
example : article1 true true true = true := by decide
example : article1 true true false = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内烟花爆竹的燃放及相关管理活动。
举办焰火晚会以及其他大型焰火燃放活动，适用有关法律、行政法规的规定。
-/

/- 条例适用。本市行政区域内的相关活动纳入通常适用范围，大型焰火活动另按有关法律和行政法规处理。 -/
def article2 (withinCity related largeEvent : Bool) : Bool :=
  withinCity && related && !largeEvent
theorem largeEventUsesSeparateRules (p q : Bool) : article2 p q true = false := by simp [article2]
example : article2 true true false = true := by decide
example : article2 true true true = false := by decide

/- 原文
第三条　烟花爆竹的燃放管理实行禁止和限制相结合、教育和处罚相结合的原则。
-/

/- 管理原则。管理兼顾禁限与教育处罚，分别以是否采取结合原则表示。 -/
def article3 (prohibitionAndRestriction educationAndSanctions : Bool) : Bool :=
  prohibitionAndRestriction && educationAndSanctions
theorem educationAndSanctionsIncluded (left right : Bool) (valid : article3 left right = true) : right = true := by by_cases test : right <;> simp [article3, test] at *
example : article3 true true = true := by decide
example : article3 true false = false := by decide

/- 原文
第七条　下列场所禁止燃放烟花爆竹：
（一）国家机关；
（二）文物保护单位；
（三）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
（四）易燃易爆等危险物品生产、储存单位及其周边二百米范围内；
（五）输变电设施安全保护区内；
（六）医疗机构、养老机构、教育机构、公共文化服务场所、英雄烈士纪念场所；
（七）山林、苗圃等重点防火区；
（八）法律、法规以及市、县（区）人民政府规定的禁止燃放烟花爆竹的其他场所。
禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹警示标识，并负责管理和维护。
-/

/- 禁放场所标识。已确定为禁放场所时，责任主体须设置并管理维护警示标识。 -/
def article7 (designated installed maintained : Bool) : Bool :=
  !designated || (installed && maintained)
theorem maintenanceRequired (installed : Bool) : article7 true installed false = false := by simp [article7]
example : article7 true true true = true := by decide
example : article7 true true false = false := by decide

/- 原文
第八条　镜湖区、弋江区、三山区、芜湖经济技术开发区、安徽芜湖三山经济开发区（芜湖承接产业转移集中示范园区）为禁止燃放烟花爆竹的区域。
无为县、芜湖县、繁昌县、南陵县、鸠江区、安徽省江北产业集中区禁止或者限制燃放烟花爆竹的时间、区域由县（区）人民政府、江北产业集中区管委会确定并向社会公布。
-/

/- 第二款公布程序。第二款适用区域的禁限时间和区域由相应机关确定并向社会公布。 -/
def article8 (determinedByCompetentAuthority published : Bool) : Bool :=
  determinedByCompetentAuthority && published
theorem localRestrictionsMustBePublished (left right : Bool) (valid : article8 left right = true) : right = true := by by_cases test : right <;> simp [article8, test] at *
example : article8 true true = true := by decide
example : article8 true false = false := by decide

/- 原文
第九条　重污染天气预警期间，市、县（区）人民政府可以采取禁止燃放烟花爆竹的应急措施。
-/

/- 应急措施权限。重污染天气预警期间，市或县区人民政府可采取条中应急措施。 -/
def article9 (competentGovernment warningActive : Bool) : Bool :=
  competentGovernment && warningActive
theorem warningRequired (left right : Bool) (valid : article9 left right = true) : right = true := by by_cases test : right <;> simp [article9, test] at *
example : article9 true true = true := by decide
example : article9 true false = false := by decide

/- 原文
第十条　禁止以下列危害公共安全或者人身、财产安全的方式燃放烟花爆竹：
（一）在建筑物、构筑物内燃放；
（二）向行人、车辆、建筑物、构筑物、在建工地、树木、河道、公共绿地、窨井等投掷燃放；
（三）危害公共安全或者人身、财产安全的其他方式。
-/

/- 禁止危险方式的总括规则。经认定会危害公共安全或人身财产安全的方式属于条中禁止范围。 -/
def article10 (publicDanger personalOrPropertyDanger : Bool) : Bool :=
  publicDanger || personalOrPropertyDanger
theorem publicDangerSuffices (risk : Bool) : article10 true risk = true := by simp [article10]
example : article10 false true = true := by decide
example : article10 false false = false := by decide

/- 原文
第十一条　市、县（区）人民政府及其有关部门、镇人民政府和街道办事处应当组织开展烟花爆竹燃放管理的宣传，并在春节、元宵节、清明节、冬至等重点时段加大宣传力度。
广播、电视、报刊、网络等媒体应当开展烟花爆竹燃放管理和移风易俗的公益宣传。
学校、未成年人的监护人应当对学生、未成年人进行禁放、限放和安全燃放烟花爆竹的教育并加强监管。
-/

/- 政府等主体的宣传义务。相关政府、部门及街道等主体须组织宣传，重点时段须加大力度。 -/
def article11 (organized keyPeriod intensified : Bool) : Bool :=
  organized && (!keyPeriod || intensified)
theorem intensifiedOutreachRequired (organized : Bool) : article11 organized true false = false := by simp [article11]
example : article11 true true true = true := by decide
example : article11 true true false = false := by decide

/- 原文
第十四条　烟花爆竹燃放管理有关部门的工作人员违反本条例，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：
（一）对相关举报不及时登记、查处和反馈的；
（二）对违法燃放烟花爆竹的行为不依法查处的；
（三）其他滥用职权、玩忽职守、徇私舞弊等情形。
-/

/- 相关举报的处理。工作人员应及时登记、查处并反馈相关举报。 -/
def article14 (registered investigated responded : Bool) : Bool :=
  registered && investigated && responded
theorem timelyFeedbackRequired (r i : Bool) : article14 r i false = false := by simp [article14]
example : article14 true true true = true := by decide
example : article14 true true false = false := by decide

/- 原文
第十六条　本条例自2019年1月1日起施行。
PAGE
— 2 —
-/

/- 施行日。以八位数字表示日期，2019年1月1日为施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article16 (day : Nat) : Bool :=
  20190101 ≤ day
theorem commencementDateIncluded  : article16 20190101 = true := by decide
example : article16 20190102 = true := by decide
example : article16 20181231 = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市烟花爆竹燃放管理条例»
