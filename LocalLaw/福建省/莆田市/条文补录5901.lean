import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、系统推进、倡导为主、奖惩结合的原则，
多项原则分项复核
-/
def check_cbbd90c03a4a_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "系统推进", ["倡导为主", "奖惩结合"]⟩
theorem rule_cbbd90c03a4a_3 (e : Evidence) :
    review check_cbbd90c03a4a_3 e = .met ↔ confirmed check_cbbd90c03a4a_3 e :=
  met_iff check_cbbd90c03a4a_3 e
example : tests check_cbbd90c03a4a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
