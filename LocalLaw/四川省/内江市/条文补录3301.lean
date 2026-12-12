import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第二十二条（节选）　法律、法规对城市园林绿化规划、建设和管理另有规定的，从其规定。
另有规定转致核对
-/
def check_01d02694f337_22 : Rule := ⟨"", "法律、法规对城市园林绿化规划、建设和管理", "另有规定", .alternative⟩
theorem rule_01d02694f337_22 (e : Evidence) :
    review check_01d02694f337_22 e = .refer ↔ directs check_01d02694f337_22 e :=
  refer_iff check_01d02694f337_22 e
example : tests check_01d02694f337_22 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000
原文节选
第二十六条（节选）　对于违反本条例规定的不文明行为，法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_7f85c67e7fd1_26 : Rule := ⟨"对于违反本条例规定的不文明行为，", "法律、法规", "已有处罚规定", .penalty⟩
theorem rule_7f85c67e7fd1_26 (e : Evidence) :
    review check_7f85c67e7fd1_26 e = .refer ↔ directs check_7f85c67e7fd1_26 e :=
  refer_iff check_7f85c67e7fd1_26 e
example : tests check_7f85c67e7fd1_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第二十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d9e259300634_23 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_d9e259300634_23 (e : Evidence) :
    review check_d9e259300634_23 e = .refer ↔ directs check_d9e259300634_23 e :=
  refer_iff check_d9e259300634_23 e
example : tests check_d9e259300634_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
