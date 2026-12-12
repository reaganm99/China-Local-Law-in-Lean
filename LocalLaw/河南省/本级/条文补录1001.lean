import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7c9c807c1a6a_39 : Rule := ⟨"7c9c807c1a6a_39", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_7c9c807c1a6a_39 (x : Evidence) :
    review check_7c9c807c1a6a_39 x = .follow ↔ supported check_7c9c807c1a6a_39 x :=
  supported_iff check_7c9c807c1a6a_39 x
example : tests check_7c9c807c1a6a_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c9c807c1a6a_42 : Rule := ⟨"7c9c807c1a6a_42", .criminal, "构成犯罪的"⟩
theorem rule_7c9c807c1a6a_42 (x : Evidence) :
    review check_7c9c807c1a6a_42 x = .criminal ↔ supported check_7c9c807c1a6a_42 x :=
  supported_iff check_7c9c807c1a6a_42 x
example : tests check_7c9c807c1a6a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第六十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_43f39eac41b4_60 : Rule := ⟨"43f39eac41b4_60", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_43f39eac41b4_60 (x : Evidence) :
    review check_43f39eac41b4_60 x = .follow ↔ supported check_43f39eac41b4_60 x :=
  supported_iff check_43f39eac41b4_60 x
example : tests check_43f39eac41b4_60 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1fe9cc259ca2_47 : Rule := ⟨"1fe9cc259ca2_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1fe9cc259ca2_47 (x : Evidence) :
    review check_1fe9cc259ca2_47 x = .follow ↔ supported check_1fe9cc259ca2_47 x :=
  supported_iff check_1fe9cc259ca2_47 x
example : tests check_1fe9cc259ca2_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fe9cc259ca2_48 : Rule := ⟨"1fe9cc259ca2_48", .criminal, "构成犯罪的"⟩
theorem rule_1fe9cc259ca2_48 (x : Evidence) :
    review check_1fe9cc259ca2_48 x = .criminal ↔ supported check_1fe9cc259ca2_48 x :=
  supported_iff check_1fe9cc259ca2_48 x
example : tests check_1fe9cc259ca2_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5f8b6588fa94_71 : Rule := ⟨"5f8b6588fa94_71", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_5f8b6588fa94_71 (x : Evidence) :
    review check_5f8b6588fa94_71 x = .follow ↔ supported check_5f8b6588fa94_71 x :=
  supported_iff check_5f8b6588fa94_71 x
example : tests check_5f8b6588fa94_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f8b6588fa94_74 : Rule := ⟨"5f8b6588fa94_74", .criminal, "构成犯罪的"⟩
theorem rule_5f8b6588fa94_74 (x : Evidence) :
    review check_5f8b6588fa94_74 x = .criminal ↔ supported check_5f8b6588fa94_74 x :=
  supported_iff check_5f8b6588fa94_74 x
example : tests check_5f8b6588fa94_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f8b6588fa94_75 : Rule := ⟨"5f8b6588fa94_75", .criminal, "构成犯罪的"⟩
theorem rule_5f8b6588fa94_75 (x : Evidence) :
    review check_5f8b6588fa94_75 x = .criminal ↔ supported check_5f8b6588fa94_75 x :=
  supported_iff check_5f8b6588fa94_75 x
example : tests check_5f8b6588fa94_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第七十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f8b6588fa94_76 : Rule := ⟨"5f8b6588fa94_76", .criminal, "构成犯罪的"⟩
theorem rule_5f8b6588fa94_76 (x : Evidence) :
    review check_5f8b6588fa94_76 x = .criminal ↔ supported check_5f8b6588fa94_76 x :=
  supported_iff check_5f8b6588fa94_76 x
example : tests check_5f8b6588fa94_76 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5bf98457382_28 : Rule := ⟨"c5bf98457382_28", .criminal, "构成犯罪的"⟩
theorem rule_c5bf98457382_28 (x : Evidence) :
    review check_c5bf98457382_28 x = .criminal ↔ supported check_c5bf98457382_28 x :=
  supported_iff check_c5bf98457382_28 x
example : tests check_c5bf98457382_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c5bf98457382_29 : Rule := ⟨"c5bf98457382_29", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c5bf98457382_29 (x : Evidence) :
    review check_c5bf98457382_29 x = .follow ↔ supported check_c5bf98457382_29 x :=
  supported_iff check_c5bf98457382_29 x
example : tests check_c5bf98457382_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_9d14d090eaf7_34 : Rule := ⟨"9d14d090eaf7_34", .regulations, "违反本条例规定的行为，法律、法规有处罚规定的"⟩
theorem rule_9d14d090eaf7_34 (x : Evidence) :
    review check_9d14d090eaf7_34 x = .follow ↔ supported check_9d14d090eaf7_34 x :=
  supported_iff check_9d14d090eaf7_34 x
example : tests check_9d14d090eaf7_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b58a1ca4ad30_39 : Rule := ⟨"b58a1ca4ad30_39", .criminal, "构成犯罪的"⟩
theorem rule_b58a1ca4ad30_39 (x : Evidence) :
    review check_b58a1ca4ad30_39 x = .criminal ↔ supported check_b58a1ca4ad30_39 x :=
  supported_iff check_b58a1ca4ad30_39 x
example : tests check_b58a1ca4ad30_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_60274f72c4ac_45 : Rule := ⟨"60274f72c4ac_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_60274f72c4ac_45 (x : Evidence) :
    review check_60274f72c4ac_45 x = .follow ↔ supported check_60274f72c4ac_45 x :=
  supported_iff check_60274f72c4ac_45 x
example : tests check_60274f72c4ac_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975ddbe25a7154
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d38401746cb_28 : Rule := ⟨"8d38401746cb_28", .criminal, "构成犯罪的"⟩
theorem rule_8d38401746cb_28 (x : Evidence) :
    review check_8d38401746cb_28 x = .criminal ↔ supported check_8d38401746cb_28 x :=
  supported_iff check_8d38401746cb_28 x
example : tests check_8d38401746cb_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第四十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_eeb93629a5ec_48 : Rule := ⟨"eeb93629a5ec_48", .regulations, "法律、法规另有规定的"⟩
theorem rule_eeb93629a5ec_48 (x : Evidence) :
    review check_eeb93629a5ec_48 x = .follow ↔ supported check_eeb93629a5ec_48 x :=
  supported_iff check_eeb93629a5ec_48 x
example : tests check_eeb93629a5ec_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第七十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f58f26040028_75 : Rule := ⟨"f58f26040028_75", .regulations, "法律、法规另有规定的"⟩
theorem rule_f58f26040028_75 (x : Evidence) :
    review check_f58f26040028_75 x = .follow ↔ supported check_f58f26040028_75 x :=
  supported_iff check_f58f26040028_75 x
example : tests check_f58f26040028_75 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36cc2c82e290_38 : Rule := ⟨"36cc2c82e290_38", .criminal, "构成犯罪的"⟩
theorem rule_36cc2c82e290_38 (x : Evidence) :
    review check_36cc2c82e290_38 x = .criminal ↔ supported check_36cc2c82e290_38 x :=
  supported_iff check_36cc2c82e290_38 x
example : tests check_36cc2c82e290_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36cc2c82e290_39 : Rule := ⟨"36cc2c82e290_39", .criminal, "构成犯罪的"⟩
theorem rule_36cc2c82e290_39 (x : Evidence) :
    review check_36cc2c82e290_39 x = .criminal ↔ supported check_36cc2c82e290_39 x :=
  supported_iff check_36cc2c82e290_39 x
example : tests check_36cc2c82e290_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8163d08f6
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0fc8ef0cdff_35 : Rule := ⟨"f0fc8ef0cdff_35", .criminal, "构成犯罪的"⟩
theorem rule_f0fc8ef0cdff_35 (x : Evidence) :
    review check_f0fc8ef0cdff_35 x = .criminal ↔ supported check_f0fc8ef0cdff_35 x :=
  supported_iff check_f0fc8ef0cdff_35 x
example : tests check_f0fc8ef0cdff_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第九十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_691b26ad3739_94 : Rule := ⟨"691b26ad3739_94", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_691b26ad3739_94 (x : Evidence) :
    review check_691b26ad3739_94 x = .follow ↔ supported check_691b26ad3739_94 x :=
  supported_iff check_691b26ad3739_94 x
example : tests check_691b26ad3739_94 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_df76a975640b_48 : Rule := ⟨"df76a975640b_48", .criminal, "构成犯罪的"⟩
theorem rule_df76a975640b_48 (x : Evidence) :
    review check_df76a975640b_48 x = .criminal ↔ supported check_df76a975640b_48 x :=
  supported_iff check_df76a975640b_48 x
example : tests check_df76a975640b_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4568346432a9_54 : Rule := ⟨"4568346432a9_54", .criminal, "构成犯罪的"⟩
theorem rule_4568346432a9_54 (x : Evidence) :
    review check_4568346432a9_54 x = .criminal ↔ supported check_4568346432a9_54 x :=
  supported_iff check_4568346432a9_54 x
example : tests check_4568346432a9_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_257d9f1ff3e6_56 : Rule := ⟨"257d9f1ff3e6_56", .criminal, "构成犯罪的"⟩
theorem rule_257d9f1ff3e6_56 (x : Evidence) :
    review check_257d9f1ff3e6_56 x = .criminal ↔ supported check_257d9f1ff3e6_56 x :=
  supported_iff check_257d9f1ff3e6_56 x
example : tests check_257d9f1ff3e6_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_257d9f1ff3e6_61 : Rule := ⟨"257d9f1ff3e6_61", .criminal, "构成犯罪的"⟩
theorem rule_257d9f1ff3e6_61 (x : Evidence) :
    review check_257d9f1ff3e6_61 x = .criminal ↔ supported check_257d9f1ff3e6_61 x :=
  supported_iff check_257d9f1ff3e6_61 x
example : tests check_257d9f1ff3e6_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c61d383ebe2d_43 : Rule := ⟨"c61d383ebe2d_43", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c61d383ebe2d_43 (x : Evidence) :
    review check_c61d383ebe2d_43 x = .follow ↔ supported check_c61d383ebe2d_43 x :=
  supported_iff check_c61d383ebe2d_43 x
example : tests check_c61d383ebe2d_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_79443357d75e_34 : Rule := ⟨"79443357d75e_34", .criminal, "构成犯罪的"⟩
theorem rule_79443357d75e_34 (x : Evidence) :
    review check_79443357d75e_34 x = .criminal ↔ supported check_79443357d75e_34 x :=
  supported_iff check_79443357d75e_34 x
example : tests check_79443357d75e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87e005b3f4a7_40 : Rule := ⟨"87e005b3f4a7_40", .criminal, "构成犯罪的"⟩
theorem rule_87e005b3f4a7_40 (x : Evidence) :
    review check_87e005b3f4a7_40 x = .criminal ↔ supported check_87e005b3f4a7_40 x :=
  supported_iff check_87e005b3f4a7_40 x
example : tests check_87e005b3f4a7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87e005b3f4a7_41 : Rule := ⟨"87e005b3f4a7_41", .criminal, "构成犯罪的"⟩
theorem rule_87e005b3f4a7_41 (x : Evidence) :
    review check_87e005b3f4a7_41 x = .criminal ↔ supported check_87e005b3f4a7_41 x :=
  supported_iff check_87e005b3f4a7_41 x
example : tests check_87e005b3f4a7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87e005b3f4a7_45 : Rule := ⟨"87e005b3f4a7_45", .criminal, "构成犯罪的"⟩
theorem rule_87e005b3f4a7_45 (x : Evidence) :
    review check_87e005b3f4a7_45 x = .criminal ↔ supported check_87e005b3f4a7_45 x :=
  supported_iff check_87e005b3f4a7_45 x
example : tests check_87e005b3f4a7_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_396681e8ad0c_37 : Rule := ⟨"396681e8ad0c_37", .criminal, "构成犯罪的"⟩
theorem rule_396681e8ad0c_37 (x : Evidence) :
    review check_396681e8ad0c_37 x = .criminal ↔ supported check_396681e8ad0c_37 x :=
  supported_iff check_396681e8ad0c_37 x
example : tests check_396681e8ad0c_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b66457cdcfc8_56 : Rule := ⟨"b66457cdcfc8_56", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b66457cdcfc8_56 (x : Evidence) :
    review check_b66457cdcfc8_56 x = .follow ↔ supported check_b66457cdcfc8_56 x :=
  supported_iff check_b66457cdcfc8_56 x
example : tests check_b66457cdcfc8_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规另有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_23b4da955db5_35 : Rule := ⟨"23b4da955db5_35", .administrative, "违反本条例规定的行为，法律、行政法规另有法律责任规定的"⟩
theorem rule_23b4da955db5_35 (x : Evidence) :
    review check_23b4da955db5_35 x = .follow ↔ supported check_23b4da955db5_35 x :=
  supported_iff check_23b4da955db5_35 x
example : tests check_23b4da955db5_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23b4da955db5_37 : Rule := ⟨"23b4da955db5_37", .criminal, "构成犯罪的"⟩
theorem rule_23b4da955db5_37 (x : Evidence) :
    review check_23b4da955db5_37 x = .criminal ↔ supported check_23b4da955db5_37 x :=
  supported_iff check_23b4da955db5_37 x
example : tests check_23b4da955db5_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23b4da955db5_38 : Rule := ⟨"23b4da955db5_38", .criminal, "构成犯罪的"⟩
theorem rule_23b4da955db5_38 (x : Evidence) :
    review check_23b4da955db5_38 x = .criminal ↔ supported check_23b4da955db5_38 x :=
  supported_iff check_23b4da955db5_38 x
example : tests check_23b4da955db5_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23b4da955db5_39 : Rule := ⟨"23b4da955db5_39", .criminal, "构成犯罪的"⟩
theorem rule_23b4da955db5_39 (x : Evidence) :
    review check_23b4da955db5_39 x = .criminal ↔ supported check_23b4da955db5_39 x :=
  supported_iff check_23b4da955db5_39 x
example : tests check_23b4da955db5_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c7ad6bbc85f_77 : Rule := ⟨"6c7ad6bbc85f_77", .criminal, "构成犯罪的"⟩
theorem rule_6c7ad6bbc85f_77 (x : Evidence) :
    review check_6c7ad6bbc85f_77 x = .criminal ↔ supported check_6c7ad6bbc85f_77 x :=
  supported_iff check_6c7ad6bbc85f_77 x
example : tests check_6c7ad6bbc85f_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第八十五条（节选）　违反本条例规定的其他行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6c7ad6bbc85f_85 : Rule := ⟨"6c7ad6bbc85f_85", .administrative, "违反本条例规定的其他行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_6c7ad6bbc85f_85 (x : Evidence) :
    review check_6c7ad6bbc85f_85 x = .follow ↔ supported check_6c7ad6bbc85f_85 x :=
  supported_iff check_6c7ad6bbc85f_85 x
example : tests check_6c7ad6bbc85f_85 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第七十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_35f68b6191dd_77 : Rule := ⟨"35f68b6191dd_77", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_35f68b6191dd_77 (x : Evidence) :
    review check_35f68b6191dd_77 x = .follow ↔ supported check_35f68b6191dd_77 x :=
  supported_iff check_35f68b6191dd_77 x
example : tests check_35f68b6191dd_77 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8de74ae6bae2_41 : Rule := ⟨"8de74ae6bae2_41", .criminal, "构成犯罪的"⟩
theorem rule_8de74ae6bae2_41 (x : Evidence) :
    review check_8de74ae6bae2_41 x = .criminal ↔ supported check_8de74ae6bae2_41 x :=
  supported_iff check_8de74ae6bae2_41 x
example : tests check_8de74ae6bae2_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第四十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8de74ae6bae2_43 : Rule := ⟨"8de74ae6bae2_43", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_8de74ae6bae2_43 (x : Evidence) :
    review check_8de74ae6bae2_43 x = .follow ↔ supported check_8de74ae6bae2_43 x :=
  supported_iff check_8de74ae6bae2_43 x
example : tests check_8de74ae6bae2_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规有行政处罚规定的，从其规定。
法律法规转致
-/
def check_9104310cc12f_51 : Rule := ⟨"9104310cc12f_51", .regulations, "违反本条例规定的行为，法律、法规有行政处罚规定的"⟩
theorem rule_9104310cc12f_51 (x : Evidence) :
    review check_9104310cc12f_51 x = .follow ↔ supported check_9104310cc12f_51 x :=
  supported_iff check_9104310cc12f_51 x
example : tests check_9104310cc12f_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9104310cc12f_52 : Rule := ⟨"9104310cc12f_52", .criminal, "构成犯罪的"⟩
theorem rule_9104310cc12f_52 (x : Evidence) :
    review check_9104310cc12f_52 x = .criminal ↔ supported check_9104310cc12f_52 x :=
  supported_iff check_9104310cc12f_52 x
example : tests check_9104310cc12f_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9104310cc12f_56 : Rule := ⟨"9104310cc12f_56", .criminal, "构成犯罪的"⟩
theorem rule_9104310cc12f_56 (x : Evidence) :
    review check_9104310cc12f_56 x = .criminal ↔ supported check_9104310cc12f_56 x :=
  supported_iff check_9104310cc12f_56 x
example : tests check_9104310cc12f_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7d6005b5c16f_51 : Rule := ⟨"7d6005b5c16f_51", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_7d6005b5c16f_51 (x : Evidence) :
    review check_7d6005b5c16f_51 x = .follow ↔ supported check_7d6005b5c16f_51 x :=
  supported_iff check_7d6005b5c16f_51 x
example : tests check_7d6005b5c16f_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_10eb2a81027e_49 : Rule := ⟨"10eb2a81027e_49", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_10eb2a81027e_49 (x : Evidence) :
    review check_10eb2a81027e_49 x = .follow ↔ supported check_10eb2a81027e_49 x :=
  supported_iff check_10eb2a81027e_49 x
example : tests check_10eb2a81027e_49 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10eb2a81027e_50 : Rule := ⟨"10eb2a81027e_50", .criminal, "构成犯罪的"⟩
theorem rule_10eb2a81027e_50 (x : Evidence) :
    review check_10eb2a81027e_50 x = .criminal ↔ supported check_10eb2a81027e_50 x :=
  supported_iff check_10eb2a81027e_50 x
example : tests check_10eb2a81027e_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10eb2a81027e_51 : Rule := ⟨"10eb2a81027e_51", .criminal, "构成犯罪的"⟩
theorem rule_10eb2a81027e_51 (x : Evidence) :
    review check_10eb2a81027e_51 x = .criminal ↔ supported check_10eb2a81027e_51 x :=
  supported_iff check_10eb2a81027e_51 x
example : tests check_10eb2a81027e_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840a4e10026
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_693524add130_25 : Rule := ⟨"693524add130_25", .criminal, "构成犯罪的"⟩
theorem rule_693524add130_25 (x : Evidence) :
    review check_693524add130_25 x = .criminal ↔ supported check_693524add130_25 x :=
  supported_iff check_693524add130_25 x
example : tests check_693524add130_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_724feb0f9d73_46 : Rule := ⟨"724feb0f9d73_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_724feb0f9d73_46 (x : Evidence) :
    review check_724feb0f9d73_46 x = .follow ↔ supported check_724feb0f9d73_46 x :=
  supported_iff check_724feb0f9d73_46 x
example : tests check_724feb0f9d73_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省医学科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919324c1be1af2
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_724feb0f9d73_47 : Rule := ⟨"724feb0f9d73_47", .criminal, "构成犯罪的"⟩
theorem rule_724feb0f9d73_47 (x : Evidence) :
    review check_724feb0f9d73_47 x = .criminal ↔ supported check_724feb0f9d73_47 x :=
  supported_iff check_724feb0f9d73_47 x
example : tests check_724feb0f9d73_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第六十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8c4887704ab6_60 : Rule := ⟨"8c4887704ab6_60", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8c4887704ab6_60 (x : Evidence) :
    review check_8c4887704ab6_60 x = .follow ↔ supported check_8c4887704ab6_60 x :=
  supported_iff check_8c4887704ab6_60 x
example : tests check_8c4887704ab6_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850cf2e108e
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_053fc9e6f8cb_26 : Rule := ⟨"053fc9e6f8cb_26", .criminal, "构成犯罪的"⟩
theorem rule_053fc9e6f8cb_26 (x : Evidence) :
    review check_053fc9e6f8cb_26 x = .criminal ↔ supported check_053fc9e6f8cb_26 x :=
  supported_iff check_053fc9e6f8cb_26 x
example : tests check_053fc9e6f8cb_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f887d66067d_38 : Rule := ⟨"3f887d66067d_38", .criminal, "构成犯罪的"⟩
theorem rule_3f887d66067d_38 (x : Evidence) :
    review check_3f887d66067d_38 x = .criminal ↔ supported check_3f887d66067d_38 x :=
  supported_iff check_3f887d66067d_38 x
example : tests check_3f887d66067d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f887d66067d_42 : Rule := ⟨"3f887d66067d_42", .criminal, "构成犯罪的"⟩
theorem rule_3f887d66067d_42 (x : Evidence) :
    review check_3f887d66067d_42 x = .criminal ↔ supported check_3f887d66067d_42 x :=
  supported_iff check_3f887d66067d_42 x
example : tests check_3f887d66067d_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dbcb42a5546b_28 : Rule := ⟨"dbcb42a5546b_28", .criminal, "构成犯罪的"⟩
theorem rule_dbcb42a5546b_28 (x : Evidence) :
    review check_dbcb42a5546b_28 x = .criminal ↔ supported check_dbcb42a5546b_28 x :=
  supported_iff check_dbcb42a5546b_28 x
example : tests check_dbcb42a5546b_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第二十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d8803f276de1_21 : Rule := ⟨"d8803f276de1_21", .regulations, "法律、法规另有规定的"⟩
theorem rule_d8803f276de1_21 (x : Evidence) :
    review check_d8803f276de1_21 x = .follow ↔ supported check_d8803f276de1_21 x :=
  supported_iff check_d8803f276de1_21 x
example : tests check_d8803f276de1_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8803f276de1_37 : Rule := ⟨"d8803f276de1_37", .criminal, "构成犯罪的"⟩
theorem rule_d8803f276de1_37 (x : Evidence) :
    review check_d8803f276de1_37 x = .criminal ↔ supported check_d8803f276de1_37 x :=
  supported_iff check_d8803f276de1_37 x
example : tests check_d8803f276de1_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第六十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_044d9136fc0b_62 : Rule := ⟨"044d9136fc0b_62", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_044d9136fc0b_62 (x : Evidence) :
    review check_044d9136fc0b_62 x = .follow ↔ supported check_044d9136fc0b_62 x :=
  supported_iff check_044d9136fc0b_62 x
example : tests check_044d9136fc0b_62 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_044d9136fc0b_63 : Rule := ⟨"044d9136fc0b_63", .criminal, "构成犯罪的"⟩
theorem rule_044d9136fc0b_63 (x : Evidence) :
    review check_044d9136fc0b_63 x = .criminal ↔ supported check_044d9136fc0b_63 x :=
  supported_iff check_044d9136fc0b_63 x
example : tests check_044d9136fc0b_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da4667a964d0_30 : Rule := ⟨"da4667a964d0_30", .criminal, "构成犯罪的"⟩
theorem rule_da4667a964d0_30 (x : Evidence) :
    review check_da4667a964d0_30 x = .criminal ↔ supported check_da4667a964d0_30 x :=
  supported_iff check_da4667a964d0_30 x
example : tests check_da4667a964d0_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da4667a964d0_31 : Rule := ⟨"da4667a964d0_31", .criminal, "构成犯罪的"⟩
theorem rule_da4667a964d0_31 (x : Evidence) :
    review check_da4667a964d0_31 x = .criminal ↔ supported check_da4667a964d0_31 x :=
  supported_iff check_da4667a964d0_31 x
example : tests check_da4667a964d0_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da4667a964d0_32 : Rule := ⟨"da4667a964d0_32", .criminal, "构成犯罪的"⟩
theorem rule_da4667a964d0_32 (x : Evidence) :
    review check_da4667a964d0_32 x = .criminal ↔ supported check_da4667a964d0_32 x :=
  supported_iff check_da4667a964d0_32 x
example : tests check_da4667a964d0_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e299141fd178_62 : Rule := ⟨"e299141fd178_62", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e299141fd178_62 (x : Evidence) :
    review check_e299141fd178_62 x = .follow ↔ supported check_e299141fd178_62 x :=
  supported_iff check_e299141fd178_62 x
example : tests check_e299141fd178_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第五十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_169e13b00238_52 : Rule := ⟨"169e13b00238_52", .criminal, "构成犯罪的"⟩
theorem rule_169e13b00238_52 (x : Evidence) :
    review check_169e13b00238_52 x = .criminal ↔ supported check_169e13b00238_52 x :=
  supported_iff check_169e13b00238_52 x
example : tests check_169e13b00238_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3cca5c803ff5_48 : Rule := ⟨"3cca5c803ff5_48", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_3cca5c803ff5_48 (x : Evidence) :
    review check_3cca5c803ff5_48 x = .follow ↔ supported check_3cca5c803ff5_48 x :=
  supported_iff check_3cca5c803ff5_48 x
example : tests check_3cca5c803ff5_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f35c2731f1ab_32 : Rule := ⟨"f35c2731f1ab_32", .criminal, "构成犯罪的"⟩
theorem rule_f35c2731f1ab_32 (x : Evidence) :
    review check_f35c2731f1ab_32 x = .criminal ↔ supported check_f35c2731f1ab_32 x :=
  supported_iff check_f35c2731f1ab_32 x
example : tests check_f35c2731f1ab_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f35c2731f1ab_33 : Rule := ⟨"f35c2731f1ab_33", .criminal, "构成犯罪的"⟩
theorem rule_f35c2731f1ab_33 (x : Evidence) :
    review check_f35c2731f1ab_33 x = .criminal ↔ supported check_f35c2731f1ab_33 x :=
  supported_iff check_f35c2731f1ab_33 x
example : tests check_f35c2731f1ab_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第七十一条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d03b0556b916_71 : Rule := ⟨"d03b0556b916_71", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_d03b0556b916_71 (x : Evidence) :
    review check_d03b0556b916_71 x = .follow ↔ supported check_d03b0556b916_71 x :=
  supported_iff check_d03b0556b916_71 x
example : tests check_d03b0556b916_71 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d03b0556b916_72 : Rule := ⟨"d03b0556b916_72", .criminal, "构成犯罪的"⟩
theorem rule_d03b0556b916_72 (x : Evidence) :
    review check_d03b0556b916_72 x = .criminal ↔ supported check_d03b0556b916_72 x :=
  supported_iff check_d03b0556b916_72 x
example : tests check_d03b0556b916_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第七十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_770015c23e98_78 : Rule := ⟨"770015c23e98_78", .criminal, "构成犯罪的"⟩
theorem rule_770015c23e98_78 (x : Evidence) :
    review check_770015c23e98_78 x = .criminal ↔ supported check_770015c23e98_78 x :=
  supported_iff check_770015c23e98_78 x
example : tests check_770015c23e98_78 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7cb307de9bd4_36 : Rule := ⟨"7cb307de9bd4_36", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_7cb307de9bd4_36 (x : Evidence) :
    review check_7cb307de9bd4_36 x = .follow ↔ supported check_7cb307de9bd4_36 x :=
  supported_iff check_7cb307de9bd4_36 x
example : tests check_7cb307de9bd4_36 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944e3471db145f
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cb307de9bd4_41 : Rule := ⟨"7cb307de9bd4_41", .criminal, "构成犯罪的"⟩
theorem rule_7cb307de9bd4_41 (x : Evidence) :
    review check_7cb307de9bd4_41 x = .criminal ↔ supported check_7cb307de9bd4_41 x :=
  supported_iff check_7cb307de9bd4_41 x
example : tests check_7cb307de9bd4_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_76fb7f13717f_34 : Rule := ⟨"76fb7f13717f_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_76fb7f13717f_34 (x : Evidence) :
    review check_76fb7f13717f_34 x = .follow ↔ supported check_76fb7f13717f_34 x :=
  supported_iff check_76fb7f13717f_34 x
example : tests check_76fb7f13717f_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8ac7202f8442_60 : Rule := ⟨"8ac7202f8442_60", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8ac7202f8442_60 (x : Evidence) :
    review check_8ac7202f8442_60 x = .follow ↔ supported check_8ac7202f8442_60 x :=
  supported_iff check_8ac7202f8442_60 x
example : tests check_8ac7202f8442_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ac7202f8442_67 : Rule := ⟨"8ac7202f8442_67", .criminal, "构成犯罪的"⟩
theorem rule_8ac7202f8442_67 (x : Evidence) :
    review check_8ac7202f8442_67 x = .criminal ↔ supported check_8ac7202f8442_67 x :=
  supported_iff check_8ac7202f8442_67 x
example : tests check_8ac7202f8442_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f5560a58513_64 : Rule := ⟨"4f5560a58513_64", .criminal, "构成犯罪的"⟩
theorem rule_4f5560a58513_64 (x : Evidence) :
    review check_4f5560a58513_64 x = .criminal ↔ supported check_4f5560a58513_64 x :=
  supported_iff check_4f5560a58513_64 x
example : tests check_4f5560a58513_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40d2b33f9872_36 : Rule := ⟨"40d2b33f9872_36", .criminal, "构成犯罪的"⟩
theorem rule_40d2b33f9872_36 (x : Evidence) :
    review check_40d2b33f9872_36 x = .criminal ↔ supported check_40d2b33f9872_36 x :=
  supported_iff check_40d2b33f9872_36 x
example : tests check_40d2b33f9872_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bf93abd00e6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d12e171e09d9_31 : Rule := ⟨"d12e171e09d9_31", .criminal, "构成犯罪的"⟩
theorem rule_d12e171e09d9_31 (x : Evidence) :
    review check_d12e171e09d9_31 x = .criminal ↔ supported check_d12e171e09d9_31 x :=
  supported_iff check_d12e171e09d9_31 x
example : tests check_d12e171e09d9_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5091be56a5d
原文节选
第三十九条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0534e4eb8b9b_39 : Rule := ⟨"0534e4eb8b9b_39", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0534e4eb8b9b_39 (x : Evidence) :
    review check_0534e4eb8b9b_39 x = .follow ↔ supported check_0534e4eb8b9b_39 x :=
  supported_iff check_0534e4eb8b9b_39 x
example : tests check_0534e4eb8b9b_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283913c5788b
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ff30bc3e53e_24 : Rule := ⟨"2ff30bc3e53e_24", .criminal, "构成犯罪的"⟩
theorem rule_2ff30bc3e53e_24 (x : Evidence) :
    review check_2ff30bc3e53e_24 x = .criminal ↔ supported check_2ff30bc3e53e_24 x :=
  supported_iff check_2ff30bc3e53e_24 x
example : tests check_2ff30bc3e53e_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第六十五条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c587b7d92cc5_65 : Rule := ⟨"c587b7d92cc5_65", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c587b7d92cc5_65 (x : Evidence) :
    review check_c587b7d92cc5_65 x = .follow ↔ supported check_c587b7d92cc5_65 x :=
  supported_iff check_c587b7d92cc5_65 x
example : tests check_c587b7d92cc5_65 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c587b7d92cc5_67 : Rule := ⟨"c587b7d92cc5_67", .criminal, "构成犯罪的"⟩
theorem rule_c587b7d92cc5_67 (x : Evidence) :
    review check_c587b7d92cc5_67 x = .criminal ↔ supported check_c587b7d92cc5_67 x :=
  supported_iff check_c587b7d92cc5_67 x
example : tests check_c587b7d92cc5_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c587b7d92cc5_71 : Rule := ⟨"c587b7d92cc5_71", .criminal, "构成犯罪的"⟩
theorem rule_c587b7d92cc5_71 (x : Evidence) :
    review check_c587b7d92cc5_71 x = .criminal ↔ supported check_c587b7d92cc5_71 x :=
  supported_iff check_c587b7d92cc5_71 x
example : tests check_c587b7d92cc5_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_cdbfca7e26ee_32 : Rule := ⟨"cdbfca7e26ee_32", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_cdbfca7e26ee_32 (x : Evidence) :
    review check_cdbfca7e26ee_32 x = .follow ↔ supported check_cdbfca7e26ee_32 x :=
  supported_iff check_cdbfca7e26ee_32 x
example : tests check_cdbfca7e26ee_32 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cdbfca7e26ee_33 : Rule := ⟨"cdbfca7e26ee_33", .criminal, "构成犯罪的"⟩
theorem rule_cdbfca7e26ee_33 (x : Evidence) :
    review check_cdbfca7e26ee_33 x = .criminal ↔ supported check_cdbfca7e26ee_33 x :=
  supported_iff check_cdbfca7e26ee_33 x
example : tests check_cdbfca7e26ee_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89606e9ec8ea_27 : Rule := ⟨"89606e9ec8ea_27", .criminal, "构成犯罪的"⟩
theorem rule_89606e9ec8ea_27 (x : Evidence) :
    review check_89606e9ec8ea_27 x = .criminal ↔ supported check_89606e9ec8ea_27 x :=
  supported_iff check_89606e9ec8ea_27 x
example : tests check_89606e9ec8ea_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b1068a9293d_31 : Rule := ⟨"4b1068a9293d_31", .criminal, "构成犯罪的"⟩
theorem rule_4b1068a9293d_31 (x : Evidence) :
    review check_4b1068a9293d_31 x = .criminal ↔ supported check_4b1068a9293d_31 x :=
  supported_iff check_4b1068a9293d_31 x
example : tests check_4b1068a9293d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25ba3f7da0ea_59 : Rule := ⟨"25ba3f7da0ea_59", .criminal, "构成犯罪的"⟩
theorem rule_25ba3f7da0ea_59 (x : Evidence) :
    review check_25ba3f7da0ea_59 x = .criminal ↔ supported check_25ba3f7da0ea_59 x :=
  supported_iff check_25ba3f7da0ea_59 x
example : tests check_25ba3f7da0ea_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e22dfacb51db_48 : Rule := ⟨"e22dfacb51db_48", .criminal, "构成犯罪的"⟩
theorem rule_e22dfacb51db_48 (x : Evidence) :
    review check_e22dfacb51db_48 x = .criminal ↔ supported check_e22dfacb51db_48 x :=
  supported_iff check_e22dfacb51db_48 x
example : tests check_e22dfacb51db_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第四十二条（节选）　违反本办法规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_2b68b592b27e_42 : Rule := ⟨"2b68b592b27e_42", .administrative, "违反本办法规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_2b68b592b27e_42 (x : Evidence) :
    review check_2b68b592b27e_42 x = .follow ↔ supported check_2b68b592b27e_42 x :=
  supported_iff check_2b68b592b27e_42 x
example : tests check_2b68b592b27e_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ecc53321c72_45 : Rule := ⟨"6ecc53321c72_45", .criminal, "构成犯罪的"⟩
theorem rule_6ecc53321c72_45 (x : Evidence) :
    review check_6ecc53321c72_45 x = .criminal ↔ supported check_6ecc53321c72_45 x :=
  supported_iff check_6ecc53321c72_45 x
example : tests check_6ecc53321c72_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e509b97f3bfb_38 : Rule := ⟨"e509b97f3bfb_38", .criminal, "构成犯罪的"⟩
theorem rule_e509b97f3bfb_38 (x : Evidence) :
    review check_e509b97f3bfb_38 x = .criminal ↔ supported check_e509b97f3bfb_38 x :=
  supported_iff check_e509b97f3bfb_38 x
example : tests check_e509b97f3bfb_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c856d295ec0_43 : Rule := ⟨"2c856d295ec0_43", .criminal, "构成犯罪的"⟩
theorem rule_2c856d295ec0_43 (x : Evidence) :
    review check_2c856d295ec0_43 x = .criminal ↔ supported check_2c856d295ec0_43 x :=
  supported_iff check_2c856d295ec0_43 x
example : tests check_2c856d295ec0_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第九十五条（节选）　违反本办法规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_4cc19201a494_95 : Rule := ⟨"4cc19201a494_95", .administrative, "违反本办法规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_4cc19201a494_95 (x : Evidence) :
    review check_4cc19201a494_95 x = .follow ↔ supported check_4cc19201a494_95 x :=
  supported_iff check_4cc19201a494_95 x
example : tests check_4cc19201a494_95 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第九十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4cc19201a494_98 : Rule := ⟨"4cc19201a494_98", .criminal, "构成犯罪的"⟩
theorem rule_4cc19201a494_98 (x : Evidence) :
    review check_4cc19201a494_98 x = .criminal ↔ supported check_4cc19201a494_98 x :=
  supported_iff check_4cc19201a494_98 x
example : tests check_4cc19201a494_98 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82a48a07c49f_57 : Rule := ⟨"82a48a07c49f_57", .criminal, "构成犯罪的"⟩
theorem rule_82a48a07c49f_57 (x : Evidence) :
    review check_82a48a07c49f_57 x = .criminal ↔ supported check_82a48a07c49f_57 x :=
  supported_iff check_82a48a07c49f_57 x
example : tests check_82a48a07c49f_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07f843d22685_49 : Rule := ⟨"07f843d22685_49", .criminal, "构成犯罪的"⟩
theorem rule_07f843d22685_49 (x : Evidence) :
    review check_07f843d22685_49 x = .criminal ↔ supported check_07f843d22685_49 x :=
  supported_iff check_07f843d22685_49 x
example : tests check_07f843d22685_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_07f843d22685_50 : Rule := ⟨"07f843d22685_50", .criminal, "构成犯罪的"⟩
theorem rule_07f843d22685_50 (x : Evidence) :
    review check_07f843d22685_50 x = .criminal ↔ supported check_07f843d22685_50 x :=
  supported_iff check_07f843d22685_50 x
example : tests check_07f843d22685_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4e74e50d9c5_53 : Rule := ⟨"c4e74e50d9c5_53", .criminal, "构成犯罪的"⟩
theorem rule_c4e74e50d9c5_53 (x : Evidence) :
    review check_c4e74e50d9c5_53 x = .criminal ↔ supported check_c4e74e50d9c5_53 x :=
  supported_iff check_c4e74e50d9c5_53 x
example : tests check_c4e74e50d9c5_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4e74e50d9c5_54 : Rule := ⟨"c4e74e50d9c5_54", .criminal, "构成犯罪的"⟩
theorem rule_c4e74e50d9c5_54 (x : Evidence) :
    review check_c4e74e50d9c5_54 x = .criminal ↔ supported check_c4e74e50d9c5_54 x :=
  supported_iff check_c4e74e50d9c5_54 x
example : tests check_c4e74e50d9c5_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7ed7c9915be5_42 : Rule := ⟨"7ed7c9915be5_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_7ed7c9915be5_42 (x : Evidence) :
    review check_7ed7c9915be5_42 x = .follow ↔ supported check_7ed7c9915be5_42 x :=
  supported_iff check_7ed7c9915be5_42 x
example : tests check_7ed7c9915be5_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ed7c9915be5_48 : Rule := ⟨"7ed7c9915be5_48", .criminal, "构成犯罪的"⟩
theorem rule_7ed7c9915be5_48 (x : Evidence) :
    review check_7ed7c9915be5_48 x = .criminal ↔ supported check_7ed7c9915be5_48 x :=
  supported_iff check_7ed7c9915be5_48 x
example : tests check_7ed7c9915be5_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8c347c7af640_52 : Rule := ⟨"8c347c7af640_52", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_8c347c7af640_52 (x : Evidence) :
    review check_8c347c7af640_52 x = .follow ↔ supported check_8c347c7af640_52 x :=
  supported_iff check_8c347c7af640_52 x
example : tests check_8c347c7af640_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_8c347c7af640_54 : Rule := ⟨"8c347c7af640_54", .criminal, "构成犯罪的"⟩
theorem rule_8c347c7af640_54 (x : Evidence) :
    review check_8c347c7af640_54 x = .criminal ↔ supported check_8c347c7af640_54 x :=
  supported_iff check_8c347c7af640_54 x
example : tests check_8c347c7af640_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_ea0cb3dc4372_55 : Rule := ⟨"ea0cb3dc4372_55", .criminal, "构成犯罪的"⟩
theorem rule_ea0cb3dc4372_55 (x : Evidence) :
    review check_ea0cb3dc4372_55 x = .criminal ↔ supported check_ea0cb3dc4372_55 x :=
  supported_iff check_ea0cb3dc4372_55 x
example : tests check_ea0cb3dc4372_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第五十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7e283fb819b8_55 : Rule := ⟨"7e283fb819b8_55", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_7e283fb819b8_55 (x : Evidence) :
    review check_7e283fb819b8_55 x = .follow ↔ supported check_7e283fb819b8_55 x :=
  supported_iff check_7e283fb819b8_55 x
example : tests check_7e283fb819b8_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7e283fb819b8_60 : Rule := ⟨"7e283fb819b8_60", .criminal, "构成犯罪的"⟩
theorem rule_7e283fb819b8_60 (x : Evidence) :
    review check_7e283fb819b8_60 x = .criminal ↔ supported check_7e283fb819b8_60 x :=
  supported_iff check_7e283fb819b8_60 x
example : tests check_7e283fb819b8_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_904001405ac8_50 : Rule := ⟨"904001405ac8_50", .criminal, "构成犯罪的"⟩
theorem rule_904001405ac8_50 (x : Evidence) :
    review check_904001405ac8_50 x = .criminal ↔ supported check_904001405ac8_50 x :=
  supported_iff check_904001405ac8_50 x
example : tests check_904001405ac8_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_904001405ac8_51 : Rule := ⟨"904001405ac8_51", .criminal, "构成犯罪的"⟩
theorem rule_904001405ac8_51 (x : Evidence) :
    review check_904001405ac8_51 x = .criminal ↔ supported check_904001405ac8_51 x :=
  supported_iff check_904001405ac8_51 x
example : tests check_904001405ac8_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1674a4dea68b_67 : Rule := ⟨"1674a4dea68b_67", .criminal, "构成犯罪的"⟩
theorem rule_1674a4dea68b_67 (x : Evidence) :
    review check_1674a4dea68b_67 x = .criminal ↔ supported check_1674a4dea68b_67 x :=
  supported_iff check_1674a4dea68b_67 x
example : tests check_1674a4dea68b_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_56719b7be624_27 : Rule := ⟨"56719b7be624_27", .criminal, "构成犯罪的"⟩
theorem rule_56719b7be624_27 (x : Evidence) :
    review check_56719b7be624_27 x = .criminal ↔ supported check_56719b7be624_27 x :=
  supported_iff check_56719b7be624_27 x
example : tests check_56719b7be624_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_84b20201eed3_45 : Rule := ⟨"84b20201eed3_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_84b20201eed3_45 (x : Evidence) :
    review check_84b20201eed3_45 x = .follow ↔ supported check_84b20201eed3_45 x :=
  supported_iff check_84b20201eed3_45 x
example : tests check_84b20201eed3_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67d22869f36d_66 : Rule := ⟨"67d22869f36d_66", .criminal, "构成犯罪的"⟩
theorem rule_67d22869f36d_66 (x : Evidence) :
    review check_67d22869f36d_66 x = .criminal ↔ supported check_67d22869f36d_66 x :=
  supported_iff check_67d22869f36d_66 x
example : tests check_67d22869f36d_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67d22869f36d_67 : Rule := ⟨"67d22869f36d_67", .criminal, "构成犯罪的"⟩
theorem rule_67d22869f36d_67 (x : Evidence) :
    review check_67d22869f36d_67 x = .criminal ↔ supported check_67d22869f36d_67 x :=
  supported_iff check_67d22869f36d_67 x
example : tests check_67d22869f36d_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d08c58887238_27 : Rule := ⟨"d08c58887238_27", .criminal, "构成犯罪的"⟩
theorem rule_d08c58887238_27 (x : Evidence) :
    review check_d08c58887238_27 x = .criminal ↔ supported check_d08c58887238_27 x :=
  supported_iff check_d08c58887238_27 x
example : tests check_d08c58887238_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d08c58887238_30 : Rule := ⟨"d08c58887238_30", .criminal, "构成犯罪的"⟩
theorem rule_d08c58887238_30 (x : Evidence) :
    review check_d08c58887238_30 x = .criminal ↔ supported check_d08c58887238_30 x :=
  supported_iff check_d08c58887238_30 x
example : tests check_d08c58887238_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53c7c4463d2e_40 : Rule := ⟨"53c7c4463d2e_40", .criminal, "构成犯罪的"⟩
theorem rule_53c7c4463d2e_40 (x : Evidence) :
    review check_53c7c4463d2e_40 x = .criminal ↔ supported check_53c7c4463d2e_40 x :=
  supported_iff check_53c7c4463d2e_40 x
example : tests check_53c7c4463d2e_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f9862573d194_13 : Rule := ⟨"f9862573d194_13", .regulations, "法律、法规另有规定的"⟩
theorem rule_f9862573d194_13 (x : Evidence) :
    review check_f9862573d194_13 x = .follow ↔ supported check_f9862573d194_13 x :=
  supported_iff check_f9862573d194_13 x
example : tests check_f9862573d194_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7fe741706a5f_35 : Rule := ⟨"7fe741706a5f_35", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_7fe741706a5f_35 (x : Evidence) :
    review check_7fe741706a5f_35 x = .follow ↔ supported check_7fe741706a5f_35 x :=
  supported_iff check_7fe741706a5f_35 x
example : tests check_7fe741706a5f_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7fe741706a5f_37 : Rule := ⟨"7fe741706a5f_37", .criminal, "构成犯罪的"⟩
theorem rule_7fe741706a5f_37 (x : Evidence) :
    review check_7fe741706a5f_37 x = .criminal ↔ supported check_7fe741706a5f_37 x :=
  supported_iff check_7fe741706a5f_37 x
example : tests check_7fe741706a5f_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第七十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_377cd21f679c_73 : Rule := ⟨"377cd21f679c_73", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_377cd21f679c_73 (x : Evidence) :
    review check_377cd21f679c_73 x = .follow ↔ supported check_377cd21f679c_73 x :=
  supported_iff check_377cd21f679c_73 x
example : tests check_377cd21f679c_73 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ac54bbdeaf28_52 : Rule := ⟨"ac54bbdeaf28_52", .criminal, "构成犯罪的"⟩
theorem rule_ac54bbdeaf28_52 (x : Evidence) :
    review check_ac54bbdeaf28_52 x = .criminal ↔ supported check_ac54bbdeaf28_52 x :=
  supported_iff check_ac54bbdeaf28_52 x
example : tests check_ac54bbdeaf28_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_380f58847a3a_22 : Rule := ⟨"380f58847a3a_22", .criminal, "构成犯罪的"⟩
theorem rule_380f58847a3a_22 (x : Evidence) :
    review check_380f58847a3a_22 x = .criminal ↔ supported check_380f58847a3a_22 x :=
  supported_iff check_380f58847a3a_22 x
example : tests check_380f58847a3a_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第九十二条（节选）　违反本条例规定，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_3a12a0ee0679_92 : Rule := ⟨"3a12a0ee0679_92", .administrative, "违反本条例规定，法律、行政法规已有处罚规定的"⟩
theorem rule_3a12a0ee0679_92 (x : Evidence) :
    review check_3a12a0ee0679_92 x = .follow ↔ supported check_3a12a0ee0679_92 x :=
  supported_iff check_3a12a0ee0679_92 x
example : tests check_3a12a0ee0679_92 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省暂住人口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c64c5c1ed7
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97a24fc89460_24 : Rule := ⟨"97a24fc89460_24", .criminal, "构成犯罪的"⟩
theorem rule_97a24fc89460_24 (x : Evidence) :
    review check_97a24fc89460_24 x = .criminal ↔ supported check_97a24fc89460_24 x :=
  supported_iff check_97a24fc89460_24 x
example : tests check_97a24fc89460_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdb00678f43a_67 : Rule := ⟨"fdb00678f43a_67", .criminal, "构成犯罪的"⟩
theorem rule_fdb00678f43a_67 (x : Evidence) :
    review check_fdb00678f43a_67 x = .criminal ↔ supported check_fdb00678f43a_67 x :=
  supported_iff check_fdb00678f43a_67 x
example : tests check_fdb00678f43a_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_d27e3fa95473_33 : Rule := ⟨"d27e3fa95473_33", .criminal, "构成犯罪的"⟩
theorem rule_d27e3fa95473_33 (x : Evidence) :
    review check_d27e3fa95473_33 x = .criminal ↔ supported check_d27e3fa95473_33 x :=
  supported_iff check_d27e3fa95473_33 x
example : tests check_d27e3fa95473_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d27e3fa95473_39 : Rule := ⟨"d27e3fa95473_39", .criminal, "构成犯罪的"⟩
theorem rule_d27e3fa95473_39 (x : Evidence) :
    review check_d27e3fa95473_39 x = .criminal ↔ supported check_d27e3fa95473_39 x :=
  supported_iff check_d27e3fa95473_39 x
example : tests check_d27e3fa95473_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d27e3fa95473_40 : Rule := ⟨"d27e3fa95473_40", .criminal, "构成犯罪的"⟩
theorem rule_d27e3fa95473_40 (x : Evidence) :
    review check_d27e3fa95473_40 x = .criminal ↔ supported check_d27e3fa95473_40 x :=
  supported_iff check_d27e3fa95473_40 x
example : tests check_d27e3fa95473_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e1751eec006a_46 : Rule := ⟨"e1751eec006a_46", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e1751eec006a_46 (x : Evidence) :
    review check_e1751eec006a_46 x = .follow ↔ supported check_e1751eec006a_46 x :=
  supported_iff check_e1751eec006a_46 x
example : tests check_e1751eec006a_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e1751eec006a_49 : Rule := ⟨"e1751eec006a_49", .criminal, "构成犯罪的"⟩
theorem rule_e1751eec006a_49 (x : Evidence) :
    review check_e1751eec006a_49 x = .criminal ↔ supported check_e1751eec006a_49 x :=
  supported_iff check_e1751eec006a_49 x
example : tests check_e1751eec006a_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_072672fd3846_59 : Rule := ⟨"072672fd3846_59", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_072672fd3846_59 (x : Evidence) :
    review check_072672fd3846_59 x = .follow ↔ supported check_072672fd3846_59 x :=
  supported_iff check_072672fd3846_59 x
example : tests check_072672fd3846_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_072672fd3846_64 : Rule := ⟨"072672fd3846_64", .criminal, "构成犯罪的"⟩
theorem rule_072672fd3846_64 (x : Evidence) :
    review check_072672fd3846_64 x = .criminal ↔ supported check_072672fd3846_64 x :=
  supported_iff check_072672fd3846_64 x
example : tests check_072672fd3846_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64bafba1d763_41 : Rule := ⟨"64bafba1d763_41", .criminal, "构成犯罪的"⟩
theorem rule_64bafba1d763_41 (x : Evidence) :
    review check_64bafba1d763_41 x = .criminal ↔ supported check_64bafba1d763_41 x :=
  supported_iff check_64bafba1d763_41 x
example : tests check_64bafba1d763_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64bafba1d763_42 : Rule := ⟨"64bafba1d763_42", .criminal, "构成犯罪的"⟩
theorem rule_64bafba1d763_42 (x : Evidence) :
    review check_64bafba1d763_42 x = .criminal ↔ supported check_64bafba1d763_42 x :=
  supported_iff check_64bafba1d763_42 x
example : tests check_64bafba1d763_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_e2026acef7d8_34 : Rule := ⟨"e2026acef7d8_34", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_e2026acef7d8_34 (x : Evidence) :
    review check_e2026acef7d8_34 x = .follow ↔ supported check_e2026acef7d8_34 x :=
  supported_iff check_e2026acef7d8_34 x
example : tests check_e2026acef7d8_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2026acef7d8_35 : Rule := ⟨"e2026acef7d8_35", .criminal, "构成犯罪的"⟩
theorem rule_e2026acef7d8_35 (x : Evidence) :
    review check_e2026acef7d8_35 x = .criminal ↔ supported check_e2026acef7d8_35 x :=
  supported_iff check_e2026acef7d8_35 x
example : tests check_e2026acef7d8_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2026acef7d8_36 : Rule := ⟨"e2026acef7d8_36", .criminal, "构成犯罪的"⟩
theorem rule_e2026acef7d8_36 (x : Evidence) :
    review check_e2026acef7d8_36 x = .criminal ↔ supported check_e2026acef7d8_36 x :=
  supported_iff check_e2026acef7d8_36 x
example : tests check_e2026acef7d8_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94404d7f15c9_21 : Rule := ⟨"94404d7f15c9_21", .criminal, "构成犯罪的"⟩
theorem rule_94404d7f15c9_21 (x : Evidence) :
    review check_94404d7f15c9_21 x = .criminal ↔ supported check_94404d7f15c9_21 x :=
  supported_iff check_94404d7f15c9_21 x
example : tests check_94404d7f15c9_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
