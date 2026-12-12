import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第四十五条（节选）　地方性法规、自治条例和单行条例对配套具体规定制定期限另有规定的，从其规定。
另有规定转致核对
-/
def check_de809fdb6188_45 : Rule := ⟨"", "地方性法规、自治条例和单行条例对配套具体规定制定期限", "另有规定", .alternative⟩
theorem rule_de809fdb6188_45 (e : Evidence) :
    review check_de809fdb6188_45 e = .refer ↔ directs check_de809fdb6188_45 e :=
  refer_iff check_de809fdb6188_45 e
example : tests check_de809fdb6188_45 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
