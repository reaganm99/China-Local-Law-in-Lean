import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第三十二条（节选）　违反本条例规定的行为，其他法律、法规对其法律责任已有规定的，从其规定。
责任转致核对
-/
def check_94ed7415319b_32 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规对其法律责任", "已有规定", .liability⟩
theorem rule_94ed7415319b_32 (e : Evidence) :
    review check_94ed7415319b_32 e = .refer ↔ directs check_94ed7415319b_32 e :=
  refer_iff check_94ed7415319b_32 e
example : tests check_94ed7415319b_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
