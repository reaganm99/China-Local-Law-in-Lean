import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《福州市专利保护与促进若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d30c9db2523d_21 : Rule := ⟨"d30c9db2523d_21", .criminal, "构成犯罪的"⟩
theorem rule_d30c9db2523d_21 (x : Evidence) :
    review check_d30c9db2523d_21 x = .criminal ↔ supported check_d30c9db2523d_21 x :=
  supported_iff check_d30c9db2523d_21 x
example : tests check_d30c9db2523d_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0db562e02bfe_29 : Rule := ⟨"0db562e02bfe_29", .criminal, "构成犯罪的"⟩
theorem rule_0db562e02bfe_29 (x : Evidence) :
    review check_0db562e02bfe_29 x = .criminal ↔ supported check_0db562e02bfe_29 x :=
  supported_iff check_0db562e02bfe_29 x
example : tests check_0db562e02bfe_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0db562e02bfe_30 : Rule := ⟨"0db562e02bfe_30", .criminal, "构成犯罪的"⟩
theorem rule_0db562e02bfe_30 (x : Evidence) :
    review check_0db562e02bfe_30 x = .criminal ↔ supported check_0db562e02bfe_30 x :=
  supported_iff check_0db562e02bfe_30 x
example : tests check_0db562e02bfe_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市人民防空警报设施管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e290012bfb2_16 : Rule := ⟨"1e290012bfb2_16", .criminal, "构成犯罪的"⟩
theorem rule_1e290012bfb2_16 (x : Evidence) :
    review check_1e290012bfb2_16 x = .criminal ↔ supported check_1e290012bfb2_16 x :=
  supported_iff check_1e290012bfb2_16 x
example : tests check_1e290012bfb2_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十八条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a7b399073dfb_38 : Rule := ⟨"a7b399073dfb_38", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a7b399073dfb_38 (x : Evidence) :
    review check_a7b399073dfb_38 x = .follow ↔ supported check_a7b399073dfb_38 x :=
  supported_iff check_a7b399073dfb_38 x
example : tests check_a7b399073dfb_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7b399073dfb_40 : Rule := ⟨"a7b399073dfb_40", .criminal, "构成犯罪的"⟩
theorem rule_a7b399073dfb_40 (x : Evidence) :
    review check_a7b399073dfb_40 x = .criminal ↔ supported check_a7b399073dfb_40 x :=
  supported_iff check_a7b399073dfb_40 x
example : tests check_a7b399073dfb_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1979440c2432_15 : Rule := ⟨"1979440c2432_15", .criminal, "构成犯罪的"⟩
theorem rule_1979440c2432_15 (x : Evidence) :
    review check_1979440c2432_15 x = .criminal ↔ supported check_1979440c2432_15 x :=
  supported_iff check_1979440c2432_15 x
example : tests check_1979440c2432_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b43cc60864e_67 : Rule := ⟨"7b43cc60864e_67", .criminal, "构成犯罪的"⟩
theorem rule_7b43cc60864e_67 (x : Evidence) :
    review check_7b43cc60864e_67 x = .criminal ↔ supported check_7b43cc60864e_67 x :=
  supported_iff check_7b43cc60864e_67 x
example : tests check_7b43cc60864e_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03b79c1e8901_31 : Rule := ⟨"03b79c1e8901_31", .criminal, "构成犯罪的"⟩
theorem rule_03b79c1e8901_31 (x : Evidence) :
    review check_03b79c1e8901_31 x = .criminal ↔ supported check_03b79c1e8901_31 x :=
  supported_iff check_03b79c1e8901_31 x
example : tests check_03b79c1e8901_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03b79c1e8901_33 : Rule := ⟨"03b79c1e8901_33", .criminal, "构成犯罪的"⟩
theorem rule_03b79c1e8901_33 (x : Evidence) :
    review check_03b79c1e8901_33 x = .criminal ↔ supported check_03b79c1e8901_33 x :=
  supported_iff check_03b79c1e8901_33 x
example : tests check_03b79c1e8901_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c628b85c2c8b_19 : Rule := ⟨"c628b85c2c8b_19", .criminal, "构成犯罪的"⟩
theorem rule_c628b85c2c8b_19 (x : Evidence) :
    review check_c628b85c2c8b_19 x = .criminal ↔ supported check_c628b85c2c8b_19 x :=
  supported_iff check_c628b85c2c8b_19 x
example : tests check_c628b85c2c8b_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c628b85c2c8b_20 : Rule := ⟨"c628b85c2c8b_20", .criminal, "构成犯罪的"⟩
theorem rule_c628b85c2c8b_20 (x : Evidence) :
    review check_c628b85c2c8b_20 x = .criminal ↔ supported check_c628b85c2c8b_20 x :=
  supported_iff check_c628b85c2c8b_20 x
example : tests check_c628b85c2c8b_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_25f57fdafde8_39 : Rule := ⟨"25f57fdafde8_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_25f57fdafde8_39 (x : Evidence) :
    review check_25f57fdafde8_39 x = .follow ↔ supported check_25f57fdafde8_39 x :=
  supported_iff check_25f57fdafde8_39 x
example : tests check_25f57fdafde8_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25f57fdafde8_43 : Rule := ⟨"25f57fdafde8_43", .criminal, "构成犯罪的"⟩
theorem rule_25f57fdafde8_43 (x : Evidence) :
    review check_25f57fdafde8_43 x = .criminal ↔ supported check_25f57fdafde8_43 x :=
  supported_iff check_25f57fdafde8_43 x
example : tests check_25f57fdafde8_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第三十二条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b3096f3b2d62_32 : Rule := ⟨"b3096f3b2d62_32", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b3096f3b2d62_32 (x : Evidence) :
    review check_b3096f3b2d62_32 x = .follow ↔ supported check_b3096f3b2d62_32 x :=
  supported_iff check_b3096f3b2d62_32 x
example : tests check_b3096f3b2d62_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3096f3b2d62_36 : Rule := ⟨"b3096f3b2d62_36", .criminal, "构成犯罪的"⟩
theorem rule_b3096f3b2d62_36 (x : Evidence) :
    review check_b3096f3b2d62_36 x = .criminal ↔ supported check_b3096f3b2d62_36 x :=
  supported_iff check_b3096f3b2d62_36 x
example : tests check_b3096f3b2d62_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3096f3b2d62_38 : Rule := ⟨"b3096f3b2d62_38", .criminal, "构成犯罪的"⟩
theorem rule_b3096f3b2d62_38 (x : Evidence) :
    review check_b3096f3b2d62_38 x = .criminal ↔ supported check_b3096f3b2d62_38 x :=
  supported_iff check_b3096f3b2d62_38 x
example : tests check_b3096f3b2d62_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_29311054c9b5_34 : Rule := ⟨"29311054c9b5_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_29311054c9b5_34 (x : Evidence) :
    review check_29311054c9b5_34 x = .follow ↔ supported check_29311054c9b5_34 x :=
  supported_iff check_29311054c9b5_34 x
example : tests check_29311054c9b5_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29311054c9b5_39 : Rule := ⟨"29311054c9b5_39", .criminal, "构成犯罪的"⟩
theorem rule_29311054c9b5_39 (x : Evidence) :
    review check_29311054c9b5_39 x = .criminal ↔ supported check_29311054c9b5_39 x :=
  supported_iff check_29311054c9b5_39 x
example : tests check_29311054c9b5_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_563a7d952d40_54 : Rule := ⟨"563a7d952d40_54", .criminal, "构成犯罪的"⟩
theorem rule_563a7d952d40_54 (x : Evidence) :
    review check_563a7d952d40_54 x = .criminal ↔ supported check_563a7d952d40_54 x :=
  supported_iff check_563a7d952d40_54 x
example : tests check_563a7d952d40_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d57f67a8d2c5_41 : Rule := ⟨"d57f67a8d2c5_41", .criminal, "构成犯罪的"⟩
theorem rule_d57f67a8d2c5_41 (x : Evidence) :
    review check_d57f67a8d2c5_41 x = .criminal ↔ supported check_d57f67a8d2c5_41 x :=
  supported_iff check_d57f67a8d2c5_41 x
example : tests check_d57f67a8d2c5_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d57f67a8d2c5_42 : Rule := ⟨"d57f67a8d2c5_42", .criminal, "构成犯罪的"⟩
theorem rule_d57f67a8d2c5_42 (x : Evidence) :
    review check_d57f67a8d2c5_42 x = .criminal ↔ supported check_d57f67a8d2c5_42 x :=
  supported_iff check_d57f67a8d2c5_42 x
example : tests check_d57f67a8d2c5_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db2744900f6b_31 : Rule := ⟨"db2744900f6b_31", .criminal, "构成犯罪的"⟩
theorem rule_db2744900f6b_31 (x : Evidence) :
    review check_db2744900f6b_31 x = .criminal ↔ supported check_db2744900f6b_31 x :=
  supported_iff check_db2744900f6b_31 x
example : tests check_db2744900f6b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_a9d12d9a9870_38 : Rule := ⟨"a9d12d9a9870_38", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_a9d12d9a9870_38 (x : Evidence) :
    review check_a9d12d9a9870_38 x = .follow ↔ supported check_a9d12d9a9870_38 x :=
  supported_iff check_a9d12d9a9870_38 x
example : tests check_a9d12d9a9870_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9d12d9a9870_42 : Rule := ⟨"a9d12d9a9870_42", .criminal, "构成犯罪的"⟩
theorem rule_a9d12d9a9870_42 (x : Evidence) :
    review check_a9d12d9a9870_42 x = .criminal ↔ supported check_a9d12d9a9870_42 x :=
  supported_iff check_a9d12d9a9870_42 x
example : tests check_a9d12d9a9870_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9d12d9a9870_43 : Rule := ⟨"a9d12d9a9870_43", .criminal, "构成犯罪的"⟩
theorem rule_a9d12d9a9870_43 (x : Evidence) :
    review check_a9d12d9a9870_43 x = .criminal ↔ supported check_a9d12d9a9870_43 x :=
  supported_iff check_a9d12d9a9870_43 x
example : tests check_a9d12d9a9870_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4b6be2c98b9b_24 : Rule := ⟨"4b6be2c98b9b_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4b6be2c98b9b_24 (x : Evidence) :
    review check_4b6be2c98b9b_24 x = .follow ↔ supported check_4b6be2c98b9b_24 x :=
  supported_iff check_4b6be2c98b9b_24 x
example : tests check_4b6be2c98b9b_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b6be2c98b9b_30 : Rule := ⟨"4b6be2c98b9b_30", .criminal, "构成犯罪的"⟩
theorem rule_4b6be2c98b9b_30 (x : Evidence) :
    review check_4b6be2c98b9b_30 x = .criminal ↔ supported check_4b6be2c98b9b_30 x :=
  supported_iff check_4b6be2c98b9b_30 x
example : tests check_4b6be2c98b9b_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二十八条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_148c18c0bd02_28 : Rule := ⟨"148c18c0bd02_28", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_148c18c0bd02_28 (x : Evidence) :
    review check_148c18c0bd02_28 x = .follow ↔ supported check_148c18c0bd02_28 x :=
  supported_iff check_148c18c0bd02_28 x
example : tests check_148c18c0bd02_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第三十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_148c18c0bd02_30 : Rule := ⟨"148c18c0bd02_30", .judicial, "构成犯罪的"⟩
theorem rule_148c18c0bd02_30 (x : Evidence) :
    review check_148c18c0bd02_30 x = .judicial ↔ supported check_148c18c0bd02_30 x :=
  supported_iff check_148c18c0bd02_30 x
example : tests check_148c18c0bd02_30 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第三十三条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d6b2df6b6a33_33 : Rule := ⟨"d6b2df6b6a33_33", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d6b2df6b6a33_33 (x : Evidence) :
    review check_d6b2df6b6a33_33 x = .follow ↔ supported check_d6b2df6b6a33_33 x :=
  supported_iff check_d6b2df6b6a33_33 x
example : tests check_d6b2df6b6a33_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6b2df6b6a33_40 : Rule := ⟨"d6b2df6b6a33_40", .criminal, "构成犯罪的"⟩
theorem rule_d6b2df6b6a33_40 (x : Evidence) :
    review check_d6b2df6b6a33_40 x = .criminal ↔ supported check_d6b2df6b6a33_40 x :=
  supported_iff check_d6b2df6b6a33_40 x
example : tests check_d6b2df6b6a33_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市寿山石雕刻技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_23bec4089733_26 : Rule := ⟨"23bec4089733_26", .criminal, "构成犯罪的"⟩
theorem rule_23bec4089733_26 (x : Evidence) :
    review check_23bec4089733_26 x = .criminal ↔ supported check_23bec4089733_26 x :=
  supported_iff check_23bec4089733_26 x
example : tests check_23bec4089733_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第三十条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_37220ab34002_30 : Rule := ⟨"37220ab34002_30", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_37220ab34002_30 (x : Evidence) :
    review check_37220ab34002_30 x = .follow ↔ supported check_37220ab34002_30 x :=
  supported_iff check_37220ab34002_30 x
example : tests check_37220ab34002_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37220ab34002_39 : Rule := ⟨"37220ab34002_39", .criminal, "构成犯罪的"⟩
theorem rule_37220ab34002_39 (x : Evidence) :
    review check_37220ab34002_39 x = .criminal ↔ supported check_37220ab34002_39 x :=
  supported_iff check_37220ab34002_39 x
example : tests check_37220ab34002_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_37220ab34002_40 : Rule := ⟨"37220ab34002_40", .criminal, "构成犯罪的"⟩
theorem rule_37220ab34002_40 (x : Evidence) :
    review check_37220ab34002_40 x = .criminal ↔ supported check_37220ab34002_40 x :=
  supported_iff check_37220ab34002_40 x
example : tests check_37220ab34002_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30e244866e2f_24 : Rule := ⟨"30e244866e2f_24", .criminal, "构成犯罪的"⟩
theorem rule_30e244866e2f_24 (x : Evidence) :
    review check_30e244866e2f_24 x = .criminal ↔ supported check_30e244866e2f_24 x :=
  supported_iff check_30e244866e2f_24 x
example : tests check_30e244866e2f_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4ed72f05a64_27 : Rule := ⟨"f4ed72f05a64_27", .criminal, "构成犯罪的"⟩
theorem rule_f4ed72f05a64_27 (x : Evidence) :
    review check_f4ed72f05a64_27 x = .criminal ↔ supported check_f4ed72f05a64_27 x :=
  supported_iff check_f4ed72f05a64_27 x
example : tests check_f4ed72f05a64_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3f0046e0a4e_41 : Rule := ⟨"b3f0046e0a4e_41", .criminal, "构成犯罪的"⟩
theorem rule_b3f0046e0a4e_41 (x : Evidence) :
    review check_b3f0046e0a4e_41 x = .criminal ↔ supported check_b3f0046e0a4e_41 x :=
  supported_iff check_b3f0046e0a4e_41 x
example : tests check_b3f0046e0a4e_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十八条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f727615c6232_28 : Rule := ⟨"f727615c6232_28", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f727615c6232_28 (x : Evidence) :
    review check_f727615c6232_28 x = .follow ↔ supported check_f727615c6232_28 x :=
  supported_iff check_f727615c6232_28 x
example : tests check_f727615c6232_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f727615c6232_31 : Rule := ⟨"f727615c6232_31", .criminal, "构成犯罪的"⟩
theorem rule_f727615c6232_31 (x : Evidence) :
    review check_f727615c6232_31 x = .criminal ↔ supported check_f727615c6232_31 x :=
  supported_iff check_f727615c6232_31 x
example : tests check_f727615c6232_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f90cb62a7e56_41 : Rule := ⟨"f90cb62a7e56_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f90cb62a7e56_41 (x : Evidence) :
    review check_f90cb62a7e56_41 x = .follow ↔ supported check_f90cb62a7e56_41 x :=
  supported_iff check_f90cb62a7e56_41 x
example : tests check_f90cb62a7e56_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f90cb62a7e56_46 : Rule := ⟨"f90cb62a7e56_46", .criminal, "构成犯罪的"⟩
theorem rule_f90cb62a7e56_46 (x : Evidence) :
    review check_f90cb62a7e56_46 x = .criminal ↔ supported check_f90cb62a7e56_46 x :=
  supported_iff check_f90cb62a7e56_46 x
example : tests check_f90cb62a7e56_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十六条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f0340ce2a788_16 : Rule := ⟨"f0340ce2a788_16", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f0340ce2a788_16 (x : Evidence) :
    review check_f0340ce2a788_16 x = .follow ↔ supported check_f0340ce2a788_16 x :=
  supported_iff check_f0340ce2a788_16 x
example : tests check_f0340ce2a788_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0340ce2a788_17 : Rule := ⟨"f0340ce2a788_17", .criminal, "构成犯罪的"⟩
theorem rule_f0340ce2a788_17 (x : Evidence) :
    review check_f0340ce2a788_17 x = .criminal ↔ supported check_f0340ce2a788_17 x :=
  supported_iff check_f0340ce2a788_17 x
example : tests check_f0340ce2a788_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市气象灾害防御重点单位管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0340ce2a788_18 : Rule := ⟨"f0340ce2a788_18", .criminal, "构成犯罪的"⟩
theorem rule_f0340ce2a788_18 (x : Evidence) :
    review check_f0340ce2a788_18 x = .criminal ↔ supported check_f0340ce2a788_18 x :=
  supported_iff check_f0340ce2a788_18 x
example : tests check_f0340ce2a788_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a1923a44b40_30 : Rule := ⟨"2a1923a44b40_30", .criminal, "构成犯罪的"⟩
theorem rule_2a1923a44b40_30 (x : Evidence) :
    review check_2a1923a44b40_30 x = .criminal ↔ supported check_2a1923a44b40_30 x :=
  supported_iff check_2a1923a44b40_30 x
example : tests check_2a1923a44b40_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a1923a44b40_36 : Rule := ⟨"2a1923a44b40_36", .criminal, "构成犯罪的"⟩
theorem rule_2a1923a44b40_36 (x : Evidence) :
    review check_2a1923a44b40_36 x = .criminal ↔ supported check_2a1923a44b40_36 x :=
  supported_iff check_2a1923a44b40_36 x
example : tests check_2a1923a44b40_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第二十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_934be0f954a0_23 : Rule := ⟨"934be0f954a0_23", .judicial, "构成犯罪的"⟩
theorem rule_934be0f954a0_23 (x : Evidence) :
    review check_934be0f954a0_23 x = .judicial ↔ supported check_934be0f954a0_23 x :=
  supported_iff check_934be0f954a0_23 x
example : tests check_934be0f954a0_23 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第三十条（节选）　对违反本条例的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_04200050cec4_30 : Rule := ⟨"04200050cec4_30", .regulations, "对违反本条例的其他行为，法律、法规已有规定的"⟩
theorem rule_04200050cec4_30 (x : Evidence) :
    review check_04200050cec4_30 x = .follow ↔ supported check_04200050cec4_30 x :=
  supported_iff check_04200050cec4_30 x
example : tests check_04200050cec4_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04200050cec4_31 : Rule := ⟨"04200050cec4_31", .criminal, "构成犯罪的"⟩
theorem rule_04200050cec4_31 (x : Evidence) :
    review check_04200050cec4_31 x = .criminal ↔ supported check_04200050cec4_31 x :=
  supported_iff check_04200050cec4_31 x
example : tests check_04200050cec4_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_229fb5a4feb6_47 : Rule := ⟨"229fb5a4feb6_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_229fb5a4feb6_47 (x : Evidence) :
    review check_229fb5a4feb6_47 x = .follow ↔ supported check_229fb5a4feb6_47 x :=
  supported_iff check_229fb5a4feb6_47 x
example : tests check_229fb5a4feb6_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_229fb5a4feb6_51 : Rule := ⟨"229fb5a4feb6_51", .criminal, "构成犯罪的"⟩
theorem rule_229fb5a4feb6_51 (x : Evidence) :
    review check_229fb5a4feb6_51 x = .criminal ↔ supported check_229fb5a4feb6_51 x :=
  supported_iff check_229fb5a4feb6_51 x
example : tests check_229fb5a4feb6_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第四十五条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_31bbeea1599a_45 : Rule := ⟨"31bbeea1599a_45", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_31bbeea1599a_45 (x : Evidence) :
    review check_31bbeea1599a_45 x = .follow ↔ supported check_31bbeea1599a_45 x :=
  supported_iff check_31bbeea1599a_45 x
example : tests check_31bbeea1599a_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31bbeea1599a_50 : Rule := ⟨"31bbeea1599a_50", .criminal, "构成犯罪的"⟩
theorem rule_31bbeea1599a_50 (x : Evidence) :
    review check_31bbeea1599a_50 x = .criminal ↔ supported check_31bbeea1599a_50 x :=
  supported_iff check_31bbeea1599a_50 x
example : tests check_31bbeea1599a_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f7489d76a3d3_53 : Rule := ⟨"f7489d76a3d3_53", .criminal, "构成犯罪的"⟩
theorem rule_f7489d76a3d3_53 (x : Evidence) :
    review check_f7489d76a3d3_53 x = .criminal ↔ supported check_f7489d76a3d3_53 x :=
  supported_iff check_f7489d76a3d3_53 x
example : tests check_f7489d76a3d3_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25865606be1a_28 : Rule := ⟨"25865606be1a_28", .criminal, "构成犯罪的"⟩
theorem rule_25865606be1a_28 (x : Evidence) :
    review check_25865606be1a_28 x = .criminal ↔ supported check_25865606be1a_28 x :=
  supported_iff check_25865606be1a_28 x
example : tests check_25865606be1a_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市绿化保护带若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264
原文节选
第二十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f7de1b83eb1d_20 : Rule := ⟨"f7de1b83eb1d_20", .judicial, "构成犯罪的"⟩
theorem rule_f7de1b83eb1d_20 (x : Evidence) :
    review check_f7de1b83eb1d_20 x = .judicial ↔ supported check_f7de1b83eb1d_20 x :=
  supported_iff check_f7de1b83eb1d_20 x
example : tests check_f7de1b83eb1d_20 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第二十五条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d7bf4fdee09a_25 : Rule := ⟨"d7bf4fdee09a_25", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d7bf4fdee09a_25 (x : Evidence) :
    review check_d7bf4fdee09a_25 x = .follow ↔ supported check_d7bf4fdee09a_25 x :=
  supported_iff check_d7bf4fdee09a_25 x
example : tests check_d7bf4fdee09a_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7bf4fdee09a_26 : Rule := ⟨"d7bf4fdee09a_26", .criminal, "构成犯罪的"⟩
theorem rule_d7bf4fdee09a_26 (x : Evidence) :
    review check_d7bf4fdee09a_26 x = .criminal ↔ supported check_d7bf4fdee09a_26 x :=
  supported_iff check_d7bf4fdee09a_26 x
example : tests check_d7bf4fdee09a_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市脱胎漆器技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ad1c08051fc_24 : Rule := ⟨"2ad1c08051fc_24", .criminal, "构成犯罪的"⟩
theorem rule_2ad1c08051fc_24 (x : Evidence) :
    review check_2ad1c08051fc_24 x = .criminal ↔ supported check_2ad1c08051fc_24 x :=
  supported_iff check_2ad1c08051fc_24 x
example : tests check_2ad1c08051fc_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_32a5609c54be_22 : Rule := ⟨"32a5609c54be_22", .judicial, "构成犯罪的"⟩
theorem rule_32a5609c54be_22 (x : Evidence) :
    review check_32a5609c54be_22 x = .judicial ↔ supported check_32a5609c54be_22 x :=
  supported_iff check_32a5609c54be_22 x
example : tests check_32a5609c54be_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_32a5609c54be_25 : Rule := ⟨"32a5609c54be_25", .judicial, "构成犯罪的"⟩
theorem rule_32a5609c54be_25 (x : Evidence) :
    review check_32a5609c54be_25 x = .judicial ↔ supported check_32a5609c54be_25 x :=
  supported_iff check_32a5609c54be_25 x
example : tests check_32a5609c54be_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_32a5609c54be_29 : Rule := ⟨"32a5609c54be_29", .judicial, "构成犯罪的"⟩
theorem rule_32a5609c54be_29 (x : Evidence) :
    review check_32a5609c54be_29 x = .judicial ↔ supported check_32a5609c54be_29 x :=
  supported_iff check_32a5609c54be_29 x
example : tests check_32a5609c54be_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1c8ed7b74ac_54 : Rule := ⟨"c1c8ed7b74ac_54", .criminal, "构成犯罪的"⟩
theorem rule_c1c8ed7b74ac_54 (x : Evidence) :
    review check_c1c8ed7b74ac_54 x = .criminal ↔ supported check_c1c8ed7b74ac_54 x :=
  supported_iff check_c1c8ed7b74ac_54 x
example : tests check_c1c8ed7b74ac_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c1c8ed7b74ac_55 : Rule := ⟨"c1c8ed7b74ac_55", .criminal, "构成犯罪的"⟩
theorem rule_c1c8ed7b74ac_55 (x : Evidence) :
    review check_c1c8ed7b74ac_55 x = .criminal ↔ supported check_c1c8ed7b74ac_55 x :=
  supported_iff check_c1c8ed7b74ac_55 x
example : tests check_c1c8ed7b74ac_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_458bcebead27_23 : Rule := ⟨"458bcebead27_23", .criminal, "构成犯罪的"⟩
theorem rule_458bcebead27_23 (x : Evidence) :
    review check_458bcebead27_23 x = .criminal ↔ supported check_458bcebead27_23 x :=
  supported_iff check_458bcebead27_23 x
example : tests check_458bcebead27_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市闽菜技艺文化保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00618cc66b09_21 : Rule := ⟨"00618cc66b09_21", .criminal, "构成犯罪的"⟩
theorem rule_00618cc66b09_21 (x : Evidence) :
    review check_00618cc66b09_21 x = .criminal ↔ supported check_00618cc66b09_21 x :=
  supported_iff check_00618cc66b09_21 x
example : tests check_00618cc66b09_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4bce5fd1a53_28 : Rule := ⟨"d4bce5fd1a53_28", .criminal, "构成犯罪的"⟩
theorem rule_d4bce5fd1a53_28 (x : Evidence) :
    review check_d4bce5fd1a53_28 x = .criminal ↔ supported check_d4bce5fd1a53_28 x :=
  supported_iff check_d4bce5fd1a53_28 x
example : tests check_d4bce5fd1a53_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第二十五条（节选）　违反本规定的其他行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_f3a21e21da68_25 : Rule := ⟨"f3a21e21da68_25", .regulations, "违反本规定的其他行为，法律、法规有规定的"⟩
theorem rule_f3a21e21da68_25 (x : Evidence) :
    review check_f3a21e21da68_25 x = .follow ↔ supported check_f3a21e21da68_25 x :=
  supported_iff check_f3a21e21da68_25 x
example : tests check_f3a21e21da68_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3a21e21da68_26 : Rule := ⟨"f3a21e21da68_26", .criminal, "构成犯罪的"⟩
theorem rule_f3a21e21da68_26 (x : Evidence) :
    review check_f3a21e21da68_26 x = .criminal ↔ supported check_f3a21e21da68_26 x :=
  supported_iff check_f3a21e21da68_26 x
example : tests check_f3a21e21da68_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3bb53ac0bd19_20 : Rule := ⟨"3bb53ac0bd19_20", .criminal, "构成犯罪的"⟩
theorem rule_3bb53ac0bd19_20 (x : Evidence) :
    review check_3bb53ac0bd19_20 x = .criminal ↔ supported check_3bb53ac0bd19_20 x :=
  supported_iff check_3bb53ac0bd19_20 x
example : tests check_3bb53ac0bd19_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3bb53ac0bd19_21 : Rule := ⟨"3bb53ac0bd19_21", .criminal, "构成犯罪的"⟩
theorem rule_3bb53ac0bd19_21 (x : Evidence) :
    review check_3bb53ac0bd19_21 x = .criminal ↔ supported check_3bb53ac0bd19_21 x :=
  supported_iff check_3bb53ac0bd19_21 x
example : tests check_3bb53ac0bd19_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州市食用农产品质量安全管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f6bc89bb9f93_27 : Rule := ⟨"f6bc89bb9f93_27", .criminal, "构成犯罪的"⟩
theorem rule_f6bc89bb9f93_27 (x : Evidence) :
    review check_f6bc89bb9f93_27 x = .criminal ↔ supported check_f6bc89bb9f93_27 x :=
  supported_iff check_f6bc89bb9f93_27 x
example : tests check_f6bc89bb9f93_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福州长乐国际机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e74110da441e_34 : Rule := ⟨"e74110da441e_34", .criminal, "构成犯罪的"⟩
theorem rule_e74110da441e_34 (x : Evidence) :
    review check_e74110da441e_34 x = .criminal ↔ supported check_e74110da441e_34 x :=
  supported_iff check_e74110da441e_34 x
example : tests check_e74110da441e_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
