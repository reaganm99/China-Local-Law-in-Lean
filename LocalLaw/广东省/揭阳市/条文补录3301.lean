import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十四条（节选）　法律、法规对相关保护标志的设置另有规定的，从其规定。
另有规定转致核对
-/
def check_be9b879c95b4_34 : Rule := ⟨"", "法律、法规对相关保护标志的设置", "另有规定", .alternative⟩
theorem rule_be9b879c95b4_34 (e : Evidence) :
    review check_be9b879c95b4_34 e = .refer ↔ directs check_be9b879c95b4_34 e :=
  refer_iff check_be9b879c95b4_34 e
example : tests check_be9b879c95b4_34 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第六十八条（节选）　违反本条例有关规定的其他行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_a0526a89e243_68 : Rule := ⟨"违反本条例有关规定的其他行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_a0526a89e243_68 (e : Evidence) :
    review check_a0526a89e243_68 e = .refer ↔ directs check_a0526a89e243_68 e :=
  refer_iff check_a0526a89e243_68 e
example : tests check_a0526a89e243_68 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_218ae6f58736_49 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_218ae6f58736_49 (e : Evidence) :
    review check_218ae6f58736_49 e = .refer ↔ directs check_218ae6f58736_49 e :=
  refer_iff check_218ae6f58736_49 e
example : tests check_218ae6f58736_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_83cae6f57241_34 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_83cae6f57241_34 (e : Evidence) :
    review check_83cae6f57241_34 e = .refer ↔ directs check_83cae6f57241_34 e :=
  refer_iff check_83cae6f57241_34 e
example : tests check_83cae6f57241_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9
原文节选
第四十一条（节选）　违反本条例有关规定的其他行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_08d869833df1_41 : Rule := ⟨"违反本条例有关规定的其他行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_08d869833df1_41 (e : Evidence) :
    review check_08d869833df1_41 e = .refer ↔ directs check_08d869833df1_41 e :=
  refer_iff check_08d869833df1_41 e
example : tests check_08d869833df1_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第二十条（节选）　对违反本条例规定的行为，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_8d1266d5c659_20 : Rule := ⟨"对违反本条例规定的行为，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_8d1266d5c659_20 (e : Evidence) :
    review check_8d1266d5c659_20 e = .refer ↔ directs check_8d1266d5c659_20 e :=
  refer_iff check_8d1266d5c659_20 e
example : tests check_8d1266d5c659_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第二条（节选）　红色资源中的文物、革命遗址、烈士纪念设施、历史建筑等的保护和管理，相关法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_07b05795941d_2 : Rule := ⟨"红色资源中的文物、革命遗址、烈士纪念设施、历史建筑等的保护和管理，", "相关法律、法规", "已有规定", .existing⟩
theorem rule_07b05795941d_2 (e : Evidence) :
    review check_07b05795941d_2 e = .refer ↔ directs check_07b05795941d_2 e :=
  refer_iff check_07b05795941d_2 e
example : tests check_07b05795941d_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《揭阳市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8
原文节选
第三十条（节选）　违反本条例有关规定的其他行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_07b05795941d_30 : Rule := ⟨"违反本条例有关规定的其他行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_07b05795941d_30 (e : Evidence) :
    review check_07b05795941d_30 e = .refer ↔ directs check_07b05795941d_30 e :=
  refer_iff check_07b05795941d_30 e
example : tests check_07b05795941d_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
