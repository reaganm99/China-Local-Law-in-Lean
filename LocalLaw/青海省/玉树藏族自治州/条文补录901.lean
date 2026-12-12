import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第二十九条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_210033aa5c82_29 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_210033aa5c82_29 (x : Request) :
    basis check_210033aa5c82_29 x = .allowed ↔ established check_210033aa5c82_29 x :=
  basis_iff check_210033aa5c82_29 x
example : tests check_210033aa5c82_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第四十八条（节选）　自治州人民政府、专门委员会以及县（市）人民代表大会常务委员会可以向常务委员会提出自治条例、单行条例、地方性法规解释要求。
主体许可行为
-/
def check_210033aa5c82_48 : Rule := ⟨.may, none, some "自治州人民政府、专门委员会以及县（市）人民代表大会常务委员会", "向常务委员会提出自治条例、单行条例、地方性法规解释要求"⟩
theorem rule_210033aa5c82_48 (x : Request) :
    basis check_210033aa5c82_48 x = .allowed ↔ established check_210033aa5c82_48 x :=
  basis_iff check_210033aa5c82_48 x
example : tests check_210033aa5c82_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第五十四条（节选）　有关的专门委员会或者常务委员会法制工作委员会可以组织对自治条例、单行条例、地方性法规或者自治条例、单行条例、地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_210033aa5c82_54 : Rule := ⟨.may, none, some "有关的专门委员会或者常务委员会法制工作委员会", "组织对自治条例、单行条例、地方性法规或者自治条例、单行条例、地方性法规中有关规定进行立法后评估"⟩
theorem rule_210033aa5c82_54 (x : Request) :
    basis check_210033aa5c82_54 x = .allowed ↔ established check_210033aa5c82_54 x :=
  basis_iff check_210033aa5c82_54 x
example : tests check_210033aa5c82_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
