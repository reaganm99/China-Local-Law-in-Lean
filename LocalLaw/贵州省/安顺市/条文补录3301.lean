import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第四十条（节选）　违反本条例规定的其他违法行为，法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_4ffdf117a502_40 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律、法规", "有处罚规定", .penalty⟩
theorem rule_4ffdf117a502_40 (e : Evidence) :
    review check_4ffdf117a502_40 e = .refer ↔ directs check_4ffdf117a502_40 e :=
  refer_iff check_4ffdf117a502_40 e
example : tests check_4ffdf117a502_40 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_f014f29b09b3_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_f014f29b09b3_4 (e : Evidence) :
    review check_f014f29b09b3_4 e = .refer ↔ directs check_f014f29b09b3_4 e :=
  refer_iff check_f014f29b09b3_4 e
example : tests check_f014f29b09b3_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
