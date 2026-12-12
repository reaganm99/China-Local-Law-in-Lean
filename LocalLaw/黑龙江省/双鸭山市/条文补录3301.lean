import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、行政法规和本省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a18a1f7e6601_39 : Rule := ⟨"对违反本条例规定的行为，", "法律、行政法规和本省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a18a1f7e6601_39 (e : Evidence) :
    review check_a18a1f7e6601_39 e = .refer ↔ directs check_a18a1f7e6601_39 e :=
  refer_iff check_a18a1f7e6601_39 e
example : tests check_a18a1f7e6601_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二十八条（节选）　法律法规对煤矸石污染环境防治和综合利用另有规定的，从其规定。
另有规定转致核对
-/
def check_b9de4df9ca9e_28 : Rule := ⟨"", "法律法规对煤矸石污染环境防治和综合利用", "另有规定", .alternative⟩
theorem rule_b9de4df9ca9e_28 (e : Evidence) :
    review check_b9de4df9ca9e_28 e = .refer ↔ directs check_b9de4df9ca9e_28 e :=
  refer_iff check_b9de4df9ca9e_28 e
example : tests check_b9de4df9ca9e_28 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《双鸭山市赫哲族鱼皮技艺保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a006a146d51a2
原文节选
第二十二条（节选）　国家法律法规对赫哲族鱼皮技艺传承和保护有规定的，从其规定。
已有规定转致核对
-/
def check_deaf38dfb11d_22 : Rule := ⟨"", "国家法律法规对赫哲族鱼皮技艺传承和保护", "有规定", .existing⟩
theorem rule_deaf38dfb11d_22 (e : Evidence) :
    review check_deaf38dfb11d_22 e = .refer ↔ directs check_deaf38dfb11d_22 e :=
  refer_iff check_deaf38dfb11d_22 e
example : tests check_deaf38dfb11d_22 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第十九条（节选）　法律、法规对餐厨垃圾管理另有规定的，从其规定。
另有规定转致核对
-/
def check_0a4ac5aa7591_19 : Rule := ⟨"", "法律、法规对餐厨垃圾管理", "另有规定", .alternative⟩
theorem rule_0a4ac5aa7591_19 (e : Evidence) :
    review check_0a4ac5aa7591_19 e = .refer ↔ directs check_0a4ac5aa7591_19 e :=
  refer_iff check_0a4ac5aa7591_19 e
example : tests check_0a4ac5aa7591_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
