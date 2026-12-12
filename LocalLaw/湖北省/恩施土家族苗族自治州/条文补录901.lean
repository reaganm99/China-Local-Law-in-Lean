import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第十三条（节选）　国家机关、政党、团体、组织以及公民可以向常务委员会提出制定法规的立法建议。
主体许可行为
-/
def check_e974b325f56d_13 : Rule := ⟨.may, none, some "国家机关、政党、团体、组织以及公民", "向常务委员会提出制定法规的立法建议"⟩
theorem rule_e974b325f56d_13 (x : Request) :
    basis check_e974b325f56d_13 x = .allowed ↔ established check_e974b325f56d_13 x :=
  basis_iff check_e974b325f56d_13 x
example : tests check_e974b325f56d_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第三十七条（节选）　常务委员会其他组成人员可以发表意见；
主体许可行为
-/
def check_e974b325f56d_37 : Rule := ⟨.may, none, some "常务委员会其他组成人员", "发表意见"⟩
theorem rule_e974b325f56d_37 (x : Request) :
    basis check_e974b325f56d_37 x = .allowed ↔ established check_e974b325f56d_37 x :=
  basis_iff check_e974b325f56d_37 x
example : tests check_e974b325f56d_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
