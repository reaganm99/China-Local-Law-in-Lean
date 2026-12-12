import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《濮阳市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0
原文节选
第二条（节选）　法律、法规对公共资源交易另有规定的，从其规定。
另有规定转致核对
-/
def check_93f837e9c1b0_2 : Rule := ⟨"", "法律、法规对公共资源交易", "另有规定", .alternative⟩
theorem rule_93f837e9c1b0_2 (e : Evidence) :
    review check_93f837e9c1b0_2 e = .refer ↔ directs check_93f837e9c1b0_2 e :=
  refer_iff check_93f837e9c1b0_2 e
example : tests check_93f837e9c1b0_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第二十三条（节选）　违反本条例的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_409e03e541f8_23 : Rule := ⟨"违反本条例的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_409e03e541f8_23 (e : Evidence) :
    review check_409e03e541f8_23 e = .refer ↔ directs check_409e03e541f8_23 e :=
  refer_iff check_409e03e541f8_23 e
example : tests check_409e03e541f8_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第四十一条（节选）　违反本条例的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2a5cc839d0b2_41 : Rule := ⟨"违反本条例的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_2a5cc839d0b2_41 (e : Evidence) :
    review check_2a5cc839d0b2_41 e = .refer ↔ directs check_2a5cc839d0b2_41 e :=
  refer_iff check_2a5cc839d0b2_41 e
example : tests check_2a5cc839d0b2_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市居家社区养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4
原文节选
第二条（节选）　法律、法规对居家社区养老服务设施另有规定的，从其规定。
另有规定转致核对
-/
def check_5d1db6630303_2 : Rule := ⟨"", "法律、法规对居家社区养老服务设施", "另有规定", .alternative⟩
theorem rule_5d1db6630303_2 (e : Evidence) :
    review check_5d1db6630303_2 e = .refer ↔ directs check_5d1db6630303_2 e :=
  refer_iff check_5d1db6630303_2 e
example : tests check_5d1db6630303_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
