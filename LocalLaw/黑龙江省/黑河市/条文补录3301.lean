import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《黑河市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_4bab1cb1801d_24 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_4bab1cb1801d_24 (e : Evidence) :
    review check_4bab1cb1801d_24 e = .refer ↔ directs check_4bab1cb1801d_24 e :=
  refer_iff check_4bab1cb1801d_24 e
example : tests check_4bab1cb1801d_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑河市寒区试车产业服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf
原文节选
第二十九条（节选）　违反本条例的行为，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_886aef6abb1e_29 : Rule := ⟨"违反本条例的行为，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_886aef6abb1e_29 (e : Evidence) :
    review check_886aef6abb1e_29 e = .refer ↔ directs check_886aef6abb1e_29 e :=
  refer_iff check_886aef6abb1e_29 e
example : tests check_886aef6abb1e_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第六十三条（节选）　违反本条例规定的其他行为，法律、法规作出处罚规定的，从其规定。
处罚转致核对
-/
def check_0667f4dd3dec_63 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规", "作出处罚规定", .penalty⟩
theorem rule_0667f4dd3dec_63 (e : Evidence) :
    review check_0667f4dd3dec_63 e = .refer ↔ directs check_0667f4dd3dec_63 e :=
  refer_iff check_0667f4dd3dec_63 e
example : tests check_0667f4dd3dec_63 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
