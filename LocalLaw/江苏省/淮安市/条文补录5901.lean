import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《淮安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_86e46b5115c1_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_86e46b5115c1_3 (e : Evidence) :
    review check_86e46b5115c1_3 e = .met ↔ confirmed check_86e46b5115c1_3 e :=
  met_iff check_86e46b5115c1_3 e
example : tests check_86e46b5115c1_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第四条（节选）　停车场管理坚持统筹规划、配套建设、有效利用、社会共治的原则。
多项原则分项复核
-/
def check_abb0fd635a27_4 : Rule :=
  ⟨"停车场管理", "坚持", "统筹规划", "配套建设", ["有效利用", "社会共治"]⟩
theorem rule_abb0fd635a27_4 (e : Evidence) :
    review check_abb0fd635a27_4 e = .met ↔ confirmed check_abb0fd635a27_4 e :=
  met_iff check_abb0fd635a27_4 e
example : tests check_abb0fd635a27_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第四条（节选）　农贸市场监督管理工作遵循科学规划、规范建设、各司其职、属地管理的原则。
多项原则分项复核
-/
def check_be9b66173cfc_4 : Rule :=
  ⟨"农贸市场监督管理工作", "遵循", "科学规划", "规范建设", ["各司其职", "属地管理"]⟩
theorem rule_be9b66173cfc_4 (e : Evidence) :
    review check_be9b66173cfc_4 e = .met ↔ confirmed check_be9b66173cfc_4 e :=
  met_iff check_be9b66173cfc_4 e
example : tests check_be9b66173cfc_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三条（节选）　纪念地和纪念设施的保护遵循科学规划、统一管理、属地保护、合理利用的原则。
多项原则分项复核
-/
def check_82a6b1e7246f_3 : Rule :=
  ⟨"纪念地和纪念设施的保护", "遵循", "科学规划", "统一管理", ["属地保护", "合理利用"]⟩
theorem rule_82a6b1e7246f_3 (e : Evidence) :
    review check_82a6b1e7246f_3 e = .met ↔ confirmed check_82a6b1e7246f_3 e :=
  met_iff check_82a6b1e7246f_3 e
example : tests check_82a6b1e7246f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第四条（节选）　大运河文化遗产保护遵循科学规划、统一管理、分级负责、突出保护、强化传承、合理利用的原则。
多项原则分项复核
-/
def check_6d9eb4f7537e_4 : Rule :=
  ⟨"大运河文化遗产保护", "遵循", "科学规划", "统一管理", ["分级负责", "突出保护", "强化传承", "合理利用"]⟩
theorem rule_6d9eb4f7537e_4 (e : Evidence) :
    review check_6d9eb4f7537e_4 e = .met ↔ confirmed check_6d9eb4f7537e_4 e :=
  met_iff check_6d9eb4f7537e_4 e
example : tests check_6d9eb4f7537e_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
原文节选
第三条（节选）　建筑垃圾管理遵循减量化、资源化、无害化的原则，
多项原则分项复核
-/
def check_34dc7f8cd778_3 : Rule :=
  ⟨"建筑垃圾管理", "遵循", "减量化", "资源化", ["无害化"]⟩
theorem rule_34dc7f8cd778_3 (e : Evidence) :
    review check_34dc7f8cd778_3 e = .met ↔ confirmed check_34dc7f8cd778_3 e :=
  met_iff check_34dc7f8cd778_3 e
example : tests check_34dc7f8cd778_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第三条（节选）　湿地保护遵循保护优先、严格管理、系统治理、科学修复、合理利用的原则。
多项原则分项复核
-/
def check_bfc91567ae57_3 : Rule :=
  ⟨"湿地保护", "遵循", "保护优先", "严格管理", ["系统治理", "科学修复", "合理利用"]⟩
theorem rule_bfc91567ae57_3 (e : Evidence) :
    review check_bfc91567ae57_3 e = .met ↔ confirmed check_bfc91567ae57_3 e :=
  met_iff check_bfc91567ae57_3 e
example : tests check_bfc91567ae57_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮安市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b
原文节选
第四条（节选）　餐厨垃圾管理坚持减量化、资源化和无害化的原则，
并列原则分项复核
-/
def check_98ee892d7c26_4 : Rule :=
  ⟨"餐厨垃圾管理", "坚持", "减量化", "资源化和无害化", []⟩
theorem rule_98ee892d7c26_4 (e : Evidence) :
    review check_98ee892d7c26_4 e = .met ↔ confirmed check_98ee892d7c26_4 e :=
  met_iff check_98ee892d7c26_4 e
example : tests check_98ee892d7c26_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
