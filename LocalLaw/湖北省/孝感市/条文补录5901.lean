import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《孝感市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329e71ba084c
原文节选
第二十六条（节选）　街道办事处、乡镇人民政府应当会同城市管理主管部门，按照方便群众、合理布局的原则，
并列原则分项复核
-/
def check_43dd72750018_26 : Rule :=
  ⟨"街道办事处、乡镇人民政府应当会同城市管理主管部门，", "按照", "方便群众", "合理布局", []⟩
theorem rule_43dd72750018_26 (e : Evidence) :
    review check_43dd72750018_26 e = .met ↔ confirmed check_43dd72750018_26 e :=
  met_iff check_43dd72750018_26 e
example : tests check_43dd72750018_26 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
