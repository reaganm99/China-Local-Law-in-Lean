import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第三十八条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_86381279d0c8_38 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_86381279d0c8_38 (e : Evidence) :
    review check_86381279d0c8_38 e = .refer ↔ directs check_86381279d0c8_38 e :=
  refer_iff check_86381279d0c8_38 e
example : tests check_86381279d0c8_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
