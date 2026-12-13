import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第十二条（节选）　法律法规和国家有关规定对国土空间总体规划的编制、批准和修改另有规定的，从其规定；
另有规定转致核对
-/
def check_07312b78c923_12 : Rule := ⟨"", "法律法规和国家有关规定对国土空间总体规划的编制、批准和修改", "另有规定", .alternative⟩
theorem rule_07312b78c923_12 (e : Evidence) :
    review check_07312b78c923_12 e = .refer ↔ directs check_07312b78c923_12 e :=
  refer_iff check_07312b78c923_12 e
example : tests check_07312b78c923_12 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
