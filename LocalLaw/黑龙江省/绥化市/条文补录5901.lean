import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八十九条（节选）　常务委员会根据立法工作需要，按照专业门类健全、知识结构合理、人员规模适度的原则，
多项原则分项复核
-/
def check_6afa2c987780_89 : Rule :=
  ⟨"常务委员会根据立法工作需要，", "按照", "专业门类健全", "知识结构合理", ["人员规模适度"]⟩
theorem rule_6afa2c987780_89 (e : Evidence) :
    review check_6afa2c987780_89 e = .met ↔ confirmed check_6afa2c987780_89 e :=
  met_iff check_6afa2c987780_89 e
example : tests check_6afa2c987780_89 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《绥化市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e
原文节选
第三条（节选）　安肇新河流域水污染防治应当坚持预防为主、防治结合、协同共治的原则，
多项原则分项复核
-/
def check_3807ba8aef1f_3 : Rule :=
  ⟨"安肇新河流域水污染防治应当", "坚持", "预防为主", "防治结合", ["协同共治"]⟩
theorem rule_3807ba8aef1f_3 (e : Evidence) :
    review check_3807ba8aef1f_3 e = .met ↔ confirmed check_3807ba8aef1f_3 e :=
  met_iff check_3807ba8aef1f_3 e
example : tests check_3807ba8aef1f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
