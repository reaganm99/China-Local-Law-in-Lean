import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《惠州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f145c2310c
原文节选
第二条（节选）　法律法规对古树名木、传统地名、文物、非物质文化遗产等的保护另有规定的，从其规定。
另有规定转致核对
-/
def check_635bac02ae35_2 : Rule := ⟨"", "法律法规对古树名木、传统地名、文物、非物质文化遗产等的保护", "另有规定", .alternative⟩
theorem rule_635bac02ae35_2 (e : Evidence) :
    review check_635bac02ae35_2 e = .refer ↔ directs check_635bac02ae35_2 e :=
  refer_iff check_635bac02ae35_2 e
example : tests check_635bac02ae35_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《惠州市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ecf52667365
原文节选
第三条（节选）　法律、法规对特定区域的用火管理另有规定的，从其规定。
另有规定转致核对
-/
def check_7d65edd5e64d_3 : Rule := ⟨"", "法律、法规对特定区域的用火管理", "另有规定", .alternative⟩
theorem rule_7d65edd5e64d_3 (e : Evidence) :
    review check_7d65edd5e64d_3 e = .refer ↔ directs check_7d65edd5e64d_3 e :=
  refer_iff check_7d65edd5e64d_3 e
example : tests check_7d65edd5e64d_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
