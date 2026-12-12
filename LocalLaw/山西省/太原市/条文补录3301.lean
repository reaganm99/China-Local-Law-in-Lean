import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第五十四条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c7284fbcbe79_54 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_c7284fbcbe79_54 (e : Evidence) :
    review check_c7284fbcbe79_54 e = .refer ↔ directs check_c7284fbcbe79_54 e :=
  refer_iff check_c7284fbcbe79_54 e
example : tests check_c7284fbcbe79_54 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_76cfd516c917_56 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_76cfd516c917_56 (e : Evidence) :
    review check_76cfd516c917_56 e = .refer ↔ directs check_76cfd516c917_56 e :=
  refer_iff check_76cfd516c917_56 e
example : tests check_76cfd516c917_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第四十六条（节选）　违反本条例规定，法律、行政法规、山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0484d56bea63_46 : Rule := ⟨"违反本条例规定，", "法律、行政法规、山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0484d56bea63_46 (e : Evidence) :
    review check_0484d56bea63_46 e = .refer ↔ directs check_0484d56bea63_46 e :=
  refer_iff check_0484d56bea63_46 e
example : tests check_0484d56bea63_46 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规和山西省人大及其常委会地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a40f2a7cf73e_27 : Rule := ⟨"违反本条例规定，", "法律、行政法规和山西省人大及其常委会地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a40f2a7cf73e_27 (e : Evidence) :
    review check_a40f2a7cf73e_27 e = .refer ↔ directs check_a40f2a7cf73e_27 e :=
  refer_iff check_a40f2a7cf73e_27 e
example : tests check_a40f2a7cf73e_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d8e921adfebe_50 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d8e921adfebe_50 (e : Evidence) :
    review check_d8e921adfebe_50 e = .refer ↔ directs check_d8e921adfebe_50 e :=
  refer_iff check_d8e921adfebe_50 e
example : tests check_d8e921adfebe_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第三十条（节选）　违反本条例规定，法律、行政法规、山西省人民代表大会及其常务委员会通过的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6f42d9794473_30 : Rule := ⟨"违反本条例规定，", "法律、行政法规、山西省人民代表大会及其常务委员会通过的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_6f42d9794473_30 (e : Evidence) :
    review check_6f42d9794473_30 e = .refer ↔ directs check_6f42d9794473_30 e :=
  refer_iff check_6f42d9794473_30 e
example : tests check_6f42d9794473_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_a835eea91058_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_a835eea91058_35 (e : Evidence) :
    review check_a835eea91058_35 e = .refer ↔ directs check_a835eea91058_35 e :=
  refer_iff check_a835eea91058_35 e
example : tests check_a835eea91058_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五十一条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_be0e44880a10_51 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_be0e44880a10_51 (e : Evidence) :
    review check_be0e44880a10_51 e = .refer ↔ directs check_be0e44880a10_51 e :=
  refer_iff check_be0e44880a10_51 e
example : tests check_be0e44880a10_51 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d7d3b02e592c_34 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d7d3b02e592c_34 (e : Evidence) :
    review check_d7d3b02e592c_34 e = .refer ↔ directs check_d7d3b02e592c_34 e :=
  refer_iff check_d7d3b02e592c_34 e
example : tests check_d7d3b02e592c_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第三十四条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6ba9e0822b7a_34 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_6ba9e0822b7a_34 (e : Evidence) :
    review check_6ba9e0822b7a_34 e = .refer ↔ directs check_6ba9e0822b7a_34 e :=
  refer_iff check_6ba9e0822b7a_34 e
example : tests check_6ba9e0822b7a_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第二十五条（节选）　国家、省对居住管理另有规定的，从其规定。
另有规定转致核对
-/
def check_66864027d765_25 : Rule := ⟨"", "国家、省对居住管理", "另有规定", .alternative⟩
theorem rule_66864027d765_25 (e : Evidence) :
    review check_66864027d765_25 e = .refer ↔ directs check_66864027d765_25 e :=
  refer_iff check_66864027d765_25 e
example : tests check_66864027d765_25 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规、山西省人民代表大会及其常务委员会通过的地方性法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_66864027d765_36 : Rule := ⟨"违反本条例规定，", "法律、行政法规、山西省人民代表大会及其常务委员会通过的地方性法规", "已经规定法律责任", .liability⟩
theorem rule_66864027d765_36 (e : Evidence) :
    review check_66864027d765_36 e = .refer ↔ directs check_66864027d765_36 e :=
  refer_iff check_66864027d765_36 e
example : tests check_66864027d765_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第三十五条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1364724a2e98_35 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_1364724a2e98_35 (e : Evidence) :
    review check_1364724a2e98_35 e = .refer ↔ directs check_1364724a2e98_35 e :=
  refer_iff check_1364724a2e98_35 e
example : tests check_1364724a2e98_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第四十二条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_785c70d9d9af_42 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_785c70d9d9af_42 (e : Evidence) :
    review check_785c70d9d9af_42 e = .refer ↔ directs check_785c70d9d9af_42 e :=
  refer_iff check_785c70d9d9af_42 e
example : tests check_785c70d9d9af_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第四十七条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_efcbc5125ba5_47 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_efcbc5125ba5_47 (e : Evidence) :
    review check_efcbc5125ba5_47 e = .refer ↔ directs check_efcbc5125ba5_47 e :=
  refer_iff check_efcbc5125ba5_47 e
example : tests check_efcbc5125ba5_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第六十五条（节选）　违反本条例规定，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_58a46af76686_65 : Rule := ⟨"违反本条例规定，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_58a46af76686_65 (e : Evidence) :
    review check_58a46af76686_65 e = .refer ↔ directs check_58a46af76686_65 e :=
  refer_iff check_58a46af76686_65 e
example : tests check_58a46af76686_65 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
