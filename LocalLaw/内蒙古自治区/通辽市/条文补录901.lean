import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《通辽市校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138
原文节选
第十八条（节选）　任何单位和个人有权对校外托管机构的违法行为进行投诉、举报。
主体权利行使
-/
def check_de3ca5baed3b_18 : Rule := ⟨.right, none, some "任何单位和个人", "对校外托管机构的违法行为进行投诉、举报"⟩
theorem rule_de3ca5baed3b_18 (x : Request) :
    basis check_de3ca5baed3b_18 x = .entitled ↔ established check_de3ca5baed3b_18 x :=
  basis_iff check_de3ca5baed3b_18 x
example : tests check_de3ca5baed3b_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
