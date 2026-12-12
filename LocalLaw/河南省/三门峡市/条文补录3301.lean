import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第三十条（节选）　违反本条例的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1f33dbecf7bf_30 : Rule := ⟨"违反本条例的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_1f33dbecf7bf_30 (e : Evidence) :
    review check_1f33dbecf7bf_30 e = .refer ↔ directs check_1f33dbecf7bf_30 e :=
  refer_iff check_1f33dbecf7bf_30 e
example : tests check_1f33dbecf7bf_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规等已有法律责任规定的，从其规定。
责任转致核对
-/
def check_15acfa3d6f96_28 : Rule := ⟨"违反本条例规定的行为，", "法律、法规等", "已有法律责任规定", .liability⟩
theorem rule_15acfa3d6f96_28 (e : Evidence) :
    review check_15acfa3d6f96_28 e = .refer ↔ directs check_15acfa3d6f96_28 e :=
  refer_iff check_15acfa3d6f96_28 e
example : tests check_15acfa3d6f96_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
