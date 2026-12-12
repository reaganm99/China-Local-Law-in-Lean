import Std

/- 《宿迁市窨井盖安全管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2025-10-13，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市窨井盖安全管理条例»

/- 原文
第十条　窨井盖设置应当符合科学设计、合理布设的原则。新建、改建、扩建管线工程的窨井盖设施应当与管线工程同步设计、同步施工、同步验收。
-/

/- 管线工程的窨井盖设施同步要求。新建、改建、扩建管线工程须在设计、施工、验收三个环节同步 -/
inductive PipelineProject where
  | newConstruction | reconstruction | expansion | other

def manholeCoverTimingSatisfied (project : PipelineProject)
    (designTogether constructionTogether acceptanceTogether : Bool) : Bool :=
  match project with
  | .newConstruction | .reconstruction | .expansion =>
    designTogether && constructionTogether && acceptanceTogether
  | .other => true

theorem acceptanceRequiredForPipelineProject (project : PipelineProject)
    (h : project ≠ .other) (designTogether constructionTogether : Bool) :
    manholeCoverTimingSatisfied project designTogether constructionTogether false = false := by
  cases project <;> simp_all [manholeCoverTimingSatisfied]

example : manholeCoverTimingSatisfied .expansion true true true = true := by decide
example : manholeCoverTimingSatisfied .reconstruction true false true = false := by decide

/- 原文
第十九条　当出现直接危及人身安全的紧急情况时，窨井盖维护管理责任主体未能按照本条例第十八条的规定进行处置的，窨井盖所在地镇人民政府、街道办事处应当先行应急处置，所需费用由窨井盖维护管理责任主体承担。
应急抢修涉及占用或者挖掘城市道路的，窨井盖维护管理责任主体向住房和城乡建设部门、公安交通管理部门报告后可以先行施工，再依法补办批准手续。
-/

/- 第一款先行应急处置及费用承担。直接危及人身安全的紧急情况中，维护管理责任主体未按第十八条处置时，属地镇政府或街道办先行处置，维护管理责任主体承担费用 -/
def localEmergencyResponseRequired (directThreatEmergency article18ResponseMissing : Prop) :
    Prop :=
  directThreatEmergency ∧ article18ResponseMissing

def responsiblePartyBearsEmergencyCosts
    (directThreatEmergency article18ResponseMissing : Prop) : Prop :=
  localEmergencyResponseRequired directThreatEmergency article18ResponseMissing

theorem emergencyResponseAndCosts (directThreatEmergency article18ResponseMissing : Prop)
    (hEmergency : directThreatEmergency) (hMissing : article18ResponseMissing) :
    localEmergencyResponseRequired directThreatEmergency article18ResponseMissing ∧
      responsiblePartyBearsEmergencyCosts directThreatEmergency article18ResponseMissing :=
  ⟨⟨hEmergency, hMissing⟩, ⟨hEmergency, hMissing⟩⟩

example : localEmergencyResponseRequired True True := by
  unfold localEmergencyResponseRequired
  decide

example : ¬ responsiblePartyBearsEmergencyCosts True False := by
  unfold responsiblePartyBearsEmergencyCosts localEmergencyResponseRequired
  decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市窨井盖安全管理条例»
