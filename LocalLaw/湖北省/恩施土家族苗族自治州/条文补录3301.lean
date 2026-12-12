import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《恩施土家族苗族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d
原文节选
第八条（节选）　法律对自治州制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_e974b325f56d_8 : Rule := ⟨"", "法律对自治州制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_e974b325f56d_8 (e : Evidence) :
    review check_e974b325f56d_8 e = .refer ↔ directs check_e974b325f56d_8 e :=
  refer_iff check_e974b325f56d_8 e
example : tests check_e974b325f56d_8 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
