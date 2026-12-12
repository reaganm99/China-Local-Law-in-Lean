import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7cac74d8305_32 : Rule := ⟨"b7cac74d8305_32", .criminal, "构成犯罪的"⟩
theorem rule_b7cac74d8305_32 (x : Evidence) :
    review check_b7cac74d8305_32 x = .criminal ↔ supported check_b7cac74d8305_32 x :=
  supported_iff check_b7cac74d8305_32 x
example : tests check_b7cac74d8305_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_45fd5cbb52ca_58 : Rule := ⟨"45fd5cbb52ca_58", .criminal, "构成犯罪的"⟩
theorem rule_45fd5cbb52ca_58 (x : Evidence) :
    review check_45fd5cbb52ca_58 x = .criminal ↔ supported check_45fd5cbb52ca_58 x :=
  supported_iff check_45fd5cbb52ca_58 x
example : tests check_45fd5cbb52ca_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ef847ad2add_24 : Rule := ⟨"4ef847ad2add_24", .criminal, "构成犯罪的"⟩
theorem rule_4ef847ad2add_24 (x : Evidence) :
    review check_4ef847ad2add_24 x = .criminal ↔ supported check_4ef847ad2add_24 x :=
  supported_iff check_4ef847ad2add_24 x
example : tests check_4ef847ad2add_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ef847ad2add_27 : Rule := ⟨"4ef847ad2add_27", .criminal, "构成犯罪的"⟩
theorem rule_4ef847ad2add_27 (x : Evidence) :
    review check_4ef847ad2add_27 x = .criminal ↔ supported check_4ef847ad2add_27 x :=
  supported_iff check_4ef847ad2add_27 x
example : tests check_4ef847ad2add_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ef847ad2add_28 : Rule := ⟨"4ef847ad2add_28", .criminal, "构成犯罪的"⟩
theorem rule_4ef847ad2add_28 (x : Evidence) :
    review check_4ef847ad2add_28 x = .criminal ↔ supported check_4ef847ad2add_28 x :=
  supported_iff check_4ef847ad2add_28 x
example : tests check_4ef847ad2add_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第四十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_30c186e41709_41 : Rule := ⟨"30c186e41709_41", .criminal, "构成犯罪的"⟩
theorem rule_30c186e41709_41 (x : Evidence) :
    review check_30c186e41709_41 x = .criminal ↔ supported check_30c186e41709_41 x :=
  supported_iff check_30c186e41709_41 x
example : tests check_30c186e41709_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc11849470fc_67 : Rule := ⟨"dc11849470fc_67", .criminal, "构成犯罪的"⟩
theorem rule_dc11849470fc_67 (x : Evidence) :
    review check_dc11849470fc_67 x = .criminal ↔ supported check_dc11849470fc_67 x :=
  supported_iff check_dc11849470fc_67 x
example : tests check_dc11849470fc_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0ef8dd9b933_42 : Rule := ⟨"a0ef8dd9b933_42", .criminal, "构成犯罪的"⟩
theorem rule_a0ef8dd9b933_42 (x : Evidence) :
    review check_a0ef8dd9b933_42 x = .criminal ↔ supported check_a0ef8dd9b933_42 x :=
  supported_iff check_a0ef8dd9b933_42 x
example : tests check_a0ef8dd9b933_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_70b7445c1a91_66 : Rule := ⟨"70b7445c1a91_66", .criminal, "构成犯罪的"⟩
theorem rule_70b7445c1a91_66 (x : Evidence) :
    review check_70b7445c1a91_66 x = .criminal ↔ supported check_70b7445c1a91_66 x :=
  supported_iff check_70b7445c1a91_66 x
example : tests check_70b7445c1a91_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ddf273c16e37_60 : Rule := ⟨"ddf273c16e37_60", .criminal, "构成犯罪的"⟩
theorem rule_ddf273c16e37_60 (x : Evidence) :
    review check_ddf273c16e37_60 x = .criminal ↔ supported check_ddf273c16e37_60 x :=
  supported_iff check_ddf273c16e37_60 x
example : tests check_ddf273c16e37_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5d1e412c3da_73 : Rule := ⟨"a5d1e412c3da_73", .criminal, "构成犯罪的"⟩
theorem rule_a5d1e412c3da_73 (x : Evidence) :
    review check_a5d1e412c3da_73 x = .criminal ↔ supported check_a5d1e412c3da_73 x :=
  supported_iff check_a5d1e412c3da_73 x
example : tests check_a5d1e412c3da_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a1870422274_43 : Rule := ⟨"7a1870422274_43", .criminal, "构成犯罪的"⟩
theorem rule_7a1870422274_43 (x : Evidence) :
    review check_7a1870422274_43 x = .criminal ↔ supported check_7a1870422274_43 x :=
  supported_iff check_7a1870422274_43 x
example : tests check_7a1870422274_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第五十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_60370634f57d_55 : Rule := ⟨"60370634f57d_55", .criminal, "构成犯罪的"⟩
theorem rule_60370634f57d_55 (x : Evidence) :
    review check_60370634f57d_55 x = .criminal ↔ supported check_60370634f57d_55 x :=
  supported_iff check_60370634f57d_55 x
example : tests check_60370634f57d_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十七条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c78ade3f8e20_37 : Rule := ⟨"c78ade3f8e20_37", .criminal, "构成犯罪的"⟩
theorem rule_c78ade3f8e20_37 (x : Evidence) :
    review check_c78ade3f8e20_37 x = .criminal ↔ supported check_c78ade3f8e20_37 x :=
  supported_iff check_c78ade3f8e20_37 x
example : tests check_c78ade3f8e20_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_407049c81aa3_24 : Rule := ⟨"407049c81aa3_24", .criminal, "构成犯罪的"⟩
theorem rule_407049c81aa3_24 (x : Evidence) :
    review check_407049c81aa3_24 x = .criminal ↔ supported check_407049c81aa3_24 x :=
  supported_iff check_407049c81aa3_24 x
example : tests check_407049c81aa3_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_407049c81aa3_28 : Rule := ⟨"407049c81aa3_28", .criminal, "构成犯罪的"⟩
theorem rule_407049c81aa3_28 (x : Evidence) :
    review check_407049c81aa3_28 x = .criminal ↔ supported check_407049c81aa3_28 x :=
  supported_iff check_407049c81aa3_28 x
example : tests check_407049c81aa3_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_407049c81aa3_29 : Rule := ⟨"407049c81aa3_29", .criminal, "构成犯罪的"⟩
theorem rule_407049c81aa3_29 (x : Evidence) :
    review check_407049c81aa3_29 x = .criminal ↔ supported check_407049c81aa3_29 x :=
  supported_iff check_407049c81aa3_29 x
example : tests check_407049c81aa3_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4d13b260f20_43 : Rule := ⟨"f4d13b260f20_43", .criminal, "构成犯罪的"⟩
theorem rule_f4d13b260f20_43 (x : Evidence) :
    review check_f4d13b260f20_43 x = .criminal ↔ supported check_f4d13b260f20_43 x :=
  supported_iff check_f4d13b260f20_43 x
example : tests check_f4d13b260f20_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29dd9e4fd8af_45 : Rule := ⟨"29dd9e4fd8af_45", .criminal, "构成犯罪的"⟩
theorem rule_29dd9e4fd8af_45 (x : Evidence) :
    review check_29dd9e4fd8af_45 x = .criminal ↔ supported check_29dd9e4fd8af_45 x :=
  supported_iff check_29dd9e4fd8af_45 x
example : tests check_29dd9e4fd8af_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa34ceb6e8d4_42 : Rule := ⟨"fa34ceb6e8d4_42", .criminal, "构成犯罪的"⟩
theorem rule_fa34ceb6e8d4_42 (x : Evidence) :
    review check_fa34ceb6e8d4_42 x = .criminal ↔ supported check_fa34ceb6e8d4_42 x :=
  supported_iff check_fa34ceb6e8d4_42 x
example : tests check_fa34ceb6e8d4_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_afff081e271e_25 : Rule := ⟨"afff081e271e_25", .criminal, "构成犯罪的"⟩
theorem rule_afff081e271e_25 (x : Evidence) :
    review check_afff081e271e_25 x = .criminal ↔ supported check_afff081e271e_25 x :=
  supported_iff check_afff081e271e_25 x
example : tests check_afff081e271e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_afff081e271e_26 : Rule := ⟨"afff081e271e_26", .criminal, "构成犯罪的"⟩
theorem rule_afff081e271e_26 (x : Evidence) :
    review check_afff081e271e_26 x = .criminal ↔ supported check_afff081e271e_26 x :=
  supported_iff check_afff081e271e_26 x
example : tests check_afff081e271e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6975d7e377d9_40 : Rule := ⟨"6975d7e377d9_40", .criminal, "构成犯罪的"⟩
theorem rule_6975d7e377d9_40 (x : Evidence) :
    review check_6975d7e377d9_40 x = .criminal ↔ supported check_6975d7e377d9_40 x :=
  supported_iff check_6975d7e377d9_40 x
example : tests check_6975d7e377d9_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6975d7e377d9_41 : Rule := ⟨"6975d7e377d9_41", .criminal, "构成犯罪的"⟩
theorem rule_6975d7e377d9_41 (x : Evidence) :
    review check_6975d7e377d9_41 x = .criminal ↔ supported check_6975d7e377d9_41 x :=
  supported_iff check_6975d7e377d9_41 x
example : tests check_6975d7e377d9_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51829f9577e9_40 : Rule := ⟨"51829f9577e9_40", .criminal, "构成犯罪的"⟩
theorem rule_51829f9577e9_40 (x : Evidence) :
    review check_51829f9577e9_40 x = .criminal ↔ supported check_51829f9577e9_40 x :=
  supported_iff check_51829f9577e9_40 x
example : tests check_51829f9577e9_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18b6bf551313_31 : Rule := ⟨"18b6bf551313_31", .criminal, "构成犯罪的"⟩
theorem rule_18b6bf551313_31 (x : Evidence) :
    review check_18b6bf551313_31 x = .criminal ↔ supported check_18b6bf551313_31 x :=
  supported_iff check_18b6bf551313_31 x
example : tests check_18b6bf551313_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_18b6bf551313_32 : Rule := ⟨"18b6bf551313_32", .criminal, "构成犯罪的"⟩
theorem rule_18b6bf551313_32 (x : Evidence) :
    review check_18b6bf551313_32 x = .criminal ↔ supported check_18b6bf551313_32 x :=
  supported_iff check_18b6bf551313_32 x
example : tests check_18b6bf551313_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a30ec14cc75_24 : Rule := ⟨"5a30ec14cc75_24", .criminal, "构成犯罪的"⟩
theorem rule_5a30ec14cc75_24 (x : Evidence) :
    review check_5a30ec14cc75_24 x = .criminal ↔ supported check_5a30ec14cc75_24 x :=
  supported_iff check_5a30ec14cc75_24 x
example : tests check_5a30ec14cc75_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a6927abf77a_38 : Rule := ⟨"0a6927abf77a_38", .criminal, "构成犯罪的"⟩
theorem rule_0a6927abf77a_38 (x : Evidence) :
    review check_0a6927abf77a_38 x = .criminal ↔ supported check_0a6927abf77a_38 x :=
  supported_iff check_0a6927abf77a_38 x
example : tests check_0a6927abf77a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4c0b22ca88a_58 : Rule := ⟨"d4c0b22ca88a_58", .criminal, "构成犯罪的"⟩
theorem rule_d4c0b22ca88a_58 (x : Evidence) :
    review check_d4c0b22ca88a_58 x = .criminal ↔ supported check_d4c0b22ca88a_58 x :=
  supported_iff check_d4c0b22ca88a_58 x
example : tests check_d4c0b22ca88a_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4c0b22ca88a_59 : Rule := ⟨"d4c0b22ca88a_59", .criminal, "构成犯罪的"⟩
theorem rule_d4c0b22ca88a_59 (x : Evidence) :
    review check_d4c0b22ca88a_59 x = .criminal ↔ supported check_d4c0b22ca88a_59 x :=
  supported_iff check_d4c0b22ca88a_59 x
example : tests check_d4c0b22ca88a_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4c0b22ca88a_63 : Rule := ⟨"d4c0b22ca88a_63", .criminal, "构成犯罪的"⟩
theorem rule_d4c0b22ca88a_63 (x : Evidence) :
    review check_d4c0b22ca88a_63 x = .criminal ↔ supported check_d4c0b22ca88a_63 x :=
  supported_iff check_d4c0b22ca88a_63 x
example : tests check_d4c0b22ca88a_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d953da17fac_37 : Rule := ⟨"2d953da17fac_37", .criminal, "构成犯罪的"⟩
theorem rule_2d953da17fac_37 (x : Evidence) :
    review check_2d953da17fac_37 x = .criminal ↔ supported check_2d953da17fac_37 x :=
  supported_iff check_2d953da17fac_37 x
example : tests check_2d953da17fac_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第四十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_2799126a165f_40 : Rule := ⟨"2799126a165f_40", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_2799126a165f_40 (x : Evidence) :
    review check_2799126a165f_40 x = .follow ↔ supported check_2799126a165f_40 x :=
  supported_iff check_2799126a165f_40 x
example : tests check_2799126a165f_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9d6f84a4a88_27 : Rule := ⟨"a9d6f84a4a88_27", .criminal, "构成犯罪的"⟩
theorem rule_a9d6f84a4a88_27 (x : Evidence) :
    review check_a9d6f84a4a88_27 x = .criminal ↔ supported check_a9d6f84a4a88_27 x :=
  supported_iff check_a9d6f84a4a88_27 x
example : tests check_a9d6f84a4a88_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9d6f84a4a88_28 : Rule := ⟨"a9d6f84a4a88_28", .criminal, "构成犯罪的"⟩
theorem rule_a9d6f84a4a88_28 (x : Evidence) :
    review check_a9d6f84a4a88_28 x = .criminal ↔ supported check_a9d6f84a4a88_28 x :=
  supported_iff check_a9d6f84a4a88_28 x
example : tests check_a9d6f84a4a88_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27499f068498_29 : Rule := ⟨"27499f068498_29", .criminal, "构成犯罪的"⟩
theorem rule_27499f068498_29 (x : Evidence) :
    review check_27499f068498_29 x = .criminal ↔ supported check_27499f068498_29 x :=
  supported_iff check_27499f068498_29 x
example : tests check_27499f068498_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acffbde165ae_33 : Rule := ⟨"acffbde165ae_33", .criminal, "构成犯罪的"⟩
theorem rule_acffbde165ae_33 (x : Evidence) :
    review check_acffbde165ae_33 x = .criminal ↔ supported check_acffbde165ae_33 x :=
  supported_iff check_acffbde165ae_33 x
example : tests check_acffbde165ae_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acffbde165ae_34 : Rule := ⟨"acffbde165ae_34", .criminal, "构成犯罪的"⟩
theorem rule_acffbde165ae_34 (x : Evidence) :
    review check_acffbde165ae_34 x = .criminal ↔ supported check_acffbde165ae_34 x :=
  supported_iff check_acffbde165ae_34 x
example : tests check_acffbde165ae_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acffbde165ae_36 : Rule := ⟨"acffbde165ae_36", .criminal, "构成犯罪的"⟩
theorem rule_acffbde165ae_36 (x : Evidence) :
    review check_acffbde165ae_36 x = .criminal ↔ supported check_acffbde165ae_36 x :=
  supported_iff check_acffbde165ae_36 x
example : tests check_acffbde165ae_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eece1816ecf7_13 : Rule := ⟨"eece1816ecf7_13", .criminal, "构成犯罪的"⟩
theorem rule_eece1816ecf7_13 (x : Evidence) :
    review check_eece1816ecf7_13 x = .criminal ↔ supported check_eece1816ecf7_13 x :=
  supported_iff check_eece1816ecf7_13 x
example : tests check_eece1816ecf7_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eece1816ecf7_65 : Rule := ⟨"eece1816ecf7_65", .criminal, "构成犯罪的"⟩
theorem rule_eece1816ecf7_65 (x : Evidence) :
    review check_eece1816ecf7_65 x = .criminal ↔ supported check_eece1816ecf7_65 x :=
  supported_iff check_eece1816ecf7_65 x
example : tests check_eece1816ecf7_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8e0383d6045_44 : Rule := ⟨"c8e0383d6045_44", .criminal, "构成犯罪的"⟩
theorem rule_c8e0383d6045_44 (x : Evidence) :
    review check_c8e0383d6045_44 x = .criminal ↔ supported check_c8e0383d6045_44 x :=
  supported_iff check_c8e0383d6045_44 x
example : tests check_c8e0383d6045_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市无人驾驶航空器管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af87a787019d_10 : Rule := ⟨"af87a787019d_10", .criminal, "构成犯罪的"⟩
theorem rule_af87a787019d_10 (x : Evidence) :
    review check_af87a787019d_10 x = .criminal ↔ supported check_af87a787019d_10 x :=
  supported_iff check_af87a787019d_10 x
example : tests check_af87a787019d_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68a446d89fc1_39 : Rule := ⟨"68a446d89fc1_39", .criminal, "构成犯罪的"⟩
theorem rule_68a446d89fc1_39 (x : Evidence) :
    review check_68a446d89fc1_39 x = .criminal ↔ supported check_68a446d89fc1_39 x :=
  supported_iff check_68a446d89fc1_39 x
example : tests check_68a446d89fc1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcc798a40ffb_28 : Rule := ⟨"fcc798a40ffb_28", .criminal, "构成犯罪的"⟩
theorem rule_fcc798a40ffb_28 (x : Evidence) :
    review check_fcc798a40ffb_28 x = .criminal ↔ supported check_fcc798a40ffb_28 x :=
  supported_iff check_fcc798a40ffb_28 x
example : tests check_fcc798a40ffb_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcc798a40ffb_38 : Rule := ⟨"fcc798a40ffb_38", .criminal, "构成犯罪的"⟩
theorem rule_fcc798a40ffb_38 (x : Evidence) :
    review check_fcc798a40ffb_38 x = .criminal ↔ supported check_fcc798a40ffb_38 x :=
  supported_iff check_fcc798a40ffb_38 x
example : tests check_fcc798a40ffb_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcc798a40ffb_39 : Rule := ⟨"fcc798a40ffb_39", .criminal, "构成犯罪的"⟩
theorem rule_fcc798a40ffb_39 (x : Evidence) :
    review check_fcc798a40ffb_39 x = .criminal ↔ supported check_fcc798a40ffb_39 x :=
  supported_iff check_fcc798a40ffb_39 x
example : tests check_fcc798a40ffb_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67ba9cb96090_46 : Rule := ⟨"67ba9cb96090_46", .criminal, "构成犯罪的"⟩
theorem rule_67ba9cb96090_46 (x : Evidence) :
    review check_67ba9cb96090_46 x = .criminal ↔ supported check_67ba9cb96090_46 x :=
  supported_iff check_67ba9cb96090_46 x
example : tests check_67ba9cb96090_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89753a224609_38 : Rule := ⟨"89753a224609_38", .criminal, "构成犯罪的"⟩
theorem rule_89753a224609_38 (x : Evidence) :
    review check_89753a224609_38 x = .criminal ↔ supported check_89753a224609_38 x :=
  supported_iff check_89753a224609_38 x
example : tests check_89753a224609_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_5f1c931419f0_2 : Rule := ⟨"5f1c931419f0_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_5f1c931419f0_2 (x : Evidence) :
    review check_5f1c931419f0_2 x = .follow ↔ supported check_5f1c931419f0_2 x :=
  supported_iff check_5f1c931419f0_2 x
example : tests check_5f1c931419f0_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f1c931419f0_23 : Rule := ⟨"5f1c931419f0_23", .criminal, "构成犯罪的"⟩
theorem rule_5f1c931419f0_23 (x : Evidence) :
    review check_5f1c931419f0_23 x = .criminal ↔ supported check_5f1c931419f0_23 x :=
  supported_iff check_5f1c931419f0_23 x
example : tests check_5f1c931419f0_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f15951357a5_69 : Rule := ⟨"5f15951357a5_69", .criminal, "构成犯罪的"⟩
theorem rule_5f15951357a5_69 (x : Evidence) :
    review check_5f15951357a5_69 x = .criminal ↔ supported check_5f15951357a5_69 x :=
  supported_iff check_5f15951357a5_69 x
example : tests check_5f15951357a5_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第一百零二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6387d871123_102 : Rule := ⟨"f6387d871123_102", .criminal, "构成犯罪的"⟩
theorem rule_f6387d871123_102 (x : Evidence) :
    review check_f6387d871123_102 x = .criminal ↔ supported check_f6387d871123_102 x :=
  supported_iff check_f6387d871123_102 x
example : tests check_f6387d871123_102 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cbc7a1b3f49_64 : Rule := ⟨"1cbc7a1b3f49_64", .criminal, "构成犯罪的"⟩
theorem rule_1cbc7a1b3f49_64 (x : Evidence) :
    review check_1cbc7a1b3f49_64 x = .criminal ↔ supported check_1cbc7a1b3f49_64 x :=
  supported_iff check_1cbc7a1b3f49_64 x
example : tests check_1cbc7a1b3f49_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9760137ced04_24 : Rule := ⟨"9760137ced04_24", .criminal, "构成犯罪的"⟩
theorem rule_9760137ced04_24 (x : Evidence) :
    review check_9760137ced04_24 x = .criminal ↔ supported check_9760137ced04_24 x :=
  supported_iff check_9760137ced04_24 x
example : tests check_9760137ced04_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9760137ced04_25 : Rule := ⟨"9760137ced04_25", .criminal, "构成犯罪的"⟩
theorem rule_9760137ced04_25 (x : Evidence) :
    review check_9760137ced04_25 x = .criminal ↔ supported check_9760137ced04_25 x :=
  supported_iff check_9760137ced04_25 x
example : tests check_9760137ced04_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37cf4ece56e5_56 : Rule := ⟨"37cf4ece56e5_56", .criminal, "构成犯罪的"⟩
theorem rule_37cf4ece56e5_56 (x : Evidence) :
    review check_37cf4ece56e5_56 x = .criminal ↔ supported check_37cf4ece56e5_56 x :=
  supported_iff check_37cf4ece56e5_56 x
example : tests check_37cf4ece56e5_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_d3a0e77d33e0_2 : Rule := ⟨"d3a0e77d33e0_2", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_d3a0e77d33e0_2 (x : Evidence) :
    review check_d3a0e77d33e0_2 x = .follow ↔ supported check_d3a0e77d33e0_2 x :=
  supported_iff check_d3a0e77d33e0_2 x
example : tests check_d3a0e77d33e0_2 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d3a0e77d33e0_35 : Rule := ⟨"d3a0e77d33e0_35", .criminal, "构成犯罪的"⟩
theorem rule_d3a0e77d33e0_35 (x : Evidence) :
    review check_d3a0e77d33e0_35 x = .criminal ↔ supported check_d3a0e77d33e0_35 x :=
  supported_iff check_d3a0e77d33e0_35 x
example : tests check_d3a0e77d33e0_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b21dabd7d8d_14 : Rule := ⟨"2b21dabd7d8d_14", .criminal, "构成犯罪的"⟩
theorem rule_2b21dabd7d8d_14 (x : Evidence) :
    review check_2b21dabd7d8d_14 x = .criminal ↔ supported check_2b21dabd7d8d_14 x :=
  supported_iff check_2b21dabd7d8d_14 x
example : tests check_2b21dabd7d8d_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d02355c26278_38 : Rule := ⟨"d02355c26278_38", .criminal, "构成犯罪的"⟩
theorem rule_d02355c26278_38 (x : Evidence) :
    review check_d02355c26278_38 x = .criminal ↔ supported check_d02355c26278_38 x :=
  supported_iff check_d02355c26278_38 x
example : tests check_d02355c26278_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d02355c26278_40 : Rule := ⟨"d02355c26278_40", .criminal, "构成犯罪的"⟩
theorem rule_d02355c26278_40 (x : Evidence) :
    review check_d02355c26278_40 x = .criminal ↔ supported check_d02355c26278_40 x :=
  supported_iff check_d02355c26278_40 x
example : tests check_d02355c26278_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d0d3c410d074_57 : Rule := ⟨"d0d3c410d074_57", .criminal, "构成犯罪的"⟩
theorem rule_d0d3c410d074_57 (x : Evidence) :
    review check_d0d3c410d074_57 x = .criminal ↔ supported check_d0d3c410d074_57 x :=
  supported_iff check_d0d3c410d074_57 x
example : tests check_d0d3c410d074_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0073d439641f_74 : Rule := ⟨"0073d439641f_74", .criminal, "构成犯罪的"⟩
theorem rule_0073d439641f_74 (x : Evidence) :
    review check_0073d439641f_74 x = .criminal ↔ supported check_0073d439641f_74 x :=
  supported_iff check_0073d439641f_74 x
example : tests check_0073d439641f_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0073d439641f_75 : Rule := ⟨"0073d439641f_75", .criminal, "构成犯罪的"⟩
theorem rule_0073d439641f_75 (x : Evidence) :
    review check_0073d439641f_75 x = .criminal ↔ supported check_0073d439641f_75 x :=
  supported_iff check_0073d439641f_75 x
example : tests check_0073d439641f_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5aafec255f5_43 : Rule := ⟨"e5aafec255f5_43", .criminal, "构成犯罪的"⟩
theorem rule_e5aafec255f5_43 (x : Evidence) :
    review check_e5aafec255f5_43 x = .criminal ↔ supported check_e5aafec255f5_43 x :=
  supported_iff check_e5aafec255f5_43 x
example : tests check_e5aafec255f5_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a47361a5cba_21 : Rule := ⟨"3a47361a5cba_21", .criminal, "构成犯罪的"⟩
theorem rule_3a47361a5cba_21 (x : Evidence) :
    review check_3a47361a5cba_21 x = .criminal ↔ supported check_3a47361a5cba_21 x :=
  supported_iff check_3a47361a5cba_21 x
example : tests check_3a47361a5cba_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第七十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74c873796ae2_72 : Rule := ⟨"74c873796ae2_72", .criminal, "构成犯罪的"⟩
theorem rule_74c873796ae2_72 (x : Evidence) :
    review check_74c873796ae2_72 x = .criminal ↔ supported check_74c873796ae2_72 x :=
  supported_iff check_74c873796ae2_72 x
example : tests check_74c873796ae2_72 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第四十四条（节选）　违反本条例规定的行为，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57c160480a31_44 : Rule := ⟨"57c160480a31_44", .criminal, "违反本条例规定的行为，构成犯罪的"⟩
theorem rule_57c160480a31_44 (x : Evidence) :
    review check_57c160480a31_44 x = .criminal ↔ supported check_57c160480a31_44 x :=
  supported_iff check_57c160480a31_44 x
example : tests check_57c160480a31_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c4a53bd9021_56 : Rule := ⟨"6c4a53bd9021_56", .criminal, "构成犯罪的"⟩
theorem rule_6c4a53bd9021_56 (x : Evidence) :
    review check_6c4a53bd9021_56 x = .criminal ↔ supported check_6c4a53bd9021_56 x :=
  supported_iff check_6c4a53bd9021_56 x
example : tests check_6c4a53bd9021_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
