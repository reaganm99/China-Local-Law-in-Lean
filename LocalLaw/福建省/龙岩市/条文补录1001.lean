import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第三十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7629b2acbbe3_33 : Rule := ⟨"7629b2acbbe3_33", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_7629b2acbbe3_33 (x : Evidence) :
    review check_7629b2acbbe3_33 x = .follow ↔ supported check_7629b2acbbe3_33 x :=
  supported_iff check_7629b2acbbe3_33 x
example : tests check_7629b2acbbe3_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3599a8bb4526_53 : Rule := ⟨"3599a8bb4526_53", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3599a8bb4526_53 (x : Evidence) :
    review check_3599a8bb4526_53 x = .follow ↔ supported check_3599a8bb4526_53 x :=
  supported_iff check_3599a8bb4526_53 x
example : tests check_3599a8bb4526_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3599a8bb4526_57 : Rule := ⟨"3599a8bb4526_57", .criminal, "构成犯罪的"⟩
theorem rule_3599a8bb4526_57 (x : Evidence) :
    review check_3599a8bb4526_57 x = .criminal ↔ supported check_3599a8bb4526_57 x :=
  supported_iff check_3599a8bb4526_57 x
example : tests check_3599a8bb4526_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3599a8bb4526_58 : Rule := ⟨"3599a8bb4526_58", .criminal, "构成犯罪的"⟩
theorem rule_3599a8bb4526_58 (x : Evidence) :
    review check_3599a8bb4526_58 x = .criminal ↔ supported check_3599a8bb4526_58 x :=
  supported_iff check_3599a8bb4526_58 x
example : tests check_3599a8bb4526_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第四十七条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_27b322dc3cb1_47 : Rule := ⟨"27b322dc3cb1_47", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_27b322dc3cb1_47 (x : Evidence) :
    review check_27b322dc3cb1_47 x = .follow ↔ supported check_27b322dc3cb1_47 x :=
  supported_iff check_27b322dc3cb1_47 x
example : tests check_27b322dc3cb1_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_dc40a8f26159_27 : Rule := ⟨"dc40a8f26159_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_dc40a8f26159_27 (x : Evidence) :
    review check_dc40a8f26159_27 x = .follow ↔ supported check_dc40a8f26159_27 x :=
  supported_iff check_dc40a8f26159_27 x
example : tests check_dc40a8f26159_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第四十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c731c0733e39_41 : Rule := ⟨"c731c0733e39_41", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_c731c0733e39_41 (x : Evidence) :
    review check_c731c0733e39_41 x = .follow ↔ supported check_c731c0733e39_41 x :=
  supported_iff check_c731c0733e39_41 x
example : tests check_c731c0733e39_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3da722b0da77_27 : Rule := ⟨"3da722b0da77_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3da722b0da77_27 (x : Evidence) :
    review check_3da722b0da77_27 x = .follow ↔ supported check_3da722b0da77_27 x :=
  supported_iff check_3da722b0da77_27 x
example : tests check_3da722b0da77_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3da722b0da77_35 : Rule := ⟨"3da722b0da77_35", .criminal, "构成犯罪的"⟩
theorem rule_3da722b0da77_35 (x : Evidence) :
    review check_3da722b0da77_35 x = .criminal ↔ supported check_3da722b0da77_35 x :=
  supported_iff check_3da722b0da77_35 x
example : tests check_3da722b0da77_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_87d2ab12bcb9_34 : Rule := ⟨"87d2ab12bcb9_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_87d2ab12bcb9_34 (x : Evidence) :
    review check_87d2ab12bcb9_34 x = .follow ↔ supported check_87d2ab12bcb9_34 x :=
  supported_iff check_87d2ab12bcb9_34 x
example : tests check_87d2ab12bcb9_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第四十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6e514d429798_49 : Rule := ⟨"6e514d429798_49", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_6e514d429798_49 (x : Evidence) :
    review check_6e514d429798_49 x = .follow ↔ supported check_6e514d429798_49 x :=
  supported_iff check_6e514d429798_49 x
example : tests check_6e514d429798_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_26d719a891ec_42 : Rule := ⟨"26d719a891ec_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_26d719a891ec_42 (x : Evidence) :
    review check_26d719a891ec_42 x = .follow ↔ supported check_26d719a891ec_42 x :=
  supported_iff check_26d719a891ec_42 x
example : tests check_26d719a891ec_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26d719a891ec_45 : Rule := ⟨"26d719a891ec_45", .criminal, "构成犯罪的"⟩
theorem rule_26d719a891ec_45 (x : Evidence) :
    review check_26d719a891ec_45 x = .criminal ↔ supported check_26d719a891ec_45 x :=
  supported_iff check_26d719a891ec_45 x
example : tests check_26d719a891ec_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_26d719a891ec_46 : Rule := ⟨"26d719a891ec_46", .criminal, "构成犯罪的"⟩
theorem rule_26d719a891ec_46 (x : Evidence) :
    review check_26d719a891ec_46 x = .criminal ↔ supported check_26d719a891ec_46 x :=
  supported_iff check_26d719a891ec_46 x
example : tests check_26d719a891ec_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e2176cbef33e_47 : Rule := ⟨"e2176cbef33e_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e2176cbef33e_47 (x : Evidence) :
    review check_e2176cbef33e_47 x = .follow ↔ supported check_e2176cbef33e_47 x :=
  supported_iff check_e2176cbef33e_47 x
example : tests check_e2176cbef33e_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2176cbef33e_52 : Rule := ⟨"e2176cbef33e_52", .criminal, "构成犯罪的"⟩
theorem rule_e2176cbef33e_52 (x : Evidence) :
    review check_e2176cbef33e_52 x = .criminal ↔ supported check_e2176cbef33e_52 x :=
  supported_iff check_e2176cbef33e_52 x
example : tests check_e2176cbef33e_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3b8c7ecd69cf_31 : Rule := ⟨"3b8c7ecd69cf_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3b8c7ecd69cf_31 (x : Evidence) :
    review check_3b8c7ecd69cf_31 x = .follow ↔ supported check_3b8c7ecd69cf_31 x :=
  supported_iff check_3b8c7ecd69cf_31 x
example : tests check_3b8c7ecd69cf_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b8c7ecd69cf_33 : Rule := ⟨"3b8c7ecd69cf_33", .criminal, "构成犯罪的"⟩
theorem rule_3b8c7ecd69cf_33 (x : Evidence) :
    review check_3b8c7ecd69cf_33 x = .criminal ↔ supported check_3b8c7ecd69cf_33 x :=
  supported_iff check_3b8c7ecd69cf_33 x
example : tests check_3b8c7ecd69cf_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8d50c6508339_22 : Rule := ⟨"8d50c6508339_22", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8d50c6508339_22 (x : Evidence) :
    review check_8d50c6508339_22 x = .follow ↔ supported check_8d50c6508339_22 x :=
  supported_iff check_8d50c6508339_22 x
example : tests check_8d50c6508339_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d50c6508339_31 : Rule := ⟨"8d50c6508339_31", .criminal, "构成犯罪的"⟩
theorem rule_8d50c6508339_31 (x : Evidence) :
    review check_8d50c6508339_31 x = .criminal ↔ supported check_8d50c6508339_31 x :=
  supported_iff check_8d50c6508339_31 x
example : tests check_8d50c6508339_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0d4b833aeb67_29 : Rule := ⟨"0d4b833aeb67_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0d4b833aeb67_29 (x : Evidence) :
    review check_0d4b833aeb67_29 x = .follow ↔ supported check_0d4b833aeb67_29 x :=
  supported_iff check_0d4b833aeb67_29 x
example : tests check_0d4b833aeb67_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d4b833aeb67_35 : Rule := ⟨"0d4b833aeb67_35", .criminal, "构成犯罪的"⟩
theorem rule_0d4b833aeb67_35 (x : Evidence) :
    review check_0d4b833aeb67_35 x = .criminal ↔ supported check_0d4b833aeb67_35 x :=
  supported_iff check_0d4b833aeb67_35 x
example : tests check_0d4b833aeb67_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_099bab24fe28_35 : Rule := ⟨"099bab24fe28_35", .criminal, "构成犯罪的"⟩
theorem rule_099bab24fe28_35 (x : Evidence) :
    review check_099bab24fe28_35 x = .criminal ↔ supported check_099bab24fe28_35 x :=
  supported_iff check_099bab24fe28_35 x
example : tests check_099bab24fe28_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_099bab24fe28_39 : Rule := ⟨"099bab24fe28_39", .criminal, "构成犯罪的"⟩
theorem rule_099bab24fe28_39 (x : Evidence) :
    review check_099bab24fe28_39 x = .criminal ↔ supported check_099bab24fe28_39 x :=
  supported_iff check_099bab24fe28_39 x
example : tests check_099bab24fe28_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_2a2e8e301f15_42 : Rule := ⟨"2a2e8e301f15_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2a2e8e301f15_42 (x : Evidence) :
    review check_2a2e8e301f15_42 x = .follow ↔ supported check_2a2e8e301f15_42 x :=
  supported_iff check_2a2e8e301f15_42 x
example : tests check_2a2e8e301f15_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_02ca895d971c_44 : Rule := ⟨"02ca895d971c_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_02ca895d971c_44 (x : Evidence) :
    review check_02ca895d971c_44 x = .follow ↔ supported check_02ca895d971c_44 x :=
  supported_iff check_02ca895d971c_44 x
example : tests check_02ca895d971c_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_c2062644816b_34 : Rule := ⟨"c2062644816b_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c2062644816b_34 (x : Evidence) :
    review check_c2062644816b_34 x = .follow ↔ supported check_c2062644816b_34 x :=
  supported_iff check_c2062644816b_34 x
example : tests check_c2062644816b_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
