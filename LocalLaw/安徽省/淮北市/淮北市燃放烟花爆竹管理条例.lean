import Std

/- 《淮北市燃放烟花爆竹管理条例》
淮北市人民代表大会常务委员会 · 索引公布日 2020-12-04，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市燃放烟花爆竹管理条例»

/- 原文
第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产安全，减少环境污染，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。对公共安全、人身财产安全和减少环境污染的目的作识别。 -/
def pollutionIsStatedPurposeRule (publicSafety personalPropertySafety pollutionReduction : Bool) : Bool :=
  publicSafety || personalPropertySafety || pollutionReduction

theorem pollutionIsStatedPurpose : pollutionIsStatedPurposeRule false false true = true := rfl

example : pollutionIsStatedPurposeRule true false false = true := by decide
example : pollutionIsStatedPurposeRule false false false = false := by decide

/- 原文
第五条　国家机关、社会团体、企事业单位和其他组织是本单位燃放烟花爆竹管理的责任主体，应当做好本单位燃放烟花爆竹管理工作。
居（村）民委员会、业主委员会应当协助做好燃放烟花爆竹管理工作，劝阻违法燃放行为，可以组织居民、村民以及机关单位制定燃放烟花爆竹管理公约。
物业服务企业、宾馆、酒店等单位对服务区域或者责任区域内违法燃放烟花爆竹的行为，应当予以劝阻，劝阻无效的，及时向公安机关举报。
-/

/- 举报程序。物业服务企业等对服务或责任区域内违法燃放劝阻无效时须及时报告公安机关。 -/
def outsideAreaNoReportRule (inArea unlawful dissuasionFailed : Bool) : Bool :=
  inArea && unlawful && dissuasionFailed

theorem outsideAreaNoReport : outsideAreaNoReportRule false true true = false := rfl

example : outsideAreaNoReportRule true true true = true := by decide
example : outsideAreaNoReportRule true true false = false := by decide

/- 原文
第七条　本市市区东外环路以西，北外环路以南，S238省道以东，五宋路以北区域，以及濉溪县濉溪镇为禁止燃放烟花爆竹区域。
禁止燃放烟花爆竹区域确需调整的，由市人民政府决定并向社会公布。
禁止燃放烟花爆竹区域外，县（区）人民政府可以根据本行政区域的实际情况，确定禁止燃放烟花爆竹的时间、地点和种类。
-/

/- 区域调整程序。模型检查禁放区域调整由市政府决定并向社会公布。 -/
def publicationRequiredRule (cityDecision published : Bool) : Bool :=
  cityDecision && published

theorem publicationRequired : publicationRequiredRule true false = false := rfl

example : publicationRequiredRule true true = true := by decide
example : publicationRequiredRule false true = false := by decide

/- 原文
第八条　在禁止燃放区域外，下列地点和区域禁止燃放烟花爆竹：
（一）国家机关；
（二）文物保护单位；
（三）医疗机构、幼儿园、学校、敬（养）老院、图书馆、档案馆、博物馆等；
（四）商场、集贸市场、电影院等人员密集场所；
（五）经济开发区、工业聚集区；
（六）车站、码头等交通枢纽及城市主干道、铁路线路安全保护区内；
（七）易燃易爆物品生产、储存、经营单位安全防护范围内；
（八）输变电设施安全保护区内；
（九）风景名胜区、山林、公园、绿地、苗圃、湿地；
（十）县级以上人民政府规定应当禁止燃放烟花爆竹的其他地点。
-/

/- 列明地点的禁放规则。在一般禁放区域外，选取图书馆和县级以上政府规定的其他地点。 -/
def libraryStillCoveredRule (outsideZone library otherwiseDesignated : Bool) : Bool :=
  outsideZone && (library || otherwiseDesignated)

theorem libraryStillCovered : libraryStillCoveredRule true true false = true := rfl

example : libraryStillCoveredRule true false true = true := by decide
example : libraryStillCoveredRule true false false = false := by decide

/- 原文
第十条　重大节日、庆典活动，确需举办焰火晚会或者其他大型焰火燃放活动的，经市、县（区）人民政府同意，依法获得许可后，办理相关手续。
-/

/- 大型活动手续。对适用本条的活动，办理相关手续以政府同意和依法取得许可为前提。 -/
def approvalAndPermitRule (governmentAgreed permitObtained : Bool) : Bool :=
  governmentAgreed && permitObtained

theorem approvalAndPermit : approvalAndPermitRule false true = false := rfl

example : approvalAndPermitRule true true = true := by decide
example : approvalAndPermitRule true false = false := by decide

/- 原文
第十一条　在禁止燃放烟花爆竹的区域和地点，不得设置烟花爆竹销售网点，不得销售烟花爆竹。
在禁止燃放区域外设置零售点，应急管理部门应当按照保障安全、合理布局、总量控制的原则进行严格审查、核发许可证。
-/

/- 销售网点禁止。设置网点或销售任一行为发生在禁放区域或地点即由第一款禁止。 -/
def saleWithoutOutletRule (prohibitedLocation setsOutlet sells : Bool) : Bool :=
  prohibitedLocation && (setsOutlet || sells)

theorem saleWithoutOutlet : saleWithoutOutletRule true false true = true := rfl

example : saleWithoutOutletRule true true false = true := by decide
example : saleWithoutOutletRule false true true = false := by decide

/- 原文
第十六条　负有燃放烟花爆竹管理职责的单位及其工作人员在燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
-/

/- 处分触发。对存在法定管理职责且实施列明失职情形的主体依法给予处分。 -/
def favoritismTriggersDisciplineRule (hasDuty neglect abuse favoritism : Bool) : Bool :=
  hasDuty && (neglect || abuse || favoritism)

theorem favoritismTriggersDiscipline : favoritismTriggersDisciplineRule true false false true = true := rfl

example : favoritismTriggersDisciplineRule true true false false = true := by decide
example : favoritismTriggersDisciplineRule false true false false = false := by decide

/- 原文
第十八条　本条例自2021年1月1日起施行。
PAGE
— 1 —
-/

/- 施行日。用公历日期的年月日顺序编码表示施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnEncodedDate (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem effectiveBoundary18 :
    startsOnEncodedDate 20210101 = true ∧ startsOnEncodedDate 20201231 = false := by decide

example : startsOnEncodedDate 20210101 = true := by decide
example : startsOnEncodedDate 20201231 = false := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市燃放烟花爆竹管理条例»
