import Std

/- 《中山市优化营商环境条例》
中山市人民代表大会常务委员会 · 索引公布日 2023-11-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
-/

namespace LocalLaw.«广东省».«中山市».«中山市优化营商环境条例»

/- 原文
第十五条　市人民政府及其有关部门应当建立完善优惠政策免于申报的工作机制，通过信息共享、大数据分析等方式，对符合条件的市场主体实行优惠政策免予申报、直接享受；依照法律法规规章和国家、省有关规定，确需市场主体提出申请的优惠政策，应当简化申报手续，推行全程网上办理，实现一次申报、快速兑现。
-/

/- 符合条件主体的申报路径。符合优惠条件且无依法确需申请的情形时，免予申报直接享受 -/
def directBenefit (eligible applicationRequiredByRule : Bool) : Prop :=
  eligible = true ∧ applicationRequiredByRule = false

theorem directBenefitExcludedByApplication (eligible : Bool) :
    ¬ directBenefit eligible true := by
  intro h
  cases h.2

example : directBenefit true false := by
  unfold directBenefit
  decide
example : ¬ directBenefit false false := by
  unfold directBenefit
  decide

/- 原文
第五十二条　制定、修改与市场主体生产经营活动密切相关的政府规章、行政规范性文件和其他政策措施，应当进行公平竞争审查，经公平竞争审查认为具有排除、限制竞争效果且不符合例外规定的，不予出台或者调整至符合相关要求后出台；未经公平竞争审查的，不得出台。
-/

/- 所涉政策措施的出台审查门槛。须先审查，有排除或限制竞争效果且不符合例外规定时，现稿不得出台 -/
def passesCompetitionReviewGate (reviewed restrictsCompetition meetsException : Bool) : Prop :=
  reviewed = true ∧ (restrictsCompetition = false ∨ meetsException = true)

theorem restrictiveDraftRequiresException (reviewed exception : Bool)
    (h : passesCompetitionReviewGate reviewed true exception) : exception = true := by
  rcases h.2 with impossible | allowed
  · cases impossible
  · exact allowed

example : passesCompetitionReviewGate true true true := by
  unfold passesCompetitionReviewGate
  decide
example : ¬ passesCompetitionReviewGate true true false := by
  unfold passesCompetitionReviewGate
  decide
example : ¬ passesCompetitionReviewGate false false false := by
  unfold passesCompetitionReviewGate
  decide

end LocalLaw.«广东省».«中山市».«中山市优化营商环境条例»


/- 《中山市优化营商环境条例》
中山市人民代表大会常务委员会 · 索引公布日 2023-11-28，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
-/

namespace LocalLaw.«广东省».«中山市».«中山市优化营商环境条例».Extra42

/- 原文
第四十二条　行政执法部门依托一体化在线监管平台，加强行政执法数据汇聚和信息共享，通过智能化的监管手段，建立跨部门、跨地区、跨层级的监管数据申请、推送、反馈机制，实现多方联动、协同监管、风险研判和预测预警。
-/

/- 中山市行政执法部门的监管协同职责。依托一体化在线监管平台加强执法数据汇聚与信息共享，并建立跨部门、跨地区、跨层级的监管数据申请、推送和反馈机制。 -/
def meetsRegulatoryCoordinationDuties
    (usesIntegratedPlatform aggregatesData sharesInformation crossDepartment crossRegion crossLevel
      supportsRequest supportsPush supportsFeedback : Bool) : Bool :=
  usesIntegratedPlatform && aggregatesData && sharesInformation &&
    crossDepartment && crossRegion && crossLevel && supportsRequest && supportsPush && supportsFeedback

theorem missingFeedbackFailsMechanismRequirement
    (platform aggregation sharing departments regions levels request push : Bool) :
    meetsRegulatoryCoordinationDuties platform aggregation sharing departments regions levels request push false =
      false := by
  simp [meetsRegulatoryCoordinationDuties]

example : meetsRegulatoryCoordinationDuties true true true true true true true true true = true := by decide
example : meetsRegulatoryCoordinationDuties true true true true false true true true true = false := by decide

end LocalLaw.«广东省».«中山市».«中山市优化营商环境条例».Extra42
