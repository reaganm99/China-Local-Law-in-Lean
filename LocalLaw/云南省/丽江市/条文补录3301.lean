import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_8aaffd0a314c_41 : Rule := ⟨"违反本条例规定的其他行为，", "法律法规", "已有规定", .existing⟩
theorem rule_8aaffd0a314c_41 (e : Evidence) :
    review check_8aaffd0a314c_41 e = .refer ↔ directs check_8aaffd0a314c_41 e :=
  refer_iff check_8aaffd0a314c_41 e
example : tests check_8aaffd0a314c_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第三十四条（节选）　违反本条例规定的行为，有关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c3ea6ddcb00c_34 : Rule := ⟨"违反本条例规定的行为，", "有关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_c3ea6ddcb00c_34 (e : Evidence) :
    review check_c3ea6ddcb00c_34 e = .refer ↔ directs check_c3ea6ddcb00c_34 e :=
  refer_iff check_c3ea6ddcb00c_34 e
example : tests check_c3ea6ddcb00c_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
