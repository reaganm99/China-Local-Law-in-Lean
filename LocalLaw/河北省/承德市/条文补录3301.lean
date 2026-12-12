import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规和本省地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_08bf0beaa2b4_41 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规和本省地方性法规", "已有规定", .existing⟩
theorem rule_08bf0beaa2b4_41 (e : Evidence) :
    review check_08bf0beaa2b4_41 e = .refer ↔ directs check_08bf0beaa2b4_41 e :=
  refer_iff check_08bf0beaa2b4_41 e
example : tests check_08bf0beaa2b4_41 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第三十九条（节选）　违反本条例规定的其他行为，法律、法规和本省地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_f63ef00251ed_39 : Rule := ⟨"违反本条例规定的其他行为，", "法律、法规和本省地方性法规", "已有规定", .existing⟩
theorem rule_f63ef00251ed_39 (e : Evidence) :
    review check_f63ef00251ed_39 e = .refer ↔ directs check_f63ef00251ed_39 e :=
  refer_iff check_f63ef00251ed_39 e
example : tests check_f63ef00251ed_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第四十条（节选）　对违反本条例规定的行为，有关法律法规已有规定的，从其规定。
已有规定转致核对
-/
def check_7715a93d7ca0_40 : Rule := ⟨"对违反本条例规定的行为，", "有关法律法规", "已有规定", .existing⟩
theorem rule_7715a93d7ca0_40 (e : Evidence) :
    review check_7715a93d7ca0_40 e = .refer ↔ directs check_7715a93d7ca0_40 e :=
  refer_iff check_7715a93d7ca0_40 e
example : tests check_7715a93d7ca0_40 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第三十六条（节选）　法律、法规对社会信用有其他规定的，从其规定。
已有规定转致核对
-/
def check_c9bfc578c8ab_36 : Rule := ⟨"", "法律、法规对社会信用", "有其他规定", .existing⟩
theorem rule_c9bfc578c8ab_36 (e : Evidence) :
    review check_c9bfc578c8ab_36 e = .refer ↔ directs check_c9bfc578c8ab_36 e :=
  refer_iff check_c9bfc578c8ab_36 e
example : tests check_c9bfc578c8ab_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_3a026e843f07_30 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_3a026e843f07_30 (e : Evidence) :
    review check_3a026e843f07_30 e = .refer ↔ directs check_3a026e843f07_30 e :=
  refer_iff check_3a026e843f07_30 e
example : tests check_3a026e843f07_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
