import Std

/- 《河北省地震安全性评价管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-05-30，施行日 2023-05-30
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
-/

namespace LocalLaw.«河北省».«本级».«河北省地震安全性评价管理条例»

/- 原文
第五条　下列建设工程必须进行地震安全性评价：
（一）国家重大建设工程；
（二）受地震破坏后可能引发水灾、火灾、爆炸、剧毒或者强腐蚀性物质大量泄露或者其他严重次生灾害的建设工程，包括水库大坝、堤防和贮油、贮气、贮存易燃易爆、剧毒或者强腐蚀性物质的设施以及其他可能发生严重次生灾害的建设工程；
（三）受地震破坏后可能引发放射性污染的核电站和核设施建设工程；
（四）省人民政府认为有重大价值或者有重大影响的其他建设工程。
按照国家强制性标准应当进行地震安全性评价的建设工程或者区域，以及其他涉及人民生命财产安全的重要社会建筑工程，也必须进行地震安全性评价。
地震安全性评价工程范围的分类标准由省人民政府组织制定，并随着经济社会发展及时予以修订和公布。
-/

/- 第一款第一项、第四项。国家重大建设工程以及省人民政府认定具有重大价值或者重大影响的其他建设工程必须开展评价 -/
def evaluationTriggeredForMajorProject
    (nationalMajor provincialMajorValue provincialMajorImpact : Bool) : Bool :=
  nationalMajor || provincialMajorValue || provincialMajorImpact

theorem evaluationTriggeredByProvincialImpact (nationalMajor provincialMajorValue : Bool)
    (recognized : Bool) (h : recognized = true) :
    evaluationTriggeredForMajorProject nationalMajor provincialMajorValue recognized = true := by
  simp [evaluationTriggeredForMajorProject, h]

example : evaluationTriggeredForMajorProject true false false = true := by decide
example : evaluationTriggeredForMajorProject false false false = false := by decide

/- 原文
第六条　依法应当进行地震安全性评价的建设工程按照国家标准确定地震安全性评价工作级别。
-/

/- 建设工程的评价工作级别。依法应当进行评价的建设工程，评价工作级别按照国家标准确定 -/
def compliesWithEvaluationLevel {Level : Type} [DecidableEq Level]
    (evaluationRequired : Bool) (assigned nationalStandard : Level) : Bool :=
  !evaluationRequired || decide (assigned = nationalStandard)

theorem evaluationLevelMismatch {Level : Type} [DecidableEq Level]
    (assigned nationalStandard : Level) (different : assigned ≠ nationalStandard) :
    compliesWithEvaluationLevel true assigned nationalStandard = false := by
  simp [compliesWithEvaluationLevel, different]

example : compliesWithEvaluationLevel true (2 : Nat) 2 = true := by decide
example : compliesWithEvaluationLevel true (2 : Nat) 3 = false := by decide

end LocalLaw.«河北省».«本级».«河北省地震安全性评价管理条例»
