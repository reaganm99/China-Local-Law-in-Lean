import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第二条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_04431e27f7f3_2 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_04431e27f7f3_2 (e : Evidence) :
    review check_04431e27f7f3_2 e = .met ↔ confirmed check_04431e27f7f3_2 e :=
  met_iff check_04431e27f7f3_2 e
example : tests check_04431e27f7f3_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第三条（节选）　扬尘污染防治应当坚持属地管理、预防为主、防治结合的原则，
多项原则分项复核
-/
def check_d72094e7abe1_3 : Rule :=
  ⟨"扬尘污染防治应当", "坚持", "属地管理", "预防为主", ["防治结合"]⟩
theorem rule_d72094e7abe1_3 (e : Evidence) :
    review check_d72094e7abe1_3 e = .met ↔ confirmed check_d72094e7abe1_3 e :=
  met_iff check_d72094e7abe1_3 e
example : tests check_d72094e7abe1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第三条（节选）　水产养殖尾水污染防治坚持科学规划、预防为主、防治结合、综合利用、损害担责的原则，
多项原则分项复核
-/
def check_9c88f3b46281_3 : Rule :=
  ⟨"水产养殖尾水污染防治", "坚持", "科学规划", "预防为主", ["防治结合", "综合利用", "损害担责"]⟩
theorem rule_9c88f3b46281_3 (e : Evidence) :
    review check_9c88f3b46281_3 e = .met ↔ confirmed check_9c88f3b46281_3 e :=
  met_iff check_9c88f3b46281_3 e
example : tests check_9c88f3b46281_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第三条（节选）　石望铸钱遗址保护工作坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_e518e128b07e_3 : Rule :=
  ⟨"石望铸钱遗址保护工作", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_e518e128b07e_3 (e : Evidence) :
    review check_e518e128b07e_3 e = .met ↔ confirmed check_e518e128b07e_3 e :=
  met_iff check_e518e128b07e_3 e
example : tests check_e518e128b07e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
