import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第二十一条（节选）　违反本条例规定的行为，有关法律、法规有具体处罚规定的，从其规定。
处罚转致核对
-/
def check_f3c4a32e9515_21 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "有具体处罚规定", .penalty⟩
theorem rule_f3c4a32e9515_21 (e : Evidence) :
    review check_f3c4a32e9515_21 e = .refer ↔ directs check_f3c4a32e9515_21 e :=
  refer_iff check_f3c4a32e9515_21 e
example : tests check_f3c4a32e9515_21 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第六十五条（节选）　违反本条例规定的行为，有关法律法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_23f7c63f326b_65 : Rule := ⟨"违反本条例规定的行为，", "有关法律法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_23f7c63f326b_65 (e : Evidence) :
    review check_23f7c63f326b_65 e = .refer ↔ directs check_23f7c63f326b_65 e :=
  refer_iff check_23f7c63f326b_65 e
example : tests check_23f7c63f326b_65 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第四十一条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_9b3e344dd748_41 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_9b3e344dd748_41 (e : Evidence) :
    review check_9b3e344dd748_41 e = .refer ↔ directs check_9b3e344dd748_41 e :=
  refer_iff check_9b3e344dd748_41 e
example : tests check_9b3e344dd748_41 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第十五条（节选）　违反本条例规定的行为，法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_d0747b4b4e1d_15 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_d0747b4b4e1d_15 (e : Evidence) :
    review check_d0747b4b4e1d_15 e = .refer ↔ directs check_d0747b4b4e1d_15 e :=
  refer_iff check_d0747b4b4e1d_15 e
example : tests check_d0747b4b4e1d_15 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2
原文节选
第二条（节选）　法律、法规已经作出规定的，从其规定。
已有规定转致核对
-/
def check_f609c299a580_2 : Rule := ⟨"", "法律、法规", "已经作出规定", .existing⟩
theorem rule_f609c299a580_2 (e : Evidence) :
    review check_f609c299a580_2 e = .refer ↔ directs check_f609c299a580_2 e :=
  refer_iff check_f609c299a580_2 e
example : tests check_f609c299a580_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第三十八条（节选）　违反本条例规定的行为，《中华人民共和国矿产资源法》等法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_9440267c77ff_38 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国矿产资源法》等法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_9440267c77ff_38 (e : Evidence) :
    review check_9440267c77ff_38 e = .refer ↔ directs check_9440267c77ff_38 e :=
  refer_iff check_9440267c77ff_38 e
example : tests check_9440267c77ff_38 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十六条（节选）　违反本条例规定，上位法已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_091e3df74af0_26 : Rule := ⟨"违反本条例规定，", "上位法", "已经作出具体处罚规定", .penalty⟩
theorem rule_091e3df74af0_26 (e : Evidence) :
    review check_091e3df74af0_26 e = .refer ↔ directs check_091e3df74af0_26 e :=
  refer_iff check_091e3df74af0_26 e
example : tests check_091e3df74af0_26 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
