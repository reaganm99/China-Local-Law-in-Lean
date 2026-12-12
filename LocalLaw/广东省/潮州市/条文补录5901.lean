import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第三条（节选）　古茶树保护、管理和利用，坚持保护优先、科学管理、有序开发、可持续利用的原则，
多项原则分项复核
-/
def check_c1244ccf90f3_3 : Rule :=
  ⟨"古茶树保护、管理和利用，", "坚持", "保护优先", "科学管理", ["有序开发", "可持续利用"]⟩
theorem rule_c1244ccf90f3_3 (e : Evidence) :
    review check_c1244ccf90f3_3 e = .met ↔ confirmed check_c1244ccf90f3_3 e :=
  met_iff check_c1244ccf90f3_3 e
example : tests check_c1244ccf90f3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
