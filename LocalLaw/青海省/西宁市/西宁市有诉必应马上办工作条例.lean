import Std

/- 《西宁市有诉必应马上办工作条例》
西宁市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市有诉必应马上办工作条例»

/- 原文
第四条　有诉必应马上办工作通过电话、来信、网络平台等多种渠道受理诉求事项，实行集中受理、归口办理、分级负责、协调联动、限时办结、监督评价的工作机制。
-/

/- 受理渠道与工作机制。以电话、来信、网络平台等渠道受理诉求，并实行六项工作机制。 -/
inductive RequestChannel where
  | telephone | letter | onlinePlatform | other (accepted : Bool)

def acceptsRequest : RequestChannel → Bool
  | .telephone | .letter | .onlinePlatform => true
  | .other accepted => accepted

def completeRequestMechanism (centralIntake routedHandling tieredResponsibility
    coordination timelyClosure supervisedEvaluation : Bool) : Bool :=
  centralIntake && routedHandling && tieredResponsibility &&
    coordination && timelyClosure && supervisedEvaluation

theorem listedChannelsAndRequiredMechanism (a b c d e f : Bool) :
    acceptsRequest .telephone = true ∧ acceptsRequest .letter = true ∧
    acceptsRequest .onlinePlatform = true ∧
    (completeRequestMechanism a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true) := by
  simp [completeRequestMechanism, acceptsRequest, Bool.and_eq_true, and_assoc]

example : completeRequestMechanism true true true true true true = true := by decide
example : completeRequestMechanism true true true true false true = false := by decide

end LocalLaw.«青海省».«西宁市».«西宁市有诉必应马上办工作条例»
