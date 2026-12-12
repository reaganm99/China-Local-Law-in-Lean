import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第四条（节选）　中小学校幼儿园餐饮管理遵循预防为主、全程控制、属地管理、学校落实、社会共治的原则。
多项原则分项复核
-/
def check_1074fba9df06_4 : Rule :=
  ⟨"中小学校幼儿园餐饮管理", "遵循", "预防为主", "全程控制", ["属地管理", "学校落实", "社会共治"]⟩
theorem rule_1074fba9df06_4 (e : Evidence) :
    review check_1074fba9df06_4 e = .met ↔ confirmed check_1074fba9df06_4 e :=
  met_iff check_1074fba9df06_4 e
example : tests check_1074fba9df06_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《驻马店市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e
原文节选
第三条（节选）　山体保护坚持统筹规划、生态优先、分类保护、合理利用、科学修复、损害担责的原则。
多项原则分项复核
-/
def check_5feb71f4ca71_3 : Rule :=
  ⟨"山体保护", "坚持", "统筹规划", "生态优先", ["分类保护", "合理利用", "科学修复", "损害担责"]⟩
theorem rule_5feb71f4ca71_3 (e : Evidence) :
    review check_5feb71f4ca71_3 e = .met ↔ confirmed check_5feb71f4ca71_3 e :=
  met_iff check_5feb71f4ca71_3 e
example : tests check_5feb71f4ca71_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
