import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第三十五条（节选）　违反本条例规定实施不文明行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_b46706248e9c_35 : Rule := ⟨"违反本条例规定实施不文明行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_b46706248e9c_35 (e : Evidence) :
    review check_b46706248e9c_35 e = .refer ↔ directs check_b46706248e9c_35 e :=
  refer_iff check_b46706248e9c_35 e
example : tests check_b46706248e9c_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第五十四条（节选）　违反本条例规定的其他违法行为，有关法律、法规、规章已有处罚规定的，从其规定。
处罚转致核对
-/
def check_daae9d32e122_54 : Rule := ⟨"违反本条例规定的其他违法行为，", "有关法律、法规、规章", "已有处罚规定", .penalty⟩
theorem rule_daae9d32e122_54 (e : Evidence) :
    review check_daae9d32e122_54 e = .refer ↔ directs check_daae9d32e122_54 e :=
  refer_iff check_daae9d32e122_54 e
example : tests check_daae9d32e122_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
