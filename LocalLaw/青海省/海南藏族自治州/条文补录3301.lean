import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《海南藏族自治州不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c
原文节选
第三十一条（节选）　违反本条例规定的其他行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_91f41f89ee51_31 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_91f41f89ee51_31 (e : Evidence) :
    review check_91f41f89ee51_31 e = .refer ↔ directs check_91f41f89ee51_31 e :=
  refer_iff check_91f41f89ee51_31 e
example : tests check_91f41f89ee51_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州城镇集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_9c863a61df97_36 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_9c863a61df97_36 (e : Evidence) :
    review check_9c863a61df97_36 e = .refer ↔ directs check_9c863a61df97_36 e :=
  refer_iff check_9c863a61df97_36 e
example : tests check_9c863a61df97_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_8bb3989fbee3_23 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_8bb3989fbee3_23 (e : Evidence) :
    review check_8bb3989fbee3_23 e = .refer ↔ directs check_8bb3989fbee3_23 e :=
  refer_iff check_8bb3989fbee3_23 e
example : tests check_8bb3989fbee3_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《海南藏族自治州水库库区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f
原文节选
第二十六条（节选）　对违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_cc3f7da3c0f6_26 : Rule := ⟨"对违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_cc3f7da3c0f6_26 (e : Evidence) :
    review check_cc3f7da3c0f6_26 e = .refer ↔ directs check_cc3f7da3c0f6_26 e :=
  refer_iff check_cc3f7da3c0f6_26 e
example : tests check_cc3f7da3c0f6_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
