import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第七条（节选）　法律、法规对议案或者报告的内容另有规定的，从其规定。
另有规定转致核对
-/
def check_a3f05af6d4be_7 : Rule := ⟨"", "法律、法规对议案或者报告的内容", "另有规定", .alternative⟩
theorem rule_a3f05af6d4be_7 (e : Evidence) :
    review check_a3f05af6d4be_7 e = .refer ↔ directs check_a3f05af6d4be_7 e :=
  refer_iff check_a3f05af6d4be_7 e
example : tests check_a3f05af6d4be_7 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c
原文节选
第二十三条（节选）　违反本条例规定的行为，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_35bcfddca7e8_23 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_35bcfddca7e8_23 (e : Evidence) :
    review check_35bcfddca7e8_23 e = .refer ↔ directs check_35bcfddca7e8_23 e :=
  refer_iff check_35bcfddca7e8_23 e
example : tests check_35bcfddca7e8_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第四十七条（节选）　违反本条例规定的行为，相关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1a86ba00de2b_47 : Rule := ⟨"违反本条例规定的行为，", "相关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_1a86ba00de2b_47 (e : Evidence) :
    review check_1a86ba00de2b_47 e = .refer ↔ directs check_1a86ba00de2b_47 e :=
  refer_iff check_1a86ba00de2b_47 e
example : tests check_1a86ba00de2b_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
