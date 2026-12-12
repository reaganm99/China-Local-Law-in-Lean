import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已经作出处罚规定的，从其规定。
处罚转致核对
-/
def check_abb0fd635a27_39 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经作出处罚规定", .penalty⟩
theorem rule_abb0fd635a27_39 (e : Evidence) :
    review check_abb0fd635a27_39 e = .refer ↔ directs check_abb0fd635a27_39 e :=
  refer_iff check_abb0fd635a27_39 e
example : tests check_abb0fd635a27_39 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
