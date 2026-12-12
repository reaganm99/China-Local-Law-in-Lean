import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第二十五条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_441f4910760c_25 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_441f4910760c_25 (e : Evidence) :
    review check_441f4910760c_25 e = .refer ↔ directs check_441f4910760c_25 e :=
  refer_iff check_441f4910760c_25 e
example : tests check_441f4910760c_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第十九条（节选）　违反本条例规定，相关法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ffef50bce652_19 : Rule := ⟨"违反本条例规定，", "相关法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ffef50bce652_19 (e : Evidence) :
    review check_ffef50bce652_19 e = .refer ↔ directs check_ffef50bce652_19 e :=
  refer_iff check_ffef50bce652_19 e
example : tests check_ffef50bce652_19 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二十五条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d8950c058a24_25 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d8950c058a24_25 (e : Evidence) :
    review check_d8950c058a24_25 e = .refer ↔ directs check_d8950c058a24_25 e :=
  refer_iff check_d8950c058a24_25 e
example : tests check_d8950c058a24_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十九条（节选）　法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_f61218c63b89_19 : Rule := ⟨"", "法律法规", "另有规定", .alternative⟩
theorem rule_f61218c63b89_19 (e : Evidence) :
    review check_f61218c63b89_19 e = .refer ↔ directs check_f61218c63b89_19 e :=
  refer_iff check_f61218c63b89_19 e
example : tests check_f61218c63b89_19 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5432534a8641_40 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_5432534a8641_40 (e : Evidence) :
    review check_5432534a8641_40 e = .refer ↔ directs check_5432534a8641_40 e :=
  refer_iff check_5432534a8641_40 e
example : tests check_5432534a8641_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第三十五条（节选）　违反本办法规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c4f271ab3711_35 : Rule := ⟨"违反本办法规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c4f271ab3711_35 (e : Evidence) :
    review check_c4f271ab3711_35 e = .refer ↔ directs check_c4f271ab3711_35 e :=
  refer_iff check_c4f271ab3711_35 e
example : tests check_c4f271ab3711_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_81893798a640_31 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_81893798a640_31 (e : Evidence) :
    review check_81893798a640_31 e = .refer ↔ directs check_81893798a640_31 e :=
  refer_iff check_81893798a640_31 e
example : tests check_81893798a640_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_347b81e41c5a_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_347b81e41c5a_24 (e : Evidence) :
    review check_347b81e41c5a_24 e = .refer ↔ directs check_347b81e41c5a_24 e :=
  refer_iff check_347b81e41c5a_24 e
example : tests check_347b81e41c5a_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第四十六条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_945a181b61ed_46 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_945a181b61ed_46 (e : Evidence) :
    review check_945a181b61ed_46 e = .refer ↔ directs check_945a181b61ed_46 e :=
  refer_iff check_945a181b61ed_46 e
example : tests check_945a181b61ed_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_bfb042dda410_28 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_bfb042dda410_28 (e : Evidence) :
    review check_bfb042dda410_28 e = .refer ↔ directs check_bfb042dda410_28 e :=
  refer_iff check_bfb042dda410_28 e
example : tests check_bfb042dda410_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第四十三条（节选）　违反本条例规定，法律、法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_e5835f755be7_43 : Rule := ⟨"违反本条例规定，", "法律、法规", "已经规定法律责任", .liability⟩
theorem rule_e5835f755be7_43 (e : Evidence) :
    review check_e5835f755be7_43 e = .refer ↔ directs check_e5835f755be7_43 e :=
  refer_iff check_e5835f755be7_43 e
example : tests check_e5835f755be7_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ce4ce292a7cb_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ce4ce292a7cb_30 (e : Evidence) :
    review check_ce4ce292a7cb_30 e = .refer ↔ directs check_ce4ce292a7cb_30 e :=
  refer_iff check_ce4ce292a7cb_30 e
example : tests check_ce4ce292a7cb_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e3b261dde8e6_36 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e3b261dde8e6_36 (e : Evidence) :
    review check_e3b261dde8e6_36 e = .refer ↔ directs check_e3b261dde8e6_36 e :=
  refer_iff check_e3b261dde8e6_36 e
example : tests check_e3b261dde8e6_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_479b0ee48358_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_479b0ee48358_24 (e : Evidence) :
    review check_479b0ee48358_24 e = .refer ↔ directs check_479b0ee48358_24 e :=
  refer_iff check_479b0ee48358_24 e
example : tests check_479b0ee48358_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第二十条（节选）　违反本条例规定的行为，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0d75c8bb2881_20 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0d75c8bb2881_20 (e : Evidence) :
    review check_0d75c8bb2881_20 e = .refer ↔ directs check_0d75c8bb2881_20 e :=
  refer_iff check_0d75c8bb2881_20 e
example : tests check_0d75c8bb2881_20 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第二十九条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f1fbfd5b9a98_29 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f1fbfd5b9a98_29 (e : Evidence) :
    review check_f1fbfd5b9a98_29 e = .refer ↔ directs check_f1fbfd5b9a98_29 e :=
  refer_iff check_f1fbfd5b9a98_29 e
example : tests check_f1fbfd5b9a98_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_117594f21418_31 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_117594f21418_31 (e : Evidence) :
    review check_117594f21418_31 e = .refer ↔ directs check_117594f21418_31 e :=
  refer_iff check_117594f21418_31 e
example : tests check_117594f21418_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第十八条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_cf50ac249548_18 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_cf50ac249548_18 (e : Evidence) :
    review check_cf50ac249548_18 e = .refer ↔ directs check_cf50ac249548_18 e :=
  refer_iff check_cf50ac249548_18 e
example : tests check_cf50ac249548_18 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第三十二条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_08e395906c66_32 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_08e395906c66_32 (e : Evidence) :
    review check_08e395906c66_32 e = .refer ↔ directs check_08e395906c66_32 e :=
  refer_iff check_08e395906c66_32 e
example : tests check_08e395906c66_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e5991f501558_26 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e5991f501558_26 (e : Evidence) :
    review check_e5991f501558_26 e = .refer ↔ directs check_e5991f501558_26 e :=
  refer_iff check_e5991f501558_26 e
example : tests check_e5991f501558_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第十六条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1fa4be074cf1_16 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1fa4be074cf1_16 (e : Evidence) :
    review check_1fa4be074cf1_16 e = .refer ↔ directs check_1fa4be074cf1_16 e :=
  refer_iff check_1fa4be074cf1_16 e
example : tests check_1fa4be074cf1_16 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
