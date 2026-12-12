import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
原文节选
第十条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_cbc36c1f145c_10 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_cbc36c1f145c_10 (e : Evidence) :
    review check_cbc36c1f145c_10 e = .refer ↔ directs check_cbc36c1f145c_10 e :=
  refer_iff check_cbc36c1f145c_10 e
example : tests check_cbc36c1f145c_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
原文节选
第三十六条（节选）　违反本条例规定实施不文明行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4d4d502c67ce_36 : Rule := ⟨"违反本条例规定实施不文明行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_4d4d502c67ce_36 (e : Evidence) :
    review check_4d4d502c67ce_36 e = .refer ↔ directs check_4d4d502c67ce_36 e :=
  refer_iff check_4d4d502c67ce_36 e
example : tests check_4d4d502c67ce_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第六十二条（节选）　违反本条例规定的其他行为，相关法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_f52b376657da_62 : Rule := ⟨"违反本条例规定的其他行为，", "相关法律法规", "已有处罚规定", .penalty⟩
theorem rule_f52b376657da_62 (e : Evidence) :
    review check_f52b376657da_62 e = .refer ↔ directs check_f52b376657da_62 e :=
  refer_iff check_f52b376657da_62 e
example : tests check_f52b376657da_62 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
