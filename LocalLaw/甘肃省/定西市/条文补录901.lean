import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第三十一条（节选）　如果市人民代表大会常务委员会主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向市人民代表大会常务委员会提出。
条件许可行为
-/
def check_fe4c05c628f2_31 : Rule := ⟨.may, some "如果市人民代表大会常务委员会主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向市人民代表大会常务委员会提出"⟩
theorem rule_fe4c05c628f2_31 (x : Request) :
    basis check_fe4c05c628f2_31 x = .allowed ↔ established check_fe4c05c628f2_31 x :=
  basis_iff check_fe4c05c628f2_31 x
example : tests check_fe4c05c628f2_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
原文节选
第五十五条（节选）　市人民代表大会常务委员会法规案审议期间，市人民代表大会常务委员会组成人员、市人民代表大会代表可以要求组织视察、座谈或者听证。
条件许可行为
-/
def check_fe4c05c628f2_55 : Rule := ⟨.may, some "市人民代表大会常务委员会法规案审议期间", some "市人民代表大会常务委员会组成人员、市人民代表大会代表", "要求组织视察、座谈或者听证"⟩
theorem rule_fe4c05c628f2_55 (x : Request) :
    basis check_fe4c05c628f2_55 x = .allowed ↔ established check_fe4c05c628f2_55 x :=
  basis_iff check_fe4c05c628f2_55 x
example : tests check_fe4c05c628f2_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第十三条（节选）　气温异常时，县（区）人民政府可以决定提前或者延长供热。
条件许可行为
-/
def check_f61ebcd47d51_13 : Rule := ⟨.may, some "气温异常时", some "县（区）人民政府", "决定提前或者延长供热"⟩
theorem rule_f61ebcd47d51_13 (x : Request) :
    basis check_f61ebcd47d51_13 x = .allowed ↔ established check_f61ebcd47d51_13 x :=
  basis_iff check_f61ebcd47d51_13 x
example : tests check_f61ebcd47d51_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
