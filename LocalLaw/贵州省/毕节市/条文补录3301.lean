import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_637dda4ef60e_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_637dda4ef60e_5 (e : Evidence) :
    review check_637dda4ef60e_5 e = .refer ↔ directs check_637dda4ef60e_5 e :=
  refer_iff check_637dda4ef60e_5 e
example : tests check_637dda4ef60e_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第五十六条（节选）　违反本条例规定的其他行为，有关法律、法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_c65d18a93cf7_56 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律、法规", "有处罚规定", .penalty⟩
theorem rule_c65d18a93cf7_56 (e : Evidence) :
    review check_c65d18a93cf7_56 e = .refer ↔ directs check_c65d18a93cf7_56 e :=
  refer_iff check_c65d18a93cf7_56 e
example : tests check_c65d18a93cf7_56 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
