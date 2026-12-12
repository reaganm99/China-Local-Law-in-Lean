import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第四条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_465b776b4f52_4 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_465b776b4f52_4 (e : Evidence) :
    review check_465b776b4f52_4 e = .refer ↔ directs check_465b776b4f52_4 e :=
  refer_iff check_465b776b4f52_4 e
example : tests check_465b776b4f52_4 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5
原文节选
第十五条（节选）　违反本规定的其他行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_96b90c11fa17_15 : Rule := ⟨"违反本规定的其他行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_96b90c11fa17_15 (e : Evidence) :
    review check_96b90c11fa17_15 e = .refer ↔ directs check_96b90c11fa17_15 e :=
  refer_iff check_96b90c11fa17_15 e
example : tests check_96b90c11fa17_15 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市机动车停车管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad
原文节选
第十四条（节选）　违反本规定的其他行为，法律法规已规定行政处罚的，从其规定。
处罚转致核对
-/
def check_64764830dd78_14 : Rule := ⟨"违反本规定的其他行为，", "法律法规", "已规定行政处罚", .penalty⟩
theorem rule_64764830dd78_14 (e : Evidence) :
    review check_64764830dd78_14 e = .refer ↔ directs check_64764830dd78_14 e :=
  refer_iff check_64764830dd78_14 e
example : tests check_64764830dd78_14 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_ff5879871bbb_34 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_ff5879871bbb_34 (e : Evidence) :
    review check_ff5879871bbb_34 e = .refer ↔ directs check_ff5879871bbb_34 e :=
  refer_iff check_ff5879871bbb_34 e
example : tests check_ff5879871bbb_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第十八条（节选）　违反本条例的其他行为，法律法规已规定行政处罚的，从其规定。
处罚转致核对
-/
def check_8e4e9413bee0_18 : Rule := ⟨"违反本条例的其他行为，", "法律法规", "已规定行政处罚", .penalty⟩
theorem rule_8e4e9413bee0_18 (e : Evidence) :
    review check_8e4e9413bee0_18 e = .refer ↔ directs check_8e4e9413bee0_18 e :=
  refer_iff check_8e4e9413bee0_18 e
example : tests check_8e4e9413bee0_18 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
