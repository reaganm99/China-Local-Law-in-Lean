import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第二十三条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_fab52d7cb7af_23 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_fab52d7cb7af_23 (e : Evidence) :
    review check_fab52d7cb7af_23 e = .refer ↔ directs check_fab52d7cb7af_23 e :=
  refer_iff check_fab52d7cb7af_23 e
example : tests check_fab52d7cb7af_23 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市移风易俗条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d
原文节选
第二十四条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_bb92fda25d60_24 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_bb92fda25d60_24 (e : Evidence) :
    review check_bb92fda25d60_24 e = .refer ↔ directs check_bb92fda25d60_24 e :=
  refer_iff check_bb92fda25d60_24 e
example : tests check_bb92fda25d60_24 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规有具体处罚规定的，从其规定。
处罚转致核对
-/
def check_66e3dd7090ab_22 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "有具体处罚规定", .penalty⟩
theorem rule_66e3dd7090ab_22 (e : Evidence) :
    review check_66e3dd7090ab_22 e = .refer ↔ directs check_66e3dd7090ab_22 e :=
  refer_iff check_66e3dd7090ab_22 e
example : tests check_66e3dd7090ab_22 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
