import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第五十条（节选）　对违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_964f80f2700f_50 : Rule := ⟨"对违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_964f80f2700f_50 (e : Evidence) :
    review check_964f80f2700f_50 e = .refer ↔ directs check_964f80f2700f_50 e :=
  refer_iff check_964f80f2700f_50 e
example : tests check_964f80f2700f_50 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
