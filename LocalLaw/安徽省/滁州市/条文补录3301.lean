import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第二条（节选）　法律、法规对文物、古树名木和非物质文化遗产等的保护和管理另有规定的，从其规定。
另有规定转致核对
-/
def check_1ee4ce11d046_2 : Rule := ⟨"", "法律、法规对文物、古树名木和非物质文化遗产等的保护和管理", "另有规定", .alternative⟩
theorem rule_1ee4ce11d046_2 (e : Evidence) :
    review check_1ee4ce11d046_2 e = .refer ↔ directs check_1ee4ce11d046_2 e :=
  refer_iff check_1ee4ce11d046_2 e
example : tests check_1ee4ce11d046_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
