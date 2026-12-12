import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第十九条（节选）　法律、法规对经营者资格另有规定的，从其规定。
另有规定转致核对
-/
def check_301cf70e3713_19 : Rule := ⟨"", "法律、法规对经营者资格", "另有规定", .alternative⟩
theorem rule_301cf70e3713_19 (e : Evidence) :
    review check_301cf70e3713_19 e = .refer ↔ directs check_301cf70e3713_19 e :=
  refer_iff check_301cf70e3713_19 e
example : tests check_301cf70e3713_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第二十二条（节选）　国家另有规定的，从其规定。
另有规定转致核对
-/
def check_fe9a5c343e04_22 : Rule := ⟨"", "国家", "另有规定", .alternative⟩
theorem rule_fe9a5c343e04_22 (e : Evidence) :
    review check_fe9a5c343e04_22 e = .refer ↔ directs check_fe9a5c343e04_22 e :=
  refer_iff check_fe9a5c343e04_22 e
example : tests check_fe9a5c343e04_22 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
