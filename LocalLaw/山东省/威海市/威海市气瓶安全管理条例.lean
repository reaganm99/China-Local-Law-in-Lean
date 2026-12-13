import Std

/- 《威海市气瓶安全管理条例》
威海市人民代表大会常务委员会 · 索引公布日 2022-12-22，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
-/

namespace LocalLaw.«山东省».«威海市».«威海市气瓶安全管理条例»

/- 原文
第一条　为了加强气瓶安全管理，预防和减少气瓶安全事故，保障人身和财产安全，根据《中华人民共和国安全生产法》《中华人民共和国特种设备安全法》《危险化学品安全管理条例》等有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。条例以预防和减少气瓶安全事故、保障人身和财产安全为目的。 -/
def coversCylinderSafetyPurposesRule (accidents persons property : Bool) : Bool :=
  accidents && persons && property

theorem coversCylinderSafetyPurposes (accidents persons property : Bool) : coversCylinderSafetyPurposesRule accidents persons property = (accidents && persons && property) := rfl

example : coversCylinderSafetyPurposesRule true true true = true := by decide
example : coversCylinderSafetyPurposesRule true false true = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内气瓶的充装、检验和瓶装气体的销售、储存、运输、使用以及相关安全监督管理等活动。
本条例所规范的气瓶范围按照国务院批准的特种设备目录确定。仅在灭火时承受瞬时压力的消防灭火气瓶，以及手提式干粉型灭火用气瓶，水基式灭火用气瓶，钎焊结构气瓶，军事装备、核设施、航空航天器、铁路机车、海上设施和船舶、矿山井下、民用机场专用设施使用的气瓶除外。
-/

/- 地域、目录及除外范围。活动在本市且属于条文列举范围时，气瓶须纳入目录并不属列举除外。 -/
def cylinderRegulationAppliesRule (withinCity coveredActivity listed excluded : Bool) : Bool :=
  withinCity && coveredActivity && listed && !excluded

theorem cylinderRegulationApplies (withinCity coveredActivity listed excluded : Bool) : cylinderRegulationAppliesRule withinCity coveredActivity listed excluded = (withinCity && coveredActivity && listed && !excluded) := rfl

example : cylinderRegulationAppliesRule true true true false = true := by decide
example : cylinderRegulationAppliesRule true true true true = false := by decide

/- 原文
第七条　从事气瓶充装、检验和瓶装气体销售、储存、运输活动的单位，应当配备与生产经营相适应的专业技术人员、设施、设备和场所，建立完善安全管理、岗位责任、安全培训等规章制度，依法取得行政许可。
从事气瓶充装、检验和瓶装气体运输活动的人员应当依法取得相应资格，按照安全技术规范和标准操作。
-/

/- 行政许可和人员资格。从事所列活动的单位依法取得行政许可，充装、检验和瓶装气体运输人员依法取得相应资格。 -/
def meetsCylinderLicensingRequirementsRule (coveredUnit licensed coveredWorker qualified : Bool) : Bool :=
  (!coveredUnit || licensed) && (!coveredWorker || qualified)

theorem meetsCylinderLicensingRequirements (coveredUnit licensed coveredWorker qualified : Bool) : meetsCylinderLicensingRequirementsRule coveredUnit licensed coveredWorker qualified = ((!coveredUnit || licensed) && (!coveredWorker || qualified)) := rfl

example : meetsCylinderLicensingRequirementsRule true true true true = true := by decide
example : meetsCylinderLicensingRequirementsRule true true true false = false := by decide

/- 原文
第二十八条　任何单位和个人不得有下列影响气瓶安全的行为：
（一）将移动式压力容器内的气体直接对气瓶进行倒装或者将气瓶内的气体直接对其他气瓶进行倒装；
（二）向气瓶内添加可能对气瓶安全造成危害或者损伤的物质；
（三）将报废气瓶（包括气瓶附件）修理、翻新后销售、使用；
（四）将未经消除使用功能处理的报废气瓶转让给其他单位或者个人；
（五）擅自改换气瓶检验标志和颜色标志；
（六）加装、改造车用气瓶；
（七）法律、法规、规章和安全技术规范等禁止的其他行为。
-/

/- 第五项标志管理。禁止擅自改换气瓶检验标志和颜色标志。 -/
def changesCylinderMarksWithoutAuthorizationRule (changes authorized : Bool) : Bool :=
  changes && !authorized

theorem changesCylinderMarksWithoutAuthorization (changes authorized : Bool) : changesCylinderMarksWithoutAuthorizationRule changes authorized = (changes && !authorized) := rfl

example : changesCylinderMarksWithoutAuthorizationRule true false = true := by decide
example : changesCylinderMarksWithoutAuthorizationRule true true = false := by decide

/- 原文
第三十七条　违反本条例规定，相关单位未及时上传气瓶或者瓶装气体相关信息的，按照下列规定进行处罚：
1.  气瓶充装单位或者检验机构未及时上传气瓶相关信息的，由市场监督管理主管部门责令改正，处一万元以上三万元以下罚款；
2.  瓶装燃气销售、储存单位未及时上传瓶装气体相关信息的，由住房城乡建设主管部门责令改正，处一万元以上三万元以下罚款；
3.  瓶装危险化学品气体（瓶装燃气除外）销售、储存单位未及时上传瓶装气体相关信息的，由应急管理主管部门责令改正，处一万元以上三万元以下罚款。
-/

/- 责令改正和罚款。条列相关单位未及时上传信息的，由对应主管部门责令改正并处一万元至三万元罚款。 -/
def withinCylinderReportingPenaltyRule (correctiveOrder : Bool) (fine : Nat) : Bool :=
  correctiveOrder && decide (10000 ≤ fine) && decide (fine ≤ 30000)

theorem withinCylinderReportingPenalty (correctiveOrder : Bool) (fine : Nat) : withinCylinderReportingPenaltyRule correctiveOrder fine = (correctiveOrder && decide (10000 ≤ fine) && decide (fine ≤ 30000)) := rfl

example : withinCylinderReportingPenaltyRule true 10000 = true := by decide
example : withinCylinderReportingPenaltyRule true 30001 = false := by decide

end LocalLaw.«山东省».«威海市».«威海市气瓶安全管理条例»
