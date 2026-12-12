import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第六十条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_038f39fadb8d_60 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_038f39fadb8d_60 (e : Evidence) :
    review check_038f39fadb8d_60 e = .refer ↔ directs check_038f39fadb8d_60 e :=
  refer_iff check_038f39fadb8d_60 e
example : tests check_038f39fadb8d_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_764cad82d8c7_39 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_764cad82d8c7_39 (e : Evidence) :
    review check_764cad82d8c7_39 e = .refer ↔ directs check_764cad82d8c7_39 e :=
  refer_iff check_764cad82d8c7_39 e
example : tests check_764cad82d8c7_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_32cec86be6e9_27 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_32cec86be6e9_27 (e : Evidence) :
    review check_32cec86be6e9_27 e = .refer ↔ directs check_32cec86be6e9_27 e :=
  refer_iff check_32cec86be6e9_27 e
example : tests check_32cec86be6e9_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第三十一条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ed87aab0dcb2_31 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ed87aab0dcb2_31 (e : Evidence) :
    review check_ed87aab0dcb2_31 e = .refer ↔ directs check_ed87aab0dcb2_31 e :=
  refer_iff check_ed87aab0dcb2_31 e
example : tests check_ed87aab0dcb2_31 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第二十四条（节选）　违反本条例规定，法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_266a91480f88_24 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_266a91480f88_24 (e : Evidence) :
    review check_266a91480f88_24 e = .refer ↔ directs check_266a91480f88_24 e :=
  refer_iff check_266a91480f88_24 e
example : tests check_266a91480f88_24 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第三十七条（节选）　违反本条例规定，法律法规对法律责任已有具体规定的，从其规定。
责任转致核对
-/
def check_65fbfef5b1cd_37 : Rule := ⟨"违反本条例规定，", "法律法规对法律责任", "已有具体规定", .liability⟩
theorem rule_65fbfef5b1cd_37 (e : Evidence) :
    review check_65fbfef5b1cd_37 e = .refer ↔ directs check_65fbfef5b1cd_37 e :=
  refer_iff check_65fbfef5b1cd_37 e
example : tests check_65fbfef5b1cd_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第二十二条（节选）　违反本条例规定，法律、行政法规对法律责任有具体规定的，从其规定。
责任转致核对
-/
def check_f3dfb5f6dd55_22 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "有具体规定", .liability⟩
theorem rule_f3dfb5f6dd55_22 (e : Evidence) :
    review check_f3dfb5f6dd55_22 e = .refer ↔ directs check_f3dfb5f6dd55_22 e :=
  refer_iff check_f3dfb5f6dd55_22 e
example : tests check_f3dfb5f6dd55_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3aa44e4adc25_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_3aa44e4adc25_23 (e : Evidence) :
    review check_3aa44e4adc25_23 e = .refer ↔ directs check_3aa44e4adc25_23 e :=
  refer_iff check_3aa44e4adc25_23 e
example : tests check_3aa44e4adc25_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第二十九条（节选）　违反本条例规定，法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6584c37034c1_29 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及本省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_6584c37034c1_29 (e : Evidence) :
    review check_6584c37034c1_29 e = .refer ↔ directs check_6584c37034c1_29 e :=
  refer_iff check_6584c37034c1_29 e
example : tests check_6584c37034c1_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_adbd0f335c7d_48 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_adbd0f335c7d_48 (e : Evidence) :
    review check_adbd0f335c7d_48 e = .refer ↔ directs check_adbd0f335c7d_48 e :=
  refer_iff check_adbd0f335c7d_48 e
example : tests check_adbd0f335c7d_48 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第三十一条（节选）　法律、法规对非林地上的农田防护林、防风固沙林、护路林、护岸护堤林和城镇林木等的更新采伐另有规定的，从其规定。
另有规定转致核对
-/
def check_dc6d3b0dbf17_31 : Rule := ⟨"", "法律、法规对非林地上的农田防护林、防风固沙林、护路林、护岸护堤林和城镇林木等的更新采伐", "另有规定", .alternative⟩
theorem rule_dc6d3b0dbf17_31 (e : Evidence) :
    review check_dc6d3b0dbf17_31 e = .refer ↔ directs check_dc6d3b0dbf17_31 e :=
  refer_iff check_dc6d3b0dbf17_31 e
example : tests check_dc6d3b0dbf17_31 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第三十九条（节选）　违反本条例规定，法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_dc6d3b0dbf17_39 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及山西省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_dc6d3b0dbf17_39 (e : Evidence) :
    review check_dc6d3b0dbf17_39 e = .refer ↔ directs check_dc6d3b0dbf17_39 e :=
  refer_iff check_dc6d3b0dbf17_39 e
example : tests check_dc6d3b0dbf17_39 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e0fcf0415bfe_28 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e0fcf0415bfe_28 (e : Evidence) :
    review check_e0fcf0415bfe_28 e = .refer ↔ directs check_e0fcf0415bfe_28 e :=
  refer_iff check_e0fcf0415bfe_28 e
example : tests check_e0fcf0415bfe_28 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十五条（节选）　违反本条例规定，法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_06ea2ab4fc2d_35 : Rule := ⟨"违反本条例规定，", "法律、行政法规、省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_06ea2ab4fc2d_35 (e : Evidence) :
    review check_06ea2ab4fc2d_35 e = .refer ↔ directs check_06ea2ab4fc2d_35 e :=
  refer_iff check_06ea2ab4fc2d_35 e
example : tests check_06ea2ab4fc2d_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十六条（节选）　违反本条例规定，法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_daef48505913_26 : Rule := ⟨"违反本条例规定，", "法律、行政法规以及省人民代表大会及其常务委员会制定的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_daef48505913_26 (e : Evidence) :
    review check_daef48505913_26 e = .refer ↔ directs check_daef48505913_26 e :=
  refer_iff check_daef48505913_26 e
example : tests check_daef48505913_26 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规对法律责任已有具体规定的，从其规定。
责任转致核对
-/
def check_98f323d8612d_27 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "已有具体规定", .liability⟩
theorem rule_98f323d8612d_27 (e : Evidence) :
    review check_98f323d8612d_27 e = .refer ↔ directs check_98f323d8612d_27 e :=
  refer_iff check_98f323d8612d_27 e
example : tests check_98f323d8612d_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
