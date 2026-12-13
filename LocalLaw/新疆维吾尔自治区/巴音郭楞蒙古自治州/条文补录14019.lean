import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第十一条（节选）　市人民政府应当按照合理布局、便民高效的原则，
并列原则分项复核
-/
def check_abde26052107_11 : Rule :=
  ⟨"市人民政府应当", "按照", "合理布局", "便民高效", []⟩
theorem rule_abde26052107_11 (e : Evidence) :
    review check_abde26052107_11 e = .met ↔ confirmed check_abde26052107_11 e :=
  met_iff check_abde26052107_11 e
example : tests check_abde26052107_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
