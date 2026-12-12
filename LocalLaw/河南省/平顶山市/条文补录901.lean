import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第二十四条（节选）　逾期不改正的，可以依法拆除。
条件许可行为
-/
def check_de5ed7ab6582_24 : Rule := ⟨.may, some "逾期不改正的", none, "依法拆除"⟩
theorem rule_de5ed7ab6582_24 (x : Request) :
    basis check_de5ed7ab6582_24 x = .allowed ↔ established check_de5ed7ab6582_24 x :=
  basis_iff check_de5ed7ab6582_24 x
example : tests check_de5ed7ab6582_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十六条（节选）　公民、法人和其他组织有权举报违法建设的行为。
主体权利行使
-/
def check_fc9e81568cf3_36 : Rule := ⟨.right, none, some "公民、法人和其他组织", "举报违法建设的行为"⟩
theorem rule_fc9e81568cf3_36 (x : Request) :
    basis check_fc9e81568cf3_36 x = .entitled ↔ established check_fc9e81568cf3_36 x :=
  basis_iff check_fc9e81568cf3_36 x
example : tests check_fc9e81568cf3_36 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
