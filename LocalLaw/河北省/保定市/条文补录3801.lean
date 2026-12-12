import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第六条（节选）　各级有关部门、单位应当按照各自职责和本条例有关规定，共同做好历史文化名城保护工作。
依规办理核对
-/
def check_58cdca8ade8f_6 : Rule := ⟨"各级有关部门、单位", none, .applyRule, "各自职责和本条例有关规定",
    "各自职责和本条例有关规定", [], some "共同做好历史文化名城保护工作"⟩
theorem rule_58cdca8ade8f_6 (e : Evidence) :
    review check_58cdca8ade8f_6 e = .unmet ↔ gap check_58cdca8ade8f_6 e :=
  gap_iff check_58cdca8ade8f_6 e
example : tests check_58cdca8ade8f_6 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第四条（节选）　定窑文化保护传承利用应当坚持政府主导、社会参与、保护为主、合理利用、开放包容、创新发展的原则。
原则适用核对
-/
def check_269d24d62c1c_4 : Rule := ⟨"定窑文化保护传承利用", none, .principle, "政府主导、社会参与、保护为主、合理利用、开放包容、创新发展的原则",
    "政府主导、社会参与、保护为主、合理利用、开放包容、创新发展的原则", [], none⟩
theorem rule_269d24d62c1c_4 (e : Evidence) :
    review check_269d24d62c1c_4 e = .unmet ↔ gap check_269d24d62c1c_4 e :=
  gap_iff check_269d24d62c1c_4 e
example : tests check_269d24d62c1c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第四条（节选）　白洋淀上游生态环境保护应当坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则。
原则适用核对
-/
def check_78435a9a53f3_4 : Rule := ⟨"白洋淀上游生态环境保护", none, .principle, "保护优先、预防为主、综合治理、公众参与、损害担责的原则",
    "保护优先、预防为主、综合治理、公众参与、损害担责的原则", [], none⟩
theorem rule_78435a9a53f3_4 (e : Evidence) :
    review check_78435a9a53f3_4 e = .unmet ↔ gap check_78435a9a53f3_4 e :=
  gap_iff check_78435a9a53f3_4 e
example : tests check_78435a9a53f3_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十八条（节选）　城镇污水集中处理设施出水水质应当执行国家或者地方水污染物排放标准。
遵守执行核对
-/
def check_78435a9a53f3_28 : Rule := ⟨"城镇污水集中处理设施出水水质", none, .observe, "国家或者地方水污染物排放标准",
    "国家或者地方水污染物排放标准", [], none⟩
theorem rule_78435a9a53f3_28 (e : Evidence) :
    review check_78435a9a53f3_28 e = .unmet ↔ gap check_78435a9a53f3_28 e :=
  gap_iff check_78435a9a53f3_28 e
example : tests check_78435a9a53f3_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第三条（节选）　禁牧应当遵循统筹规划、生态优先、兼顾民生、科学管理、应禁必禁、政府主导、群众参与的原则。
原则适用核对
-/
def check_c6b513582776_3 : Rule := ⟨"禁牧", none, .principle, "统筹规划、生态优先、兼顾民生、科学管理、应禁必禁、政府主导、群众参与的原则",
    "统筹规划、生态优先、兼顾民生、科学管理、应禁必禁、政府主导、群众参与的原则", [], none⟩
theorem rule_c6b513582776_3 (e : Evidence) :
    review check_c6b513582776_3 e = .unmet ↔ gap check_c6b513582776_3 e :=
  gap_iff check_c6b513582776_3 e
example : tests check_c6b513582776_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
