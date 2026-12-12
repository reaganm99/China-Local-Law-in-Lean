import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_050614f793e3_37 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_050614f793e3_37 (e : Evidence) :
    review check_050614f793e3_37 e = .refer ↔ directs check_050614f793e3_37 e :=
  refer_iff check_050614f793e3_37 e
example : tests check_050614f793e3_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1
原文节选
第三十一条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e66fd5f03f7b_31 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_e66fd5f03f7b_31 (e : Evidence) :
    review check_e66fd5f03f7b_31 e = .refer ↔ directs check_e66fd5f03f7b_31 e :=
  refer_iff check_e66fd5f03f7b_31 e
example : tests check_e66fd5f03f7b_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
