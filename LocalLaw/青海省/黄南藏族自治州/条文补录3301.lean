import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第二十五条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_1eb94c265baf_25 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_1eb94c265baf_25 (e : Evidence) :
    review check_1eb94c265baf_25 e = .refer ↔ directs check_1eb94c265baf_25 e :=
  refer_iff check_1eb94c265baf_25 e
example : tests check_1eb94c265baf_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十九条（节选）　违反本条例规定，法律法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_d296dc6e4d52_49 : Rule := ⟨"违反本条例规定，", "法律法规", "已规定法律责任", .liability⟩
theorem rule_d296dc6e4d52_49 (e : Evidence) :
    review check_d296dc6e4d52_49 e = .refer ↔ directs check_d296dc6e4d52_49 e :=
  refer_iff check_d296dc6e4d52_49 e
example : tests check_d296dc6e4d52_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
