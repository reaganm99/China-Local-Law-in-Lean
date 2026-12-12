import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第二条（节选）　地方性法规对坎儿井的保护利用另有规定的，从其规定。
另有规定转致核对
-/
def check_ae5f29ab3957_2 : Rule := ⟨"", "地方性法规对坎儿井的保护利用", "另有规定", .alternative⟩
theorem rule_ae5f29ab3957_2 (e : Evidence) :
    review check_ae5f29ab3957_2 e = .refer ↔ directs check_ae5f29ab3957_2 e :=
  refer_iff check_ae5f29ab3957_2 e
example : tests check_ae5f29ab3957_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
