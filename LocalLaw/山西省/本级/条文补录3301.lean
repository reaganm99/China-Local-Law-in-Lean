import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第三十三条（节选）　违反本条例规定，相关法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fdba6997c789_33 : Rule := ⟨"违反本条例规定，", "相关法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_fdba6997c789_33 (e : Evidence) :
    review check_fdba6997c789_33 e = .refer ↔ directs check_fdba6997c789_33 e :=
  refer_iff check_fdba6997c789_33 e
example : tests check_fdba6997c789_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第三十三条（节选）　香港特别行政区、澳门特别行政区、台湾地区投资者，以及定居国外的中国公民在本省的投资活动，法律、行政法规或者国务院另有规定的，从其规定。
另有规定转致核对
-/
def check_830139da6ce9_33 : Rule := ⟨"香港特别行政区、澳门特别行政区、台湾地区投资者，以及定居国外的中国公民在本省的投资活动，", "法律、行政法规或者国务院", "另有规定", .alternative⟩
theorem rule_830139da6ce9_33 (e : Evidence) :
    review check_830139da6ce9_33 e = .refer ↔ directs check_830139da6ce9_33 e :=
  refer_iff check_830139da6ce9_33 e
example : tests check_830139da6ce9_33 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_224eedd27f0b_56 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_224eedd27f0b_56 (e : Evidence) :
    review check_224eedd27f0b_56 e = .refer ↔ directs check_224eedd27f0b_56 e :=
  refer_iff check_224eedd27f0b_56 e
example : tests check_224eedd27f0b_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第二十三条（节选）　用人单位违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_3dd6d638f74d_23 : Rule := ⟨"用人单位违反本条例规定，", "法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_3dd6d638f74d_23 (e : Evidence) :
    review check_3dd6d638f74d_23 e = .refer ↔ directs check_3dd6d638f74d_23 e :=
  refer_iff check_3dd6d638f74d_23 e
example : tests check_3dd6d638f74d_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二条（节选）　有关法律、行政法规已经作出规定的，从其规定。
已有规定转致核对
-/
def check_3db002981768_2 : Rule := ⟨"", "有关法律、行政法规", "已经作出规定", .existing⟩
theorem rule_3db002981768_2 (e : Evidence) :
    review check_3db002981768_2 e = .refer ↔ directs check_3db002981768_2 e :=
  refer_iff check_3db002981768_2 e
example : tests check_3db002981768_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
原文节选
第五十条（节选）　违反本办法规定，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_c3ed34ecc74f_50 : Rule := ⟨"违反本办法规定，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_c3ed34ecc74f_50 (e : Evidence) :
    review check_c3ed34ecc74f_50 e = .refer ↔ directs check_c3ed34ecc74f_50 e :=
  refer_iff check_c3ed34ecc74f_50 e
example : tests check_c3ed34ecc74f_50 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第六十二条（节选）　违反本办法规定，侵害妇女的合法权益，法律、行政法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_fac3b17b4d69_62 : Rule := ⟨"违反本办法规定，侵害妇女的合法权益，", "法律、行政法规", "已有法律责任规定", .liability⟩
theorem rule_fac3b17b4d69_62 (e : Evidence) :
    review check_fac3b17b4d69_62 e = .refer ↔ directs check_fac3b17b4d69_62 e :=
  refer_iff check_fac3b17b4d69_62 e
example : tests check_fac3b17b4d69_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第二十九条（节选）　违反本条例规定的行为，《中华人民共和国就业促进法》和其他法律、法规有法律责任规定的，从其规定。
责任转致核对
-/
def check_6a0607183667_29 : Rule := ⟨"违反本条例规定的行为，", "《中华人民共和国就业促进法》和其他法律、法规", "有法律责任规定", .liability⟩
theorem rule_6a0607183667_29 (e : Evidence) :
    review check_6a0607183667_29 e = .refer ↔ directs check_6a0607183667_29 e :=
  refer_iff check_6a0607183667_29 e
example : tests check_6a0607183667_29 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第三十二条（节选）　对违反本条例规定的行为，《中华人民共和国招标投标法》已有处罚规定的，从其规定。
处罚转致核对
-/
def check_18b91f7b3923_32 : Rule := ⟨"对违反本条例规定的行为，", "《中华人民共和国招标投标法》", "已有处罚规定", .penalty⟩
theorem rule_18b91f7b3923_32 (e : Evidence) :
    review check_18b91f7b3923_32 e = .refer ↔ directs check_18b91f7b3923_32 e :=
  refer_iff check_18b91f7b3923_32 e
example : tests check_18b91f7b3923_32 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第三十五条（节选）　违反本条例规定，《中华人民共和国慈善法》和其他法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_62dfd32adbe0_35 : Rule := ⟨"违反本条例规定，", "《中华人民共和国慈善法》和其他法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_62dfd32adbe0_35 (e : Evidence) :
    review check_62dfd32adbe0_35 e = .refer ↔ directs check_62dfd32adbe0_35 e :=
  refer_iff check_62dfd32adbe0_35 e
example : tests check_62dfd32adbe0_35 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第四十二条（节选）　违反本条例规定，法律、行政法规对法律责任已有规定的，从其规定。
责任转致核对
-/
def check_4f43aa8b1966_42 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "已有规定", .liability⟩
theorem rule_4f43aa8b1966_42 (e : Evidence) :
    review check_4f43aa8b1966_42 e = .refer ↔ directs check_4f43aa8b1966_42 e :=
  refer_iff check_4f43aa8b1966_42 e
example : tests check_4f43aa8b1966_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第三十七条（节选）　违反本条例规定，有关法律法规有法律责任规定的，从其规定。
责任转致核对
-/
def check_11f5a6be7026_37 : Rule := ⟨"违反本条例规定，", "有关法律法规", "有法律责任规定", .liability⟩
theorem rule_11f5a6be7026_37 (e : Evidence) :
    review check_11f5a6be7026_37 e = .refer ↔ directs check_11f5a6be7026_37 e :=
  refer_iff check_11f5a6be7026_37 e
example : tests check_11f5a6be7026_37 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第四十九条（节选）　违反本条例规定，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_1afa8a0a96d5_49 : Rule := ⟨"违反本条例规定，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_1afa8a0a96d5_49 (e : Evidence) :
    review check_1afa8a0a96d5_49 e = .refer ↔ directs check_1afa8a0a96d5_49 e :=
  refer_iff check_1afa8a0a96d5_49 e
example : tests check_1afa8a0a96d5_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省汾河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83
原文节选
第四十五条（节选）　违反本条例规定，法律、行政法规对法律责任已有具体规定的，从其规定。
责任转致核对
-/
def check_900383ee45fc_45 : Rule := ⟨"违反本条例规定，", "法律、行政法规对法律责任", "已有具体规定", .liability⟩
theorem rule_900383ee45fc_45 (e : Evidence) :
    review check_900383ee45fc_45 e = .refer ↔ directs check_900383ee45fc_45 e :=
  refer_iff check_900383ee45fc_45 e
example : tests check_900383ee45fc_45 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第四十七条（节选）　违反本条例规定，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_3b529a425401_47 : Rule := ⟨"违反本条例规定，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_3b529a425401_47 (e : Evidence) :
    review check_3b529a425401_47 e = .refer ↔ directs check_3b529a425401_47 e :=
  refer_iff check_3b529a425401_47 e
example : tests check_3b529a425401_47 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《山西省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d
原文节选
第三十一条（节选）　违反本条例规定，有关法律、行政法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_53e5fc70fc1e_31 : Rule := ⟨"违反本条例规定，", "有关法律、行政法规", "已有处罚规定", .penalty⟩
theorem rule_53e5fc70fc1e_31 (e : Evidence) :
    review check_53e5fc70fc1e_31 e = .refer ↔ directs check_53e5fc70fc1e_31 e :=
  refer_iff check_53e5fc70fc1e_31 e
example : tests check_53e5fc70fc1e_31 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
