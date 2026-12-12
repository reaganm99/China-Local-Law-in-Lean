import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十九条（节选）　违反本条例的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_c0b764f00d2f_19 : Rule := ⟨"违反本条例的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_c0b764f00d2f_19 (e : Evidence) :
    review check_c0b764f00d2f_19 e = .refer ↔ directs check_c0b764f00d2f_19 e :=
  refer_iff check_c0b764f00d2f_19 e
example : tests check_c0b764f00d2f_19 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_75fba41cc3e6_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_75fba41cc3e6_4 (e : Evidence) :
    review check_75fba41cc3e6_4 e = .refer ↔ directs check_75fba41cc3e6_4 e :=
  refer_iff check_75fba41cc3e6_4 e
example : tests check_75fba41cc3e6_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《邵阳市武冈历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a
原文节选
第二条（节选）　法律法规对文物、传统村落、古树名木、非物质文化遗产等保护另有规定的，从其规定。
另有规定转致核对
-/
def check_18fa914de3e6_2 : Rule := ⟨"", "法律法规对文物、传统村落、古树名木、非物质文化遗产等保护", "另有规定", .alternative⟩
theorem rule_18fa914de3e6_2 (e : Evidence) :
    review check_18fa914de3e6_2 e = .refer ↔ directs check_18fa914de3e6_2 e :=
  refer_iff check_18fa914de3e6_2 e
example : tests check_18fa914de3e6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
