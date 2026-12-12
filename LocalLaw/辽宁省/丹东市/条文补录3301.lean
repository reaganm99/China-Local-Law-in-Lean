import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第二条（节选）　法律、法规对其他固体废物的管理另有规定的，从其规定。
另有规定转致核对
-/
def check_78f27b9850b9_2 : Rule := ⟨"", "法律、法规对其他固体废物的管理", "另有规定", .alternative⟩
theorem rule_78f27b9850b9_2 (e : Evidence) :
    review check_78f27b9850b9_2 e = .refer ↔ directs check_78f27b9850b9_2 e :=
  refer_iff check_78f27b9850b9_2 e
example : tests check_78f27b9850b9_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第二条（节选）　航道、水库、饮用水水源地的管理和水污染防治，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_094012389146_2 : Rule := ⟨"航道、水库、饮用水水源地的管理和水污染防治，", "法律、法规", "另有规定", .alternative⟩
theorem rule_094012389146_2 (e : Evidence) :
    review check_094012389146_2 e = .refer ↔ directs check_094012389146_2 e :=
  refer_iff check_094012389146_2 e
example : tests check_094012389146_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
