import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第八十三条（节选）　违反本条例，法律、法规对法律责任有规定的，从其规定。
责任转致核对
-/
def check_b173d151d448_83 : Rule := ⟨"违反本条例，", "法律、法规对法律责任", "有规定", .liability⟩
theorem rule_b173d151d448_83 (e : Evidence) :
    review check_b173d151d448_83 e = .refer ↔ directs check_b173d151d448_83 e :=
  refer_iff check_b173d151d448_83 e
example : tests check_b173d151d448_83 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
