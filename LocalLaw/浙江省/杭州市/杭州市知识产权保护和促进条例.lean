import Std

/- 《杭州市知识产权保护和促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2024-12-06，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市知识产权保护和促进条例»

/- 原文
第七条　国家机关、社会团体、企事业单位应当加强知识产权法律法规、知识的宣传普及，增强全社会保护和促进知识产权的意识，营造尊重知识、崇尚创新、诚信守法、公平竞争的社会环境。
-/

/- 知识产权宣传普及义务。国家机关、社会团体和企事业单位均应加强知识产权法律法规和知识的宣传普及 -/
inductive OutreachActor
  | stateAgency | socialGroup | enterprise | publicInstitution | individual
  deriving DecidableEq

inductive OutreachTopic
  | intellectualPropertyLaw | intellectualPropertyKnowledge | unrelated
  deriving DecidableEq

def outreachRequired (actor : OutreachActor) (topic : OutreachTopic) : Prop :=
  actor ≠ .individual ∧
    (topic = .intellectualPropertyLaw ∨ topic = .intellectualPropertyKnowledge)

theorem enterprisesAndInstitutionsCoverBothTopics :
    outreachRequired .enterprise .intellectualPropertyLaw ∧
    outreachRequired .enterprise .intellectualPropertyKnowledge ∧
    outreachRequired .publicInstitution .intellectualPropertyLaw ∧
    outreachRequired .publicInstitution .intellectualPropertyKnowledge := by
  unfold outreachRequired
  decide

example : outreachRequired .socialGroup .intellectualPropertyKnowledge := by
  unfold outreachRequired
  decide
example : ¬ outreachRequired .individual .intellectualPropertyLaw := by
  unfold outreachRequired
  decide

/- 原文
第二十六条　电子商务平台经营者应当建立知识产权内部管理机制和侵权快速反应机制。在知识产权侵权纠纷中，涉诉知识产权已经被原登记机关宣告无效，但是相关行政诉讼尚未终结的，平台内经营者可以向电子商务平台经营者申请恢复链接或者服务，电子商务平台经营者审核后认为可以恢复链接或者服务的，可以要求平台内经营者提供担保，提供担保的金额应当综合考虑恢复链接或者服务可能给权利人造成的损失或者平台内经营者可得利益等因素。
-/

/- 电子商务平台恢复链接或服务的担保。涉诉知识产权由原登记机关宣告无效且相关行政诉讼尚未终结，平台内经营者申请恢复并经平台审核认可后，平台可要求担保 -/
def mayRequireRestorationSecurity
    (invalidationByRegistry proceedingPending applicationMade platformApproved : Bool) : Prop :=
  invalidationByRegistry = true ∧ proceedingPending = true ∧
    applicationMade = true ∧ platformApproved = true

theorem finishedProceedingDefeatsSecurityPermission
    {invalidationByRegistry proceedingPending applicationMade platformApproved : Bool}
    (finished : proceedingPending = false) :
    ¬ mayRequireRestorationSecurity invalidationByRegistry proceedingPending applicationMade platformApproved := by
  intro permission
  have pending := permission.2.1
  rw [finished] at pending
  contradiction

example : mayRequireRestorationSecurity true true true true := by
  unfold mayRequireRestorationSecurity
  decide
example : ¬ mayRequireRestorationSecurity true true true false := by
  unfold mayRequireRestorationSecurity
  decide

end LocalLaw.«浙江省».«杭州市».«杭州市知识产权保护和促进条例»
