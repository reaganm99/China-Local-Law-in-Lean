import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第四十八条（节选）　违反本条例规定的其他行为，法律、行政法规和本省地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_9967c2792ecc_48 : Rule := ⟨"违反本条例规定的其他行为，", "法律、行政法规和本省地方性法规", "已有规定", .existing⟩
theorem rule_9967c2792ecc_48 (e : Evidence) :
    review check_9967c2792ecc_48 e = .refer ↔ directs check_9967c2792ecc_48 e :=
  refer_iff check_9967c2792ecc_48 e
example : tests check_9967c2792ecc_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第五十七条（节选）　对违反本条例规定的行为，法律、行政法规和地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_56d1cfab6dd6_57 : Rule := ⟨"对违反本条例规定的行为，", "法律、行政法规和地方性法规", "已有处罚规定", .penalty⟩
theorem rule_56d1cfab6dd6_57 (e : Evidence) :
    review check_56d1cfab6dd6_57 e = .refer ↔ directs check_56d1cfab6dd6_57 e :=
  refer_iff check_56d1cfab6dd6_57 e
example : tests check_56d1cfab6dd6_57 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第二十一条（节选）　违反本规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_30e576357e9a_21 : Rule := ⟨"违反本规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_30e576357e9a_21 (e : Evidence) :
    review check_30e576357e9a_21 e = .refer ↔ directs check_30e576357e9a_21 e :=
  refer_iff check_30e576357e9a_21 e
example : tests check_30e576357e9a_21 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第五十一条（节选）　对违反本条例的行为，法律、行政法规和地方性法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_3c866d3e024b_51 : Rule := ⟨"对违反本条例的行为，", "法律、行政法规和地方性法规", "已有处罚规定", .penalty⟩
theorem rule_3c866d3e024b_51 (e : Evidence) :
    review check_3c866d3e024b_51 e = .refer ↔ directs check_3c866d3e024b_51 e :=
  refer_iff check_3c866d3e024b_51 e
example : tests check_3c866d3e024b_51 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
