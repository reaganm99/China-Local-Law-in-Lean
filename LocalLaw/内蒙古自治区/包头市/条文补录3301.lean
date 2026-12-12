import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_3cb1c0258161_3 : Rule := ⟨"", "法律对设区的市制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_3cb1c0258161_3 (e : Evidence) :
    review check_3cb1c0258161_3 e = .refer ↔ directs check_3cb1c0258161_3 e :=
  refer_iff check_3cb1c0258161_3 e
example : tests check_3cb1c0258161_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第五十四条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_bdab6769688f_54 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_bdab6769688f_54 (e : Evidence) :
    review check_bdab6769688f_54 e = .refer ↔ directs check_bdab6769688f_54 e :=
  refer_iff check_bdab6769688f_54 e
example : tests check_bdab6769688f_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第二十五条（节选）　违反本条例规定的行为，有关法律、法规已有具体处罚规定的，从其规定。
处罚转致核对
-/
def check_17accc1d7e15_25 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有具体处罚规定", .penalty⟩
theorem rule_17accc1d7e15_25 (e : Evidence) :
    review check_17accc1d7e15_25 e = .refer ↔ directs check_17accc1d7e15_25 e :=
  refer_iff check_17accc1d7e15_25 e
example : tests check_17accc1d7e15_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第四十六条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_843d252c2bb0_46 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_843d252c2bb0_46 (e : Evidence) :
    review check_843d252c2bb0_46 e = .refer ↔ directs check_843d252c2bb0_46 e :=
  refer_iff check_843d252c2bb0_46 e
example : tests check_843d252c2bb0_46 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十三条（节选）　国家、自治区对危险房屋治理另有规定的，从其规定。
另有规定转致核对
-/
def check_ece0151f5db6_33 : Rule := ⟨"", "国家、自治区对危险房屋治理", "另有规定", .alternative⟩
theorem rule_ece0151f5db6_33 (e : Evidence) :
    review check_ece0151f5db6_33 e = .refer ↔ directs check_ece0151f5db6_33 e :=
  refer_iff check_ece0151f5db6_33 e
example : tests check_ece0151f5db6_33 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第五十四条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_ece0151f5db6_54 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_ece0151f5db6_54 (e : Evidence) :
    review check_ece0151f5db6_54 e = .refer ↔ directs check_ece0151f5db6_54 e :=
  refer_iff check_ece0151f5db6_54 e
example : tests check_ece0151f5db6_54 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市实施《内蒙古自治区文明行为促进条例》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196610dd39a14af
原文节选
第二十五条（节选）　违反本办法规定的行为，其他法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_c2caa68dc84c_25 : Rule := ⟨"违反本办法规定的行为，", "其他法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_c2caa68dc84c_25 (e : Evidence) :
    review check_c2caa68dc84c_25 e = .refer ↔ directs check_c2caa68dc84c_25 e :=
  refer_iff check_c2caa68dc84c_25 e
example : tests check_c2caa68dc84c_25 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第六十三条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_2adbdcce9b70_63 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_2adbdcce9b70_63 (e : Evidence) :
    review check_2adbdcce9b70_63 e = .refer ↔ directs check_2adbdcce9b70_63 e :=
  refer_iff check_2adbdcce9b70_63 e
example : tests check_2adbdcce9b70_63 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第二十七条（节选）　违反本条例规定的行为，国家和自治区法律、法规已作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_93474a5f59a9_27 : Rule := ⟨"违反本条例规定的行为，", "国家和自治区法律、法规", "已作出具体处罚规定", .penalty⟩
theorem rule_93474a5f59a9_27 (e : Evidence) :
    review check_93474a5f59a9_27 e = .refer ↔ directs check_93474a5f59a9_27 e :=
  refer_iff check_93474a5f59a9_27 e
example : tests check_93474a5f59a9_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第二十九条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_58721e56d333_29 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_58721e56d333_29 (e : Evidence) :
    review check_58721e56d333_29 e = .refer ↔ directs check_58721e56d333_29 e :=
  refer_iff check_58721e56d333_29 e
example : tests check_58721e56d333_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第十四条（节选）　国家和自治区对永久基本农田储备区有规定的，从其规定。
已有规定转致核对
-/
def check_e86f86c458f6_14 : Rule := ⟨"", "国家和自治区对永久基本农田储备区", "有规定", .existing⟩
theorem rule_e86f86c458f6_14 (e : Evidence) :
    review check_e86f86c458f6_14 e = .refer ↔ directs check_e86f86c458f6_14 e :=
  refer_iff check_e86f86c458f6_14 e
example : tests check_e86f86c458f6_14 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第三十二条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_882f73f9d970_32 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_882f73f9d970_32 (e : Evidence) :
    review check_882f73f9d970_32 e = .refer ↔ directs check_882f73f9d970_32 e :=
  refer_iff check_882f73f9d970_32 e
example : tests check_882f73f9d970_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第三十一条（节选）　违反本条例规定的行为，《中华人民共和国安全生产法》《中华人民共和国公路法》《中华人民共和国道路交通安全法》等法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_9192bddd54e8_31 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国安全生产法》《中华人民共和国公路法》《中华人民共和国道路交通安全法》等法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_9192bddd54e8_31 (e : Evidence) :
    review check_9192bddd54e8_31 e = .refer ↔ directs check_9192bddd54e8_31 e :=
  refer_iff check_9192bddd54e8_31 e
example : tests check_9192bddd54e8_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第二十七条（节选）　违反本条例规定，相关法律、法规对处罚已经有规定的，从其规定；
处罚转致核对
-/
def check_3a11f916d54c_27 : Rule := ⟨"违反本条例规定，", "相关法律、法规对处罚", "已经有规定", .penalty⟩
theorem rule_3a11f916d54c_27 (e : Evidence) :
    review check_3a11f916d54c_27 e = .refer ↔ directs check_3a11f916d54c_27 e :=
  refer_iff check_3a11f916d54c_27 e
example : tests check_3a11f916d54c_27 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第三十一条（节选）　违反本条例有关规定，其他法律法规已有处罚规定的，从其规定；
处罚转致核对
-/
def check_a9f5e7c9cad1_31 : Rule := ⟨"违反本条例有关规定，", "其他法律法规", "已有处罚规定", .penalty⟩
theorem rule_a9f5e7c9cad1_31 (e : Evidence) :
    review check_a9f5e7c9cad1_31 e = .refer ↔ directs check_a9f5e7c9cad1_31 e :=
  refer_iff check_a9f5e7c9cad1_31 e
example : tests check_a9f5e7c9cad1_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第三十七条（节选）　违反本条例规定的行为，有关法律、法规已经作出具体处罚规定的，从其规定。
处罚转致核对
-/
def check_36e36358ffd1_37 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已经作出具体处罚规定", .penalty⟩
theorem rule_36e36358ffd1_37 (e : Evidence) :
    review check_36e36358ffd1_37 e = .refer ↔ directs check_36e36358ffd1_37 e :=
  refer_iff check_36e36358ffd1_37 e
example : tests check_36e36358ffd1_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
