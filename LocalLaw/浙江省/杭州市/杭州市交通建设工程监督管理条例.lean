import Std

/- 《杭州市交通建设工程监督管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-25，施行日 2024-12-25
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市交通建设工程监督管理条例»

/- 原文
第二条　本市行政区域内交通建设工程的建设活动及其监督管理适用本条例。
本条例所称交通建设工程，是指市、区、县（市）交通运输主管部门负责监督管理的新建、改建、扩建的公路工程和水运工程。
专用航道的工程建设和抢险救灾工程建设活动，不适用本条例。
-/

/- 第二条适用范围。在杭州市行政区域内、由市或区县（市）交通运输主管部门监督管理的新建、改建或扩建公路工程和水运工程的建设及其监督管理适用本条例，但专用航道和抢险救灾工程除外 -/
def applies (inHangzhou supervised newRebuiltOrExpanded roadOrWaterway
    dedicatedWaterway emergencyRelief : Bool) : Bool :=
  inHangzhou && supervised && newRebuiltOrExpanded && roadOrWaterway &&
    !dedicatedWaterway && !emergencyRelief

theorem scopeException (localArea supervised projectWork roadOrWaterway dedicated emergency : Bool)
    (excluded : dedicated = true ∨ emergency = true) :
    applies localArea supervised projectWork roadOrWaterway dedicated emergency = false := by
  rcases excluded with h | h <;> simp [applies, h]

example : applies true true true true false false = true := by decide
example : applies true true true true false true = false := by decide

/- 原文
第三十四条　被检查单位和有关人员应当接受交通运输主管部门、质量安全监督机构和造价管理机构依法实施的监督检查，如实提供有关情况和资料，不得拒绝检查或者隐匿、谎报有关情况和资料。
-/

/- 第三十四条受检义务。以被检查单位或有关人员受到所列机构依法实施的监督检查为前提，该方须接受检查、如实提供情况和资料，且不得隐匿 -/
def satisfiesInspectionDuty (subjectToLawfulInspection acceptsInspection truthful
    concealsInformation : Bool) : Bool :=
  !subjectToLawfulInspection || (acceptsInspection && truthful && !concealsInformation)

theorem concealmentViolatesInspectionDuty (acceptsInspection truthful : Bool) :
    satisfiesInspectionDuty true acceptsInspection truthful true = false := by
  simp [satisfiesInspectionDuty]

example : satisfiesInspectionDuty true true true false = true := by decide
example : satisfiesInspectionDuty true true false false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市交通建设工程监督管理条例»


/- 《杭州市交通建设工程监督管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-25，施行日 2024-12-25
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市交通建设工程监督管理条例».Extra47

/- 原文
第四十七条　本条例所称的交通建设工程从业单位包括从事交通建设工程建设、勘察设计、施工、工程监理、设计咨询、造价咨询、试验检测、施工监控等工作的单位，以及相关设备、材料的供应单位。
-/

/- 交通建设工程从业单位定义。建设勘察设计施工监理咨询检测监控及相关设备材料供应单位均纳入 -/
def transportProjectParticipantScope (transportConstructionProject constructionOrSurveyDesign supervisionOrConsulting testingOrMonitoring equipmentMaterialSupplier : Bool) : Bool :=
  transportConstructionProject && (constructionOrSurveyDesign || supervisionOrConsulting || testingOrMonitoring || equipmentMaterialSupplier)

theorem transportProjectParticipantScopeBoundary :
    transportProjectParticipantScope true true true true true = true ∧ transportProjectParticipantScope false true true true true = false := by decide

example : transportProjectParticipantScope true true true true true = true := by decide
example : transportProjectParticipantScope false true true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市交通建设工程监督管理条例».Extra47
