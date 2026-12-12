import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第三十二条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_79f67560119f_32 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_79f67560119f_32 (x : Request) :
    basis check_79f67560119f_32 x = .allowed ↔ established check_79f67560119f_32 x :=
  basis_iff check_79f67560119f_32 x
example : tests check_79f67560119f_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第五十二条（节选）　州人民代表大会有关专门委员会、常务委员会法制工作委员会可以组织对自治条例、有关单行条例和地方性法规或者自治条例、单行条例、地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_79f67560119f_52 : Rule := ⟨.may, none, some "州人民代表大会有关专门委员会、常务委员会法制工作委员会", "组织对自治条例、有关单行条例和地方性法规或者自治条例、单行条例、地方性法规中的有关规定进行立法后评估"⟩
theorem rule_79f67560119f_52 (x : Request) :
    basis check_79f67560119f_52 x = .allowed ↔ established check_79f67560119f_52 x :=
  basis_iff check_79f67560119f_52 x
example : tests check_79f67560119f_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
