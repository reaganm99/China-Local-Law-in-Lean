import Std

/- 《南京市人民代表大会议事规则》
南京市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-07
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
-/

namespace LocalLaw.«江苏省».«南京市».«南京市人民代表大会议事规则»

/- 原文
第五十五条　市人民代表大会会议期间，代表十人以上联名，可以书面提出对市人民政府和它所属各工作部门、市监察委员会、市中级人民法院、市人民检察院的质询案。
质询案应当写明质询的对象、质询的问题和内容。
-/

/- 质询案提出。会议期间十名以上代表联名书面提出，且载明法定对象、问题和内容。 -/
inductive InquiryTarget where
  | government | department | supervision | intermediateCourt | procuratorate | other
  deriving DecidableEq

def inquiryEligible (signers : Nat) (target : InquiryTarget)
    (inSession written namesTarget statesQuestion statesContent : Bool) : Prop :=
  10 ≤ signers ∧ target ≠ .other ∧ inSession = true ∧ written = true ∧
  namesTarget = true ∧ statesQuestion = true ∧ statesContent = true

theorem inquiry_requires_ten {signers target inSession written namesTarget statesQuestion statesContent}
    (h : inquiryEligible signers target inSession written namesTarget statesQuestion statesContent) :
    10 ≤ signers := h.1

example : inquiryEligible 10 .procuratorate true true true true true := by
  unfold inquiryEligible
  decide
example : ¬ inquiryEligible 9 .government true true true true true := by
  unfold inquiryEligible
  decide

/- 原文
第六十三条　代表要求在大会全体会议上发言的，应当在会前向秘书处报名，由大会执行主席安排发言顺序。代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
经会议主持人许可，发言时间可以适当延长。
-/

/- 主席团会议同一议题发言限次限时。适格发言人就同一议题可发言两次，第一次十五分钟、第二次十分钟为通常上限，经主持人许可可适当延长。 -/
def presidiumSpeechWithinLimits (eligible : Bool) (ordinal minutes : Nat)
    (approvedAppropriateExtension : Bool) : Prop :=
  eligible = true ∧
    ((ordinal = 1 ∧ (minutes ≤ 15 ∨ approvedAppropriateExtension = true)) ∨
     (ordinal = 2 ∧ (minutes ≤ 10 ∨ approvedAppropriateExtension = true)))

theorem presidium_no_third_speech (eligible : Bool) (minutes : Nat) (extension : Bool) :
    ¬ presidiumSpeechWithinLimits eligible 3 minutes extension := by
  simp [presidiumSpeechWithinLimits]

example : presidiumSpeechWithinLimits true 2 11 true := by
  unfold presidiumSpeechWithinLimits
  decide
example : ¬ presidiumSpeechWithinLimits true 2 11 false := by
  unfold presidiumSpeechWithinLimits
  decide

end LocalLaw.«江苏省».«南京市».«南京市人民代表大会议事规则»
