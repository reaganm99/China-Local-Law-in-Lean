import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《周口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f7b5bc22520
原文节选
第三十四条（节选）　违反本条例，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_eb4b1286092b_34 : Rule := ⟨"违反本条例，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_eb4b1286092b_34 (e : Evidence) :
    review check_eb4b1286092b_34 e = .refer ↔ directs check_eb4b1286092b_34 e :=
  refer_iff check_eb4b1286092b_34 e
example : tests check_eb4b1286092b_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第五十一条（节选）　违反本条例，法律、法规另有法律责任规定的，从其规定。
责任转致核对
-/
def check_d8893af754f2_51 : Rule := ⟨"违反本条例，", "法律、法规", "另有法律责任规定", .liability⟩
theorem rule_d8893af754f2_51 (e : Evidence) :
    review check_d8893af754f2_51 e = .refer ↔ directs check_d8893af754f2_51 e :=
  refer_iff check_d8893af754f2_51 e
example : tests check_d8893af754f2_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
