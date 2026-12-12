import Std

/- 《扬州市生活垃圾分类管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市生活垃圾分类管理条例»

/- 原文
第二十二条　县（市、区）城市管理部门应当在分类、定点投放的基础上，按照循序渐进、因地制宜的原则，逐步推行定时投放，合理制定生活垃圾定时定点投放实施方案，经公开征求意见后组织实施。
-/

/- 生活垃圾定时定点投放实施方案的形成和实施。县（市、区）城市管理部门在分类及定点投放的基础上制定方案，组织实施前应公开征求意见。 -/
def timedPlanRequirementsMet
    (separateDisposal fixedDisposalPoints planFormulated publiclyConsultedBeforeImplementation : Bool) :
    Bool :=
  separateDisposal && fixedDisposalPoints && planFormulated && publiclyConsultedBeforeImplementation

theorem consultationStillRequiredWithSeparateFixedPointDisposal (consulted : Bool)
    (h : timedPlanRequirementsMet true true true consulted = true) :
    consulted = true := by
  simpa [timedPlanRequirementsMet] using h

example : timedPlanRequirementsMet true true true true = true := rfl
example : timedPlanRequirementsMet true true true false = false := rfl

/- 原文
第二十九条　生活垃圾应当按照下列规定分类处置：
（一）可回收物采用资源化利用方式处置；
（二）有害垃圾、厨余垃圾、其他垃圾分别交由具备相应条件的单位进行处置。
-/

/- 分类处置方式。可回收物采用资源化方式处置，有害垃圾、厨余垃圾及其他垃圾分别交由具备相应条件的单位处置。 -/
inductive HouseholdWasteStream where
  | recyclable
  | hazardous
  | kitchen
  | residual

def classifiedDisposalRequirementsMet (stream : HouseholdWasteStream)
    (resourceRecovery transferredToQualifiedUnitForStream : Bool) : Bool :=
  match stream with
  | .recyclable => resourceRecovery
  | .hazardous | .kitchen | .residual => transferredToQualifiedUnitForStream

theorem otherWasteStreamsRequireCorrespondinglyQualifiedUnit (stream : HouseholdWasteStream)
    (h : stream ≠ .recyclable) (recovery qualifiedTransfer : Bool) :
    classifiedDisposalRequirementsMet stream recovery qualifiedTransfer = qualifiedTransfer := by
  cases stream with
  | recyclable => exact False.elim (h rfl)
  | hazardous | kitchen | residual => rfl

example : classifiedDisposalRequirementsMet .recyclable true false = true := rfl
example : classifiedDisposalRequirementsMet .kitchen true false = false := rfl
example : classifiedDisposalRequirementsMet .hazardous false true = true := rfl

end LocalLaw.«江苏省».«扬州市».«扬州市生活垃圾分类管理条例»
