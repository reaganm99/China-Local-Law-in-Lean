import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第五十七条（节选）　违反本条例规定，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_c6fdfacb15a4_57 : Rule := ⟨"违反本条例规定，", "法律法规", "已有规定", .existing⟩
theorem rule_c6fdfacb15a4_57 (e : Evidence) :
    review check_c6fdfacb15a4_57 e = .refer ↔ directs check_c6fdfacb15a4_57 e :=
  refer_iff check_c6fdfacb15a4_57 e
example : tests check_c6fdfacb15a4_57 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
