import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第六十一条（节选）　对违反本条例规定的行为，法律、行政法规和本省的地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_a557d4ea7abe_61 : Rule := ⟨"对违反本条例规定的行为，", "法律、行政法规和本省的地方性法规", "已有处罚规定", .penalty⟩
theorem rule_a557d4ea7abe_61 (e : Evidence) :
    review check_a557d4ea7abe_61 e = .refer ↔ directs check_a557d4ea7abe_61 e :=
  refer_iff check_a557d4ea7abe_61 e
example : tests check_a557d4ea7abe_61 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第四十二条（节选）　违反本条例规定的其他违法行为，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_2015f1aeed8e_42 : Rule := ⟨"违反本条例规定的其他违法行为，", "法律、法规", "已有规定", .existing⟩
theorem rule_2015f1aeed8e_42 (e : Evidence) :
    review check_2015f1aeed8e_42 e = .refer ↔ directs check_2015f1aeed8e_42 e :=
  refer_iff check_2015f1aeed8e_42 e
example : tests check_2015f1aeed8e_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第二条（节选）　法律、法规对水库水质保护另有规定的，从其规定。
另有规定转致核对
-/
def check_63b72d68c5c6_2 : Rule := ⟨"", "法律、法规对水库水质保护", "另有规定", .alternative⟩
theorem rule_63b72d68c5c6_2 (e : Evidence) :
    review check_63b72d68c5c6_2 e = .refer ↔ directs check_63b72d68c5c6_2 e :=
  refer_iff check_63b72d68c5c6_2 e
example : tests check_63b72d68c5c6_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_66c67b599b06_5 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_66c67b599b06_5 (e : Evidence) :
    review check_66c67b599b06_5 e = .refer ↔ directs check_66c67b599b06_5 e :=
  refer_iff check_66c67b599b06_5 e
example : tests check_66c67b599b06_5 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
