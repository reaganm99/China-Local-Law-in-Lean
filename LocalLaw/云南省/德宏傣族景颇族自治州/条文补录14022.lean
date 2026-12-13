import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《德宏傣族景颇族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192700706c536d9
原文节选
第二十二条（节选）　拒不改正的，可以处200元以上500元以下罚款。
条件许可行为
-/
def check_a0f84fdbd3e2_22 : Rule := ⟨.may, some "拒不改正的", none, "处200元以上500元以下罚款"⟩
theorem rule_a0f84fdbd3e2_22 (x : Request) :
    basis check_a0f84fdbd3e2_22 x = .allowed ↔ established check_a0f84fdbd3e2_22 x :=
  basis_iff check_a0f84fdbd3e2_22 x
example : tests check_a0f84fdbd3e2_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
