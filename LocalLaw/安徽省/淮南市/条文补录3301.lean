import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第二条（节选）　法律、法规对森林公园、湿地公园、风景区等管理另有规定的，从其规定。
另有规定转致核对
-/
def check_418d09fd4e43_2 : Rule := ⟨"", "法律、法规对森林公园、湿地公园、风景区等管理", "另有规定", .alternative⟩
theorem rule_418d09fd4e43_2 (e : Evidence) :
    review check_418d09fd4e43_2 e = .refer ↔ directs check_418d09fd4e43_2 e :=
  refer_iff check_418d09fd4e43_2 e
example : tests check_418d09fd4e43_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
