import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第三十一条（节选）　违反本条例有关规定的行为，法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cc5b01ca839c_31 : Rule := ⟨"违反本条例有关规定的行为，", "法律、法规", "已有法律责任规定", .liability⟩
theorem rule_cc5b01ca839c_31 (e : Evidence) :
    review check_cc5b01ca839c_31 e = .refer ↔ directs check_cc5b01ca839c_31 e :=
  refer_iff check_cc5b01ca839c_31 e
example : tests check_cc5b01ca839c_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第九条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_7e25c278474b_9 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_7e25c278474b_9 (e : Evidence) :
    review check_7e25c278474b_9 e = .refer ↔ directs check_7e25c278474b_9 e :=
  refer_iff check_7e25c278474b_9 e
example : tests check_7e25c278474b_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
