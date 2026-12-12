import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第二条（节选）　传统村落内涉及文物、历史建筑、非物质文化遗产、红色遗址遗迹、历史文化名村等保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_04718a3f0212_2 : Rule := ⟨"传统村落内涉及文物、历史建筑、非物质文化遗产、红色遗址遗迹、历史文化名村等保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_04718a3f0212_2 (e : Evidence) :
    review check_04718a3f0212_2 e = .refer ↔ directs check_04718a3f0212_2 e :=
  refer_iff check_04718a3f0212_2 e
example : tests check_04718a3f0212_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_dfa8fd5d6c45_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_dfa8fd5d6c45_4 (e : Evidence) :
    review check_dfa8fd5d6c45_4 e = .refer ↔ directs check_dfa8fd5d6c45_4 e :=
  refer_iff check_dfa8fd5d6c45_4 e
example : tests check_dfa8fd5d6c45_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
