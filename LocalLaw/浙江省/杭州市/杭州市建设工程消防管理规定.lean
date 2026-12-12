import Std

/- 《杭州市建设工程消防管理规定》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-25，施行日 2024-12-25
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市建设工程消防管理规定»

/- 原文
第二条　本市行政区域内新建、扩建、改建（含室内外装修、建筑保温、用途变更）建设工程，在消防设计、施工和审核、验收、备案等过程中的消防管理，适用本规定。
住宅室内装修、村民自建住宅、救灾和其他非人员密集场所的临时性建筑的建设活动，不适用本规定。
-/

/- 适用范围。本市新建、扩建、改建工程的消防管理适用本规定，列明的建设活动除外 -/
def article2Applies (inCity coveredProject indoorHomeDecoration selfBuiltVillageHome
    disasterReliefTemporary otherNonCrowdedTemporary : Bool) : Bool :=
  inCity && coveredProject && !(indoorHomeDecoration || selfBuiltVillageHome ||
    disasterReliefTemporary || otherNonCrowdedTemporary)

theorem scope_exceptions_exclude (inCity coveredProject indoorHomeDecoration
    selfBuiltVillageHome disasterReliefTemporary otherNonCrowdedTemporary : Bool)
    (excluded : (indoorHomeDecoration || selfBuiltVillageHome || disasterReliefTemporary ||
      otherNonCrowdedTemporary) = true) :
    article2Applies inCity coveredProject indoorHomeDecoration selfBuiltVillageHome
      disasterReliefTemporary otherNonCrowdedTemporary = false := by
  simp [article2Applies, excluded]

example : article2Applies true true false false false false = true := by decide
example : article2Applies true true false true false false = false := by decide

/- 原文
第十五条　下列人员应当参加消防安全培训：
（一）电焊、气焊等具有火灾危险作业的操作人员；
（二）单位消防安全责任人、消防安全管理人；
（三）消防设施的安装、维护、检测、操作人员以及其他社会消防技术服务机构执业人员。
-/

/- 单位人员培训义务。单位消防安全责任人和消防安全管理人均应当参加培训 -/
def article15TrainingRequired (listedOperator unitResponsible unitManager
    listedTechnicalPractitioner : Bool) : Bool :=
  listedOperator || unitResponsible || unitManager || listedTechnicalPractitioner

theorem unit_role_requires_training (listedOperator unitResponsible unitManager
    listedTechnicalPractitioner : Bool) (unitRole : (unitResponsible || unitManager) = true) :
    article15TrainingRequired listedOperator unitResponsible unitManager
      listedTechnicalPractitioner = true := by
  cases listedOperator <;> cases unitResponsible <;> cases unitManager <;>
    simp_all [article15TrainingRequired]

example : article15TrainingRequired false false true false = true := by decide
example : article15TrainingRequired false false false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市建设工程消防管理规定»
