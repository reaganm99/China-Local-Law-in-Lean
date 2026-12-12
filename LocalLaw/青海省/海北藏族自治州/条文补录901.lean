import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第二十五条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_8a2adb595eb6_25 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_8a2adb595eb6_25 (x : Request) :
    basis check_8a2adb595eb6_25 x = .allowed ↔ established check_8a2adb595eb6_25 x :=
  basis_iff check_8a2adb595eb6_25 x
example : tests check_8a2adb595eb6_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十八条（节选）　州人民代表大会有关专门委员会、常务委员会工作机构可以组织对自治条例、单行条例、地方性法规或者自治条例、单行条例、地方性法规有关规定进行立法后评估。
主体许可行为
-/
def check_8a2adb595eb6_48 : Rule := ⟨.may, none, some "州人民代表大会有关专门委员会、常务委员会工作机构", "组织对自治条例、单行条例、地方性法规或者自治条例、单行条例、地方性法规有关规定进行立法后评估"⟩
theorem rule_8a2adb595eb6_48 (x : Request) :
    basis check_8a2adb595eb6_48 x = .allowed ↔ established check_8a2adb595eb6_48 x :=
  basis_iff check_8a2adb595eb6_48 x
example : tests check_8a2adb595eb6_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
