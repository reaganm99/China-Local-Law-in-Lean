import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0262f14c67f1_39 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0262f14c67f1_39 (e : Evidence) :
    review check_0262f14c67f1_39 e = .refer ↔ directs check_0262f14c67f1_39 e :=
  refer_iff check_0262f14c67f1_39 e
example : tests check_0262f14c67f1_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规和省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9dc1ad2a1490_34 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_9dc1ad2a1490_34 (e : Evidence) :
    review check_9dc1ad2a1490_34 e = .refer ↔ directs check_9dc1ad2a1490_34 e :=
  refer_iff check_9dc1ad2a1490_34 e
example : tests check_9dc1ad2a1490_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_2a31c16b0e0b_56 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_2a31c16b0e0b_56 (e : Evidence) :
    review check_2a31c16b0e0b_56 e = .refer ↔ directs check_2a31c16b0e0b_56 e :=
  refer_iff check_2a31c16b0e0b_56 e
example : tests check_2a31c16b0e0b_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第二条（节选）　法律、法规对农村自建房管理另有规定的，从其规定。
另有规定转致核对
-/
def check_c6a002628e8d_2 : Rule := ⟨"", "法律、法规对农村自建房管理", "另有规定", .alternative⟩
theorem rule_c6a002628e8d_2 (e : Evidence) :
    review check_c6a002628e8d_2 e = .refer ↔ directs check_c6a002628e8d_2 e :=
  refer_iff check_c6a002628e8d_2 e
example : tests check_c6a002628e8d_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c6a002628e8d_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c6a002628e8d_30 (e : Evidence) :
    review check_c6a002628e8d_30 e = .refer ↔ directs check_c6a002628e8d_30 e :=
  refer_iff check_c6a002628e8d_30 e
example : tests check_c6a002628e8d_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第二十条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_812771473c87_20 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_812771473c87_20 (e : Evidence) :
    review check_812771473c87_20 e = .refer ↔ directs check_812771473c87_20 e :=
  refer_iff check_812771473c87_20 e
example : tests check_812771473c87_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d4a65dce4aa6_39 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d4a65dce4aa6_39 (e : Evidence) :
    review check_d4a65dce4aa6_39 e = .refer ↔ directs check_d4a65dce4aa6_39 e :=
  refer_iff check_d4a65dce4aa6_39 e
example : tests check_d4a65dce4aa6_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规及本省省级地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7d1c0d672e3e_37 : Rule := ⟨"违反本条例规定，", "法律、行政法规及本省省级地方性法规", "已有法律责任规定", .liability⟩
theorem rule_7d1c0d672e3e_37 (e : Evidence) :
    review check_7d1c0d672e3e_37 e = .refer ↔ directs check_7d1c0d672e3e_37 e :=
  refer_iff check_7d1c0d672e3e_37 e
example : tests check_7d1c0d672e3e_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五十八条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_44829883b391_58 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_44829883b391_58 (e : Evidence) :
    review check_44829883b391_58 e = .refer ↔ directs check_44829883b391_58 e :=
  refer_iff check_44829883b391_58 e
example : tests check_44829883b391_58 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f0ec535b201b_28 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f0ec535b201b_28 (e : Evidence) :
    review check_f0ec535b201b_28 e = .refer ↔ directs check_f0ec535b201b_28 e :=
  refer_iff check_f0ec535b201b_28 e
example : tests check_f0ec535b201b_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十六条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c4f8107887d8_46 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c4f8107887d8_46 (e : Evidence) :
    review check_c4f8107887d8_46 e = .refer ↔ directs check_c4f8107887d8_46 e :=
  refer_iff check_c4f8107887d8_46 e
example : tests check_c4f8107887d8_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a782ba9ca328_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a782ba9ca328_23 (e : Evidence) :
    review check_a782ba9ca328_23 e = .refer ↔ directs check_a782ba9ca328_23 e :=
  refer_iff check_a782ba9ca328_23 e
example : tests check_a782ba9ca328_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第五十四条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_49cfae28f287_54 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_49cfae28f287_54 (e : Evidence) :
    review check_49cfae28f287_54 e = .refer ↔ directs check_49cfae28f287_54 e :=
  refer_iff check_49cfae28f287_54 e
example : tests check_49cfae28f287_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f3ddab4cf500_41 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f3ddab4cf500_41 (e : Evidence) :
    review check_f3ddab4cf500_41 e = .refer ↔ directs check_f3ddab4cf500_41 e :=
  refer_iff check_f3ddab4cf500_41 e
example : tests check_f3ddab4cf500_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c8d1b7493e21_34 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c8d1b7493e21_34 (e : Evidence) :
    review check_c8d1b7493e21_34 e = .refer ↔ directs check_c8d1b7493e21_34 e :=
  refer_iff check_c8d1b7493e21_34 e
example : tests check_c8d1b7493e21_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
原文节选
第九条（节选）　违反本规定，法律、行政法规和省地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_59d2ef7b74be_9 : Rule := ⟨"违反本规定，", "法律、行政法规和省地方性法规", "已有法律责任规定", .liability⟩
theorem rule_59d2ef7b74be_9 (e : Evidence) :
    review check_59d2ef7b74be_9 e = .refer ↔ directs check_59d2ef7b74be_9 e :=
  refer_iff check_59d2ef7b74be_9 e
example : tests check_59d2ef7b74be_9 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第四十二条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_510a1c28f8af_42 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_510a1c28f8af_42 (e : Evidence) :
    review check_510a1c28f8af_42 e = .refer ↔ directs check_510a1c28f8af_42 e :=
  refer_iff check_510a1c28f8af_42 e
example : tests check_510a1c28f8af_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规、省地方性法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_2d76088cec0c_32 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省地方性法规对法律责任", "已有规定", .liability⟩
theorem rule_2d76088cec0c_32 (e : Evidence) :
    review check_2d76088cec0c_32 e = .refer ↔ directs check_2d76088cec0c_32 e :=
  refer_iff check_2d76088cec0c_32 e
example : tests check_2d76088cec0c_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
