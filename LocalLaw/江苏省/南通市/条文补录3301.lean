import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_87603b381bc0_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_87603b381bc0_5 (e : Evidence) :
    review check_87603b381bc0_5 e = .refer ↔ directs check_87603b381bc0_5 e :=
  refer_iff check_87603b381bc0_5 e
example : tests check_87603b381bc0_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三十八条（节选）　法律、法规对质量促进活动另有规定的，从其规定。
另有规定转致核对
-/
def check_e331550be6ae_38 : Rule := ⟨"", "法律、法规对质量促进活动", "另有规定", .alternative⟩
theorem rule_e331550be6ae_38 (e : Evidence) :
    review check_e331550be6ae_38 e = .refer ↔ directs check_e331550be6ae_38 e :=
  refer_iff check_e331550be6ae_38 e
example : tests check_e331550be6ae_38 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
