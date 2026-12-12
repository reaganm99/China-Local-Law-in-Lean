import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_0938bb995836_22 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_0938bb995836_22 (e : Evidence) :
    review check_0938bb995836_22 e = .refer ↔ directs check_0938bb995836_22 e :=
  refer_iff check_0938bb995836_22 e
example : tests check_0938bb995836_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第二条（节选）　红色文化遗存中涉及的英雄烈士保护、文物保护、历史文化街区和历史建筑保护以及档案管理等，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_79bd50ab3973_2 : Rule := ⟨"红色文化遗存中涉及的英雄烈士保护、文物保护、历史文化街区和历史建筑保护以及档案管理等，", "法律、法规", "已有规定", .existing⟩
theorem rule_79bd50ab3973_2 (e : Evidence) :
    review check_79bd50ab3973_2 e = .refer ↔ directs check_79bd50ab3973_2 e :=
  refer_iff check_79bd50ab3973_2 e
example : tests check_79bd50ab3973_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《达州市野生药用植物保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603
原文节选
第二十九条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_545de03d9714_29 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_545de03d9714_29 (e : Evidence) :
    review check_545de03d9714_29 e = .refer ↔ directs check_545de03d9714_29 e :=
  refer_iff check_545de03d9714_29 e
example : tests check_545de03d9714_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
