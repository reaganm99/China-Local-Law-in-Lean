import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第五十二条（节选）　法律、行政法规对乡镇和街道综合行政执法工作另有规定的，从其规定。
另有规定转致核对
-/
def check_d04c90d55be5_52 : Rule := ⟨"", "法律、行政法规对乡镇和街道综合行政执法工作", "另有规定", .alternative⟩
theorem rule_d04c90d55be5_52 (e : Evidence) :
    review check_d04c90d55be5_52 e = .refer ↔ directs check_d04c90d55be5_52 e :=
  refer_iff check_d04c90d55be5_52 e
example : tests check_d04c90d55be5_52 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade5628c623a
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已规定处罚的，从其规定。
处罚转致核对
-/
def check_e3d8dc5376ba_49 : Rule := ⟨"违反本条例规定的行为，", "法律、法规", "已规定处罚", .penalty⟩
theorem rule_e3d8dc5376ba_49 (e : Evidence) :
    review check_e3d8dc5376ba_49 e = .refer ↔ directs check_e3d8dc5376ba_49 e :=
  refer_iff check_e3d8dc5376ba_49 e
example : tests check_e3d8dc5376ba_49 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省公路水运工程质量和安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018f7abe3eaa
原文节选
第六十条（节选）　违反本条例的行为，法律、行政法规已规定法律责任的，从其规定；
责任转致核对
-/
def check_67bb7440d11e_60 : Rule := ⟨"违反本条例的行为，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_67bb7440d11e_60 (e : Evidence) :
    review check_67bb7440d11e_60 e = .refer ↔ directs check_67bb7440d11e_60 e :=
  refer_iff check_67bb7440d11e_60 e
example : tests check_67bb7440d11e_60 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规已规定法律责任的，从其规定。
责任转致核对
-/
def check_14a4fb4679e8_36 : Rule := ⟨"违反本条例规定，", "法律、行政法规", "已规定法律责任", .liability⟩
theorem rule_14a4fb4679e8_36 (e : Evidence) :
    review check_14a4fb4679e8_36 e = .refer ↔ directs check_14a4fb4679e8_36 e :=
  refer_iff check_14a4fb4679e8_36 e
example : tests check_14a4fb4679e8_36 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a008b3a574bd6
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、行政法规已经规定行政处罚的，从其规定。
处罚转致核对
-/
def check_308f8be9c30e_21 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经规定行政处罚", .penalty⟩
theorem rule_308f8be9c30e_21 (e : Evidence) :
    review check_308f8be9c30e_21 e = .refer ↔ directs check_308f8be9c30e_21 e :=
  refer_iff check_308f8be9c30e_21 e
example : tests check_308f8be9c30e_21 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第二条（节选）　法律、行政法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_3654ed5b08b4_2 : Rule := ⟨"", "法律、行政法规和国家", "另有规定", .alternative⟩
theorem rule_3654ed5b08b4_2 (e : Evidence) :
    review check_3654ed5b08b4_2 e = .refer ↔ directs check_3654ed5b08b4_2 e :=
  refer_iff check_3654ed5b08b4_2 e
example : tests check_3654ed5b08b4_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第三十七条（节选）　国家对金融机构风险防范与处置职责另有规定的，从其规定。
另有规定转致核对
-/
def check_3654ed5b08b4_37 : Rule := ⟨"", "国家对金融机构风险防范与处置职责", "另有规定", .alternative⟩
theorem rule_3654ed5b08b4_37 (e : Evidence) :
    review check_3654ed5b08b4_37 e = .refer ↔ directs check_3654ed5b08b4_37 e :=
  refer_iff check_3654ed5b08b4_37 e
example : tests check_3654ed5b08b4_37 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第三条（节选）　地震灾害和洪水引发的崩塌、滑坡、泥石流的防治，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_2d8205710ad5_3 : Rule := ⟨"地震灾害和洪水引发的崩塌、滑坡、泥石流的防治，", "法律、法规", "另有规定", .alternative⟩
theorem rule_2d8205710ad5_3 (e : Evidence) :
    review check_2d8205710ad5_3 e = .refer ↔ directs check_2d8205710ad5_3 e :=
  refer_iff check_2d8205710ad5_3 e
example : tests check_2d8205710ad5_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_38d11e89674b_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_38d11e89674b_43 (e : Evidence) :
    review check_38d11e89674b_43 e = .refer ↔ directs check_38d11e89674b_43 e :=
  refer_iff check_38d11e89674b_43 e
example : tests check_38d11e89674b_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第五十七条（节选）　法律、法规对责任追究已有规定的，从其规定。
已有规定转致核对
-/
def check_7e9aa5386f95_57 : Rule := ⟨"", "法律、法规对责任追究", "已有规定", .existing⟩
theorem rule_7e9aa5386f95_57 (e : Evidence) :
    review check_7e9aa5386f95_57 e = .refer ↔ directs check_7e9aa5386f95_57 e :=
  refer_iff check_7e9aa5386f95_57 e
example : tests check_7e9aa5386f95_57 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第七十五条（节选）　违反本条例，法律、行政法规有规定的，从其规定。
已有规定转致核对
-/
def check_919056f00d1e_75 : Rule := ⟨"违反本条例，", "法律、行政法规", "有规定", .existing⟩
theorem rule_919056f00d1e_75 (e : Evidence) :
    review check_919056f00d1e_75 e = .refer ↔ directs check_919056f00d1e_75 e :=
  refer_iff check_919056f00d1e_75 e
example : tests check_919056f00d1e_75 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二条（节选）　法律、行政法规和国务院决定另有规定的，从其规定。
另有规定转致核对
-/
def check_ba6f621dd53e_2 : Rule := ⟨"", "法律、行政法规和国务院决定", "另有规定", .alternative⟩
theorem rule_ba6f621dd53e_2 (e : Evidence) :
    review check_ba6f621dd53e_2 e = .refer ↔ directs check_ba6f621dd53e_2 e :=
  refer_iff check_ba6f621dd53e_2 e
example : tests check_ba6f621dd53e_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第三十九条（节选）　公共机构建筑节能工作，法律法规另有规定的，从其规定。
另有规定转致核对
-/
def check_c31abd5f85ef_39 : Rule := ⟨"公共机构建筑节能工作，", "法律法规", "另有规定", .alternative⟩
theorem rule_c31abd5f85ef_39 (e : Evidence) :
    review check_c31abd5f85ef_39 e = .refer ↔ directs check_c31abd5f85ef_39 e :=
  refer_iff check_c31abd5f85ef_39 e
example : tests check_c31abd5f85ef_39 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已经规定法律责任的，从其规定。
责任转致核对
-/
def check_09d8848d4898_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规", "已经规定法律责任", .liability⟩
theorem rule_09d8848d4898_33 (e : Evidence) :
    review check_09d8848d4898_33 e = .refer ↔ directs check_09d8848d4898_33 e :=
  refer_iff check_09d8848d4898_33 e
example : tests check_09d8848d4898_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第二条（节选）　红色资源中涉及的有关文物、档案、烈士纪念设施、历史建筑和非物质文化遗产等，法律、法规已有规定的，从其规定。
已有规定转致核对
-/
def check_72d025b3457e_2 : Rule := ⟨"红色资源中涉及的有关文物、档案、烈士纪念设施、历史建筑和非物质文化遗产等，", "法律、法规", "已有规定", .existing⟩
theorem rule_72d025b3457e_2 (e : Evidence) :
    review check_72d025b3457e_2 e = .refer ↔ directs check_72d025b3457e_2 e :=
  refer_iff check_72d025b3457e_2 e
example : tests check_72d025b3457e_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第三条（节选）　司法机关和实行垂直领导的行政执法机关收缴罚没和扣押财物的管理，国家另有规定的，从其规定。
另有规定转致核对
-/
def check_f01f6b2c7517_3 : Rule := ⟨"司法机关和实行垂直领导的行政执法机关收缴罚没和扣押财物的管理，", "国家", "另有规定", .alternative⟩
theorem rule_f01f6b2c7517_3 (e : Evidence) :
    review check_f01f6b2c7517_3 e = .refer ↔ directs check_f01f6b2c7517_3 e :=
  refer_iff check_f01f6b2c7517_3 e
example : tests check_f01f6b2c7517_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
