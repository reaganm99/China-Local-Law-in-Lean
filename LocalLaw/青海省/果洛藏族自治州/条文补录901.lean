import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第三十三条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_07667c5b673a_33 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_07667c5b673a_33 (x : Request) :
    basis check_07667c5b673a_33 x = .allowed ↔ established check_07667c5b673a_33 x :=
  basis_iff check_07667c5b673a_33 x
example : tests check_07667c5b673a_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《果洛藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6
原文节选
第四十条（节选）　常务委员会会议审议地方性法规草案时，可以邀请有关的人大代表列席会议。
条件许可行为
-/
def check_07667c5b673a_40 : Rule := ⟨.may, some "常务委员会会议审议地方性法规草案时", none, "邀请有关的人大代表列席会议"⟩
theorem rule_07667c5b673a_40 (x : Request) :
    basis check_07667c5b673a_40 x = .allowed ↔ established check_07667c5b673a_40 x :=
  basis_iff check_07667c5b673a_40 x
example : tests check_07667c5b673a_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
