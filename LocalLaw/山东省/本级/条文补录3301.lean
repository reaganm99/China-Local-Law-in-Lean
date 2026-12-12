import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已规定行政法律责任的，从其规定；
责任转致核对
-/
def check_f5bceec54f28_42 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定行政法律责任", .liability⟩
theorem rule_f5bceec54f28_42 (e : Evidence) :
    review check_f5bceec54f28_42 e = .refer ↔ directs check_f5bceec54f28_42 e :=
  refer_iff check_f5bceec54f28_42 e
example : tests check_f5bceec54f28_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_d4ffc7ba2a70_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_d4ffc7ba2a70_33 (e : Evidence) :
    review check_d4ffc7ba2a70_33 e = .refer ↔ directs check_d4ffc7ba2a70_33 e :=
  refer_iff check_d4ffc7ba2a70_33 e
example : tests check_d4ffc7ba2a70_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_c5d6378a7c8d_33 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_c5d6378a7c8d_33 (e : Evidence) :
    review check_c5d6378a7c8d_33 e = .refer ↔ directs check_c5d6378a7c8d_33 e :=
  refer_iff check_c5d6378a7c8d_33 e
example : tests check_c5d6378a7c8d_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e9ab045ec9
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_25adf47f94ad_50 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_25adf47f94ad_50 (e : Evidence) :
    review check_25adf47f94ad_50 e = .refer ↔ directs check_25adf47f94ad_50 e :=
  refer_iff check_25adf47f94ad_50 e
example : tests check_25adf47f94ad_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_e93f5c3223c4_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_e93f5c3223c4_43 (e : Evidence) :
    review check_e93f5c3223c4_43 e = .refer ↔ directs check_e93f5c3223c4_43 e :=
  refer_iff check_e93f5c3223c4_43 e
example : tests check_e93f5c3223c4_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第二条（节选）　国家对金融服务、金融发展和金融监管另有规定的，从其规定。
另有规定转致核对
-/
def check_071ecaa0feff_2 : Rule := ⟨"", "国家对金融服务、金融发展和金融监管", "另有规定", .alternative⟩
theorem rule_071ecaa0feff_2 (e : Evidence) :
    review check_071ecaa0feff_2 e = .refer ↔ directs check_071ecaa0feff_2 e :=
  refer_iff check_071ecaa0feff_2 e
example : tests check_071ecaa0feff_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_071ecaa0feff_47 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_071ecaa0feff_47 (e : Evidence) :
    review check_071ecaa0feff_47 e = .refer ↔ directs check_071ecaa0feff_47 e :=
  refer_iff check_071ecaa0feff_47 e
example : tests check_071ecaa0feff_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第六十九条（节选）　违反本条例规定的行为，法律、法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_7633544400d9_69 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定法律责任", .liability⟩
theorem rule_7633544400d9_69 (e : Evidence) :
    review check_7633544400d9_69 e = .refer ↔ directs check_7633544400d9_69 e :=
  refer_iff check_7633544400d9_69 e
example : tests check_7633544400d9_69 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第二十七条（节选）　违反本办法规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_4f44749c8740_27 : Rule := ⟨"违反本办法规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_4f44749c8740_27 (e : Evidence) :
    review check_4f44749c8740_27 e = .refer ↔ directs check_4f44749c8740_27 e :=
  refer_iff check_4f44749c8740_27 e
example : tests check_4f44749c8740_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_a1f0a083c243_49 : Rule := ⟨"违反本条例规定的行为，", "法律、法规对法律责任", "已有规定", .liability⟩
theorem rule_a1f0a083c243_49 (e : Evidence) :
    review check_a1f0a083c243_49 e = .refer ↔ directs check_a1f0a083c243_49 e :=
  refer_iff check_a1f0a083c243_49 e
example : tests check_a1f0a083c243_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，从其规定；
责任转致核对
-/
def check_64bbfdf49564_46 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_64bbfdf49564_46 (e : Evidence) :
    review check_64bbfdf49564_46 e = .refer ↔ directs check_64bbfdf49564_46 e :=
  refer_iff check_64bbfdf49564_46 e
example : tests check_64bbfdf49564_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第十四条（节选）　国家和省另有规定的，从其规定。
另有规定转致核对
-/
def check_be091daf549b_14 : Rule := ⟨"", "国家和省", "另有规定", .alternative⟩
theorem rule_be091daf549b_14 (e : Evidence) :
    review check_be091daf549b_14 e = .refer ↔ directs check_be091daf549b_14 e :=
  refer_iff check_be091daf549b_14 e
example : tests check_be091daf549b_14 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_be091daf549b_30 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_be091daf549b_30 (e : Evidence) :
    review check_be091daf549b_30 e = .refer ↔ directs check_be091daf549b_30 e :=
  refer_iff check_be091daf549b_30 e
example : tests check_be091daf549b_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_30cb59a90895_52 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_30cb59a90895_52 (e : Evidence) :
    review check_30cb59a90895_52 e = .refer ↔ directs check_30cb59a90895_52 e :=
  refer_iff check_30cb59a90895_52 e
example : tests check_30cb59a90895_52 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七十八条（节选）　违反本条例的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_4ff885f9e29d_78 : Rule := ⟨"违反本条例的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_4ff885f9e29d_78 (e : Evidence) :
    review check_4ff885f9e29d_78 e = .refer ↔ directs check_4ff885f9e29d_78 e :=
  refer_iff check_4ff885f9e29d_78 e
example : tests check_4ff885f9e29d_78 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_d9e5e12fe0d8_56 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_d9e5e12fe0d8_56 (e : Evidence) :
    review check_d9e5e12fe0d8_56 e = .refer ↔ directs check_d9e5e12fe0d8_56 e :=
  refer_iff check_d9e5e12fe0d8_56 e
example : tests check_d9e5e12fe0d8_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第六十条（节选）　违反本条例规定的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_9086c9792e3b_60 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_9086c9792e3b_60 (e : Evidence) :
    review check_9086c9792e3b_60 e = .refer ↔ directs check_9086c9792e3b_60 e :=
  refer_iff check_9086c9792e3b_60 e
example : tests check_9086c9792e3b_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第五十四条（节选）　法律、法规对西海岸新区内各经济功能区另有规定的，从其规定。
另有规定转致核对
-/
def check_6408202c07ad_54 : Rule := ⟨"", "法律、法规对西海岸新区内各经济功能区", "另有规定", .alternative⟩
theorem rule_6408202c07ad_54 (e : Evidence) :
    review check_6408202c07ad_54 e = .refer ↔ directs check_6408202c07ad_54 e :=
  refer_iff check_6408202c07ad_54 e
example : tests check_6408202c07ad_54 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
