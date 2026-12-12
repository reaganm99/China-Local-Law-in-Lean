import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第七十六条（节选）　违反本条例的行为，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_e39cb1f0f207_76 : Rule := ⟨"违反本条例的行为，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_e39cb1f0f207_76 (e : Evidence) :
    review check_e39cb1f0f207_76 e = .refer ↔ directs check_e39cb1f0f207_76 e :=
  refer_iff check_e39cb1f0f207_76 e
example : tests check_e39cb1f0f207_76 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二条（节选）　法律、法规对董志塬保护各类活动已有规定的，从其规定。
已有规定转致核对
-/
def check_56798317ad8d_2 : Rule := ⟨"", "法律、法规对董志塬保护各类活动", "已有规定", .existing⟩
theorem rule_56798317ad8d_2 (e : Evidence) :
    review check_56798317ad8d_2 e = .refer ↔ directs check_56798317ad8d_2 e :=
  refer_iff check_56798317ad8d_2 e
example : tests check_56798317ad8d_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
