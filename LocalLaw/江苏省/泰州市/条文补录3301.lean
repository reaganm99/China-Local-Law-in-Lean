import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第十条（节选）　法律对制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_d069e9d7b926_10 : Rule := ⟨"", "法律对制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_d069e9d7b926_10 (e : Evidence) :
    review check_d069e9d7b926_10 e = .refer ↔ directs check_d069e9d7b926_10 e :=
  refer_iff check_d069e9d7b926_10 e
example : tests check_d069e9d7b926_10 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二条（节选）　文物保护单位、登记的不可移动文物、古树名木、历史地名和非物质文化遗产等的保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_906544868dc1_2 : Rule := ⟨"文物保护单位、登记的不可移动文物、古树名木、历史地名和非物质文化遗产等的保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_906544868dc1_2 (e : Evidence) :
    review check_906544868dc1_2 e = .refer ↔ directs check_906544868dc1_2 e :=
  refer_iff check_906544868dc1_2 e
example : tests check_906544868dc1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第四十四条（节选）　河道、航道、江堤、公路、铁路等专属用地的绿化，国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_737f61e9ffd7_44 : Rule := ⟨"河道、航道、江堤、公路、铁路等专属用地的绿化，", "国家和省", "另有规定", .alternative⟩
theorem rule_737f61e9ffd7_44 (e : Evidence) :
    review check_737f61e9ffd7_44 e = .refer ↔ directs check_737f61e9ffd7_44 e :=
  refer_iff check_737f61e9ffd7_44 e
example : tests check_737f61e9ffd7_44 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
