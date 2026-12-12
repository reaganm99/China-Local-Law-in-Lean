import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第四条（节选）　代表大会及其常务委员会可以就城乡建设与管理、环境保护和历史文化保护等方面的事项制定地方性法规。
主体许可行为
-/
def check_c870e5fa9ef4_4 : Rule := ⟨.may, none, some "代表大会及其常务委员会", "就城乡建设与管理、环境保护和历史文化保护等方面的事项制定地方性法规"⟩
theorem rule_c870e5fa9ef4_4 (x : Request) :
    basis check_c870e5fa9ef4_4 x = .allowed ↔ established check_c870e5fa9ef4_4 x :=
  basis_iff check_c870e5fa9ef4_4 x
example : tests check_c870e5fa9ef4_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第四十八条（节选）　召开审查会议时，可以要求自治州人民政府相关部门和单位到会说明情况、提供相关资料。
条件许可行为
-/
def check_c870e5fa9ef4_48 : Rule := ⟨.may, some "召开审查会议时", none, "要求自治州人民政府相关部门和单位到会说明情况、提供相关资料"⟩
theorem rule_c870e5fa9ef4_48 (x : Request) :
    basis check_c870e5fa9ef4_48 x = .allowed ↔ established check_c870e5fa9ef4_48 x :=
  basis_iff check_c870e5fa9ef4_48 x
example : tests check_c870e5fa9ef4_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
