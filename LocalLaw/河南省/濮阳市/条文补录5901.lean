import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第三条（节选）　扬尘污染防治实行预防为主、防治结合，遵循政府主导、属地管理、部门监管、企业主体、全民共治、损害担责的原则。
多项原则分项复核
-/
def check_3577e14b683f_3 : Rule :=
  ⟨"扬尘污染防治实行预防为主、防治结合，", "遵循", "政府主导", "属地管理", ["部门监管", "企业主体", "全民共治", "损害担责"]⟩
theorem rule_3577e14b683f_3 (e : Evidence) :
    review check_3577e14b683f_3 e = .met ↔ confirmed check_3577e14b683f_3 e :=
  met_iff check_3577e14b683f_3 e
example : tests check_3577e14b683f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
