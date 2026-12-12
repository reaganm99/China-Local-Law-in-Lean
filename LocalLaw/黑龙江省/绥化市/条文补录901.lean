import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第四十五条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_6afa2c987780_45 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_6afa2c987780_45 (x : Request) :
    basis check_6afa2c987780_45 x = .allowed ↔ established check_6afa2c987780_45 x :=
  basis_iff check_6afa2c987780_45 x
example : tests check_6afa2c987780_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第五十四条（节选）　不能出席会议审议的，可以提交书面审议意见。
条件许可行为
-/
def check_6afa2c987780_54 : Rule := ⟨.may, some "不能出席会议审议的", none, "提交书面审议意见"⟩
theorem rule_6afa2c987780_54 (x : Request) :
    basis check_6afa2c987780_54 x = .allowed ↔ established check_6afa2c987780_54 x :=
  basis_iff check_6afa2c987780_54 x
example : tests check_6afa2c987780_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第三十四条（节选）　对不听劝阻的，可以拒绝提供停车服务。
条件许可行为
-/
def check_ccd3b0747a7a_34 : Rule := ⟨.may, some "对不听劝阻的", none, "拒绝提供停车服务"⟩
theorem rule_ccd3b0747a7a_34 (x : Request) :
    basis check_ccd3b0747a7a_34 x = .allowed ↔ established check_ccd3b0747a7a_34 x :=
  basis_iff check_ccd3b0747a7a_34 x
example : tests check_ccd3b0747a7a_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
