import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第三十三条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_136b1c01fea5_33 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_136b1c01fea5_33 (e : Evidence) :
    review check_136b1c01fea5_33 e = .refer ↔ directs check_136b1c01fea5_33 e :=
  refer_iff check_136b1c01fea5_33 e
example : tests check_136b1c01fea5_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第五十二条（节选）　违反本条例规定的行为，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_7ce56fcc2d7c_52 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "另有规定", .alternative⟩
theorem rule_7ce56fcc2d7c_52 (e : Evidence) :
    review check_7ce56fcc2d7c_52 e = .refer ↔ directs check_7ce56fcc2d7c_52 e :=
  refer_iff check_7ce56fcc2d7c_52 e
example : tests check_7ce56fcc2d7c_52 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第五十二条（节选）　违反本条例规定的行为，法律行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_148f56f02fb0_52 : Rule := ⟨"违反本条例规定的行为，", "法律行政法规", "已有处罚规定", .penalty⟩
theorem rule_148f56f02fb0_52 (e : Evidence) :
    review check_148f56f02fb0_52 e = .refer ↔ directs check_148f56f02fb0_52 e :=
  refer_iff check_148f56f02fb0_52 e
example : tests check_148f56f02fb0_52 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第二十八条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_c8cff48f3701_28 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_c8cff48f3701_28 (e : Evidence) :
    review check_c8cff48f3701_28 e = .refer ↔ directs check_c8cff48f3701_28 e :=
  refer_iff check_c8cff48f3701_28 e
example : tests check_c8cff48f3701_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第四十一条（节选）　对违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_0375b653bad7_41 : Rule := ⟨"对违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_0375b653bad7_41 (e : Evidence) :
    review check_0375b653bad7_41 e = .refer ↔ directs check_0375b653bad7_41 e :=
  refer_iff check_0375b653bad7_41 e
example : tests check_0375b653bad7_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第三十八条（节选）　违反本条例规定，法律法规有处罚规定的，从其规定。
处罚转致核对
-/
def check_1b968d79ad37_38 : Rule := ⟨"违反本条例规定，", "法律法规", "有处罚规定", .penalty⟩
theorem rule_1b968d79ad37_38 (e : Evidence) :
    review check_1b968d79ad37_38 e = .refer ↔ directs check_1b968d79ad37_38 e :=
  refer_iff check_1b968d79ad37_38 e
example : tests check_1b968d79ad37_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第十五条（节选）　违反本条例规定，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_d3559e3e08d8_15 : Rule := ⟨"违反本条例规定，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_d3559e3e08d8_15 (e : Evidence) :
    review check_d3559e3e08d8_15 e = .refer ↔ directs check_d3559e3e08d8_15 e :=
  refer_iff check_d3559e3e08d8_15 e
example : tests check_d3559e3e08d8_15 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第四十二条（节选）　违反本条例规定的其他行为，有关法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_92b08fe211a7_42 : Rule := ⟨"违反本条例规定的其他行为，", "有关法律法规", "有规定", .existing⟩
theorem rule_92b08fe211a7_42 (e : Evidence) :
    review check_92b08fe211a7_42 e = .refer ↔ directs check_92b08fe211a7_42 e :=
  refer_iff check_92b08fe211a7_42 e
example : tests check_92b08fe211a7_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
