import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd907d978046_42 : Rule := ⟨"bd907d978046_42", .criminal, "构成犯罪的"⟩
theorem rule_bd907d978046_42 (x : Evidence) :
    review check_bd907d978046_42 x = .criminal ↔ supported check_bd907d978046_42 x :=
  supported_iff check_bd907d978046_42 x
example : tests check_bd907d978046_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81bfcdd69b4b_18 : Rule := ⟨"81bfcdd69b4b_18", .criminal, "构成犯罪的"⟩
theorem rule_81bfcdd69b4b_18 (x : Evidence) :
    review check_81bfcdd69b4b_18 x = .criminal ↔ supported check_81bfcdd69b4b_18 x :=
  supported_iff check_81bfcdd69b4b_18 x
example : tests check_81bfcdd69b4b_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_1ac8ba9c4060_41 : Rule := ⟨"1ac8ba9c4060_41", .criminal, "构成犯罪的"⟩
theorem rule_1ac8ba9c4060_41 (x : Evidence) :
    review check_1ac8ba9c4060_41 x = .criminal ↔ supported check_1ac8ba9c4060_41 x :=
  supported_iff check_1ac8ba9c4060_41 x
example : tests check_1ac8ba9c4060_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e0f9d24a332_16 : Rule := ⟨"8e0f9d24a332_16", .criminal, "构成犯罪的"⟩
theorem rule_8e0f9d24a332_16 (x : Evidence) :
    review check_8e0f9d24a332_16 x = .criminal ↔ supported check_8e0f9d24a332_16 x :=
  supported_iff check_8e0f9d24a332_16 x
example : tests check_8e0f9d24a332_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1feeab2ab626_42 : Rule := ⟨"1feeab2ab626_42", .criminal, "构成犯罪的"⟩
theorem rule_1feeab2ab626_42 (x : Evidence) :
    review check_1feeab2ab626_42 x = .criminal ↔ supported check_1feeab2ab626_42 x :=
  supported_iff check_1feeab2ab626_42 x
example : tests check_1feeab2ab626_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1ab13f06661_29 : Rule := ⟨"b1ab13f06661_29", .criminal, "构成犯罪的"⟩
theorem rule_b1ab13f06661_29 (x : Evidence) :
    review check_b1ab13f06661_29 x = .criminal ↔ supported check_b1ab13f06661_29 x :=
  supported_iff check_b1ab13f06661_29 x
example : tests check_b1ab13f06661_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcf4b47e77f3_17 : Rule := ⟨"fcf4b47e77f3_17", .criminal, "构成犯罪的"⟩
theorem rule_fcf4b47e77f3_17 (x : Evidence) :
    review check_fcf4b47e77f3_17 x = .criminal ↔ supported check_fcf4b47e77f3_17 x :=
  supported_iff check_fcf4b47e77f3_17 x
example : tests check_fcf4b47e77f3_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1a373923578_45 : Rule := ⟨"d1a373923578_45", .criminal, "构成犯罪的"⟩
theorem rule_d1a373923578_45 (x : Evidence) :
    review check_d1a373923578_45 x = .criminal ↔ supported check_d1a373923578_45 x :=
  supported_iff check_d1a373923578_45 x
example : tests check_d1a373923578_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d7b8990ed61_14 : Rule := ⟨"4d7b8990ed61_14", .criminal, "构成犯罪的"⟩
theorem rule_4d7b8990ed61_14 (x : Evidence) :
    review check_4d7b8990ed61_14 x = .criminal ↔ supported check_4d7b8990ed61_14 x :=
  supported_iff check_4d7b8990ed61_14 x
example : tests check_4d7b8990ed61_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d7b8990ed61_20 : Rule := ⟨"4d7b8990ed61_20", .criminal, "构成犯罪的"⟩
theorem rule_4d7b8990ed61_20 (x : Evidence) :
    review check_4d7b8990ed61_20 x = .criminal ↔ supported check_4d7b8990ed61_20 x :=
  supported_iff check_4d7b8990ed61_20 x
example : tests check_4d7b8990ed61_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9305dbd0e8f0_62 : Rule := ⟨"9305dbd0e8f0_62", .criminal, "构成犯罪的"⟩
theorem rule_9305dbd0e8f0_62 (x : Evidence) :
    review check_9305dbd0e8f0_62 x = .criminal ↔ supported check_9305dbd0e8f0_62 x :=
  supported_iff check_9305dbd0e8f0_62 x
example : tests check_9305dbd0e8f0_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9305dbd0e8f0_63 : Rule := ⟨"9305dbd0e8f0_63", .criminal, "构成犯罪的"⟩
theorem rule_9305dbd0e8f0_63 (x : Evidence) :
    review check_9305dbd0e8f0_63 x = .criminal ↔ supported check_9305dbd0e8f0_63 x :=
  supported_iff check_9305dbd0e8f0_63 x
example : tests check_9305dbd0e8f0_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9305dbd0e8f0_65 : Rule := ⟨"9305dbd0e8f0_65", .criminal, "构成犯罪的"⟩
theorem rule_9305dbd0e8f0_65 (x : Evidence) :
    review check_9305dbd0e8f0_65 x = .criminal ↔ supported check_9305dbd0e8f0_65 x :=
  supported_iff check_9305dbd0e8f0_65 x
example : tests check_9305dbd0e8f0_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_501be4bbe817_42 : Rule := ⟨"501be4bbe817_42", .criminal, "构成犯罪的"⟩
theorem rule_501be4bbe817_42 (x : Evidence) :
    review check_501be4bbe817_42 x = .criminal ↔ supported check_501be4bbe817_42 x :=
  supported_iff check_501be4bbe817_42 x
example : tests check_501be4bbe817_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bffa01816302_59 : Rule := ⟨"bffa01816302_59", .criminal, "构成犯罪的"⟩
theorem rule_bffa01816302_59 (x : Evidence) :
    review check_bffa01816302_59 x = .criminal ↔ supported check_bffa01816302_59 x :=
  supported_iff check_bffa01816302_59 x
example : tests check_bffa01816302_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bffa01816302_67 : Rule := ⟨"bffa01816302_67", .criminal, "构成犯罪的"⟩
theorem rule_bffa01816302_67 (x : Evidence) :
    review check_bffa01816302_67 x = .criminal ↔ supported check_bffa01816302_67 x :=
  supported_iff check_bffa01816302_67 x
example : tests check_bffa01816302_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bffa01816302_68 : Rule := ⟨"bffa01816302_68", .criminal, "构成犯罪的"⟩
theorem rule_bffa01816302_68 (x : Evidence) :
    review check_bffa01816302_68 x = .criminal ↔ supported check_bffa01816302_68 x :=
  supported_iff check_bffa01816302_68 x
example : tests check_bffa01816302_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bffa01816302_69 : Rule := ⟨"bffa01816302_69", .criminal, "构成犯罪的"⟩
theorem rule_bffa01816302_69 (x : Evidence) :
    review check_bffa01816302_69 x = .criminal ↔ supported check_bffa01816302_69 x :=
  supported_iff check_bffa01816302_69 x
example : tests check_bffa01816302_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bffa01816302_70 : Rule := ⟨"bffa01816302_70", .criminal, "构成犯罪的"⟩
theorem rule_bffa01816302_70 (x : Evidence) :
    review check_bffa01816302_70 x = .criminal ↔ supported check_bffa01816302_70 x :=
  supported_iff check_bffa01816302_70 x
example : tests check_bffa01816302_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bffa01816302_74 : Rule := ⟨"bffa01816302_74", .criminal, "构成犯罪的"⟩
theorem rule_bffa01816302_74 (x : Evidence) :
    review check_bffa01816302_74 x = .criminal ↔ supported check_bffa01816302_74 x :=
  supported_iff check_bffa01816302_74 x
example : tests check_bffa01816302_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_bffa01816302_75 : Rule := ⟨"bffa01816302_75", .criminal, "构成犯罪的"⟩
theorem rule_bffa01816302_75 (x : Evidence) :
    review check_bffa01816302_75 x = .criminal ↔ supported check_bffa01816302_75 x :=
  supported_iff check_bffa01816302_75 x
example : tests check_bffa01816302_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f33325d45185
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5696afbbb09f_33 : Rule := ⟨"5696afbbb09f_33", .criminal, "构成犯罪的"⟩
theorem rule_5696afbbb09f_33 (x : Evidence) :
    review check_5696afbbb09f_33 x = .criminal ↔ supported check_5696afbbb09f_33 x :=
  supported_iff check_5696afbbb09f_33 x
example : tests check_5696afbbb09f_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_abedd4760fa5_32 : Rule := ⟨"abedd4760fa5_32", .criminal, "构成犯罪的"⟩
theorem rule_abedd4760fa5_32 (x : Evidence) :
    review check_abedd4760fa5_32 x = .criminal ↔ supported check_abedd4760fa5_32 x :=
  supported_iff check_abedd4760fa5_32 x
example : tests check_abedd4760fa5_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b95d4548d2d_43 : Rule := ⟨"4b95d4548d2d_43", .criminal, "构成犯罪的"⟩
theorem rule_4b95d4548d2d_43 (x : Evidence) :
    review check_4b95d4548d2d_43 x = .criminal ↔ supported check_4b95d4548d2d_43 x :=
  supported_iff check_4b95d4548d2d_43 x
example : tests check_4b95d4548d2d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b95d4548d2d_44 : Rule := ⟨"4b95d4548d2d_44", .criminal, "构成犯罪的"⟩
theorem rule_4b95d4548d2d_44 (x : Evidence) :
    review check_4b95d4548d2d_44 x = .criminal ↔ supported check_4b95d4548d2d_44 x :=
  supported_iff check_4b95d4548d2d_44 x
example : tests check_4b95d4548d2d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d2536d2ddb1_44 : Rule := ⟨"4d2536d2ddb1_44", .criminal, "构成犯罪的"⟩
theorem rule_4d2536d2ddb1_44 (x : Evidence) :
    review check_4d2536d2ddb1_44 x = .criminal ↔ supported check_4d2536d2ddb1_44 x :=
  supported_iff check_4d2536d2ddb1_44 x
example : tests check_4d2536d2ddb1_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第三十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_bed1f4886268_31 : Rule := ⟨"bed1f4886268_31", .regulations, "法律、法规另有规定的"⟩
theorem rule_bed1f4886268_31 (x : Evidence) :
    review check_bed1f4886268_31 x = .follow ↔ supported check_bed1f4886268_31 x :=
  supported_iff check_bed1f4886268_31 x
example : tests check_bed1f4886268_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3daff42bd4b6_56 : Rule := ⟨"3daff42bd4b6_56", .criminal, "构成犯罪的"⟩
theorem rule_3daff42bd4b6_56 (x : Evidence) :
    review check_3daff42bd4b6_56 x = .criminal ↔ supported check_3daff42bd4b6_56 x :=
  supported_iff check_3daff42bd4b6_56 x
example : tests check_3daff42bd4b6_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5206f77c34a1_53 : Rule := ⟨"5206f77c34a1_53", .criminal, "构成犯罪的"⟩
theorem rule_5206f77c34a1_53 (x : Evidence) :
    review check_5206f77c34a1_53 x = .criminal ↔ supported check_5206f77c34a1_53 x :=
  supported_iff check_5206f77c34a1_53 x
example : tests check_5206f77c34a1_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dbf913d3f972_46 : Rule := ⟨"dbf913d3f972_46", .criminal, "构成犯罪的"⟩
theorem rule_dbf913d3f972_46 (x : Evidence) :
    review check_dbf913d3f972_46 x = .criminal ↔ supported check_dbf913d3f972_46 x :=
  supported_iff check_dbf913d3f972_46 x
example : tests check_dbf913d3f972_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区棉花质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e91d199f23927
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f236b964ad48_35 : Rule := ⟨"f236b964ad48_35", .criminal, "构成犯罪的"⟩
theorem rule_f236b964ad48_35 (x : Evidence) :
    review check_f236b964ad48_35 x = .criminal ↔ supported check_f236b964ad48_35 x :=
  supported_iff check_f236b964ad48_35 x
example : tests check_f236b964ad48_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8a20a2d4bd7c_56 : Rule := ⟨"8a20a2d4bd7c_56", .judicial, "构成犯罪的"⟩
theorem rule_8a20a2d4bd7c_56 (x : Evidence) :
    review check_8a20a2d4bd7c_56 x = .judicial ↔ supported check_8a20a2d4bd7c_56 x :=
  supported_iff check_8a20a2d4bd7c_56 x
example : tests check_8a20a2d4bd7c_56 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任；
司法机关追究分支
-/
def check_8a20a2d4bd7c_57 : Rule := ⟨"8a20a2d4bd7c_57", .judicial, "构成犯罪的"⟩
theorem rule_8a20a2d4bd7c_57 (x : Evidence) :
    review check_8a20a2d4bd7c_57 x = .judicial ↔ supported check_8a20a2d4bd7c_57 x :=
  supported_iff check_8a20a2d4bd7c_57 x
example : tests check_8a20a2d4bd7c_57 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4345d7e6c99b_34 : Rule := ⟨"4345d7e6c99b_34", .criminal, "构成犯罪的"⟩
theorem rule_4345d7e6c99b_34 (x : Evidence) :
    review check_4345d7e6c99b_34 x = .criminal ↔ supported check_4345d7e6c99b_34 x :=
  supported_iff check_4345d7e6c99b_34 x
example : tests check_4345d7e6c99b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ff48313a194_82 : Rule := ⟨"4ff48313a194_82", .criminal, "构成犯罪的"⟩
theorem rule_4ff48313a194_82 (x : Evidence) :
    review check_4ff48313a194_82 x = .criminal ↔ supported check_4ff48313a194_82 x :=
  supported_iff check_4ff48313a194_82 x
example : tests check_4ff48313a194_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b58c4cce1097_66 : Rule := ⟨"b58c4cce1097_66", .criminal, "构成犯罪的"⟩
theorem rule_b58c4cce1097_66 (x : Evidence) :
    review check_b58c4cce1097_66 x = .criminal ↔ supported check_b58c4cce1097_66 x :=
  supported_iff check_b58c4cce1097_66 x
example : tests check_b58c4cce1097_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2908167ed3f8_41 : Rule := ⟨"2908167ed3f8_41", .criminal, "构成犯罪的"⟩
theorem rule_2908167ed3f8_41 (x : Evidence) :
    review check_2908167ed3f8_41 x = .criminal ↔ supported check_2908167ed3f8_41 x :=
  supported_iff check_2908167ed3f8_41 x
example : tests check_2908167ed3f8_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea2f880d44ee_29 : Rule := ⟨"ea2f880d44ee_29", .criminal, "构成犯罪的"⟩
theorem rule_ea2f880d44ee_29 (x : Evidence) :
    review check_ea2f880d44ee_29 x = .criminal ↔ supported check_ea2f880d44ee_29 x :=
  supported_iff check_ea2f880d44ee_29 x
example : tests check_ea2f880d44ee_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48693efb5448_30 : Rule := ⟨"48693efb5448_30", .criminal, "构成犯罪的"⟩
theorem rule_48693efb5448_30 (x : Evidence) :
    review check_48693efb5448_30 x = .criminal ↔ supported check_48693efb5448_30 x :=
  supported_iff check_48693efb5448_30 x
example : tests check_48693efb5448_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66cf3fe83bc4_52 : Rule := ⟨"66cf3fe83bc4_52", .criminal, "构成犯罪的"⟩
theorem rule_66cf3fe83bc4_52 (x : Evidence) :
    review check_66cf3fe83bc4_52 x = .criminal ↔ supported check_66cf3fe83bc4_52 x :=
  supported_iff check_66cf3fe83bc4_52 x
example : tests check_66cf3fe83bc4_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66cf3fe83bc4_53 : Rule := ⟨"66cf3fe83bc4_53", .criminal, "构成犯罪的"⟩
theorem rule_66cf3fe83bc4_53 (x : Evidence) :
    review check_66cf3fe83bc4_53 x = .criminal ↔ supported check_66cf3fe83bc4_53 x :=
  supported_iff check_66cf3fe83bc4_53 x
example : tests check_66cf3fe83bc4_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_411e0661be46_24 : Rule := ⟨"411e0661be46_24", .criminal, "构成犯罪的"⟩
theorem rule_411e0661be46_24 (x : Evidence) :
    review check_411e0661be46_24 x = .criminal ↔ supported check_411e0661be46_24 x :=
  supported_iff check_411e0661be46_24 x
example : tests check_411e0661be46_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5bd4de48afe_36 : Rule := ⟨"f5bd4de48afe_36", .criminal, "构成犯罪的"⟩
theorem rule_f5bd4de48afe_36 (x : Evidence) :
    review check_f5bd4de48afe_36 x = .criminal ↔ supported check_f5bd4de48afe_36 x :=
  supported_iff check_f5bd4de48afe_36 x
example : tests check_f5bd4de48afe_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff72401dd178_46 : Rule := ⟨"ff72401dd178_46", .criminal, "构成犯罪的"⟩
theorem rule_ff72401dd178_46 (x : Evidence) :
    review check_ff72401dd178_46 x = .criminal ↔ supported check_ff72401dd178_46 x :=
  supported_iff check_ff72401dd178_46 x
example : tests check_ff72401dd178_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2e4a8d84ae6
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ff72401dd178_48 : Rule := ⟨"ff72401dd178_48", .criminal, "构成犯罪的"⟩
theorem rule_ff72401dd178_48 (x : Evidence) :
    review check_ff72401dd178_48 x = .criminal ↔ supported check_ff72401dd178_48 x :=
  supported_iff check_ff72401dd178_48 x
example : tests check_ff72401dd178_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1852eeacfb2_35 : Rule := ⟨"a1852eeacfb2_35", .criminal, "构成犯罪的"⟩
theorem rule_a1852eeacfb2_35 (x : Evidence) :
    review check_a1852eeacfb2_35 x = .criminal ↔ supported check_a1852eeacfb2_35 x :=
  supported_iff check_a1852eeacfb2_35 x
example : tests check_a1852eeacfb2_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2f21b789202_26 : Rule := ⟨"e2f21b789202_26", .criminal, "构成犯罪的"⟩
theorem rule_e2f21b789202_26 (x : Evidence) :
    review check_e2f21b789202_26 x = .criminal ↔ supported check_e2f21b789202_26 x :=
  supported_iff check_e2f21b789202_26 x
example : tests check_e2f21b789202_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_505ecf508649_48 : Rule := ⟨"505ecf508649_48", .criminal, "构成犯罪的"⟩
theorem rule_505ecf508649_48 (x : Evidence) :
    review check_505ecf508649_48 x = .criminal ↔ supported check_505ecf508649_48 x :=
  supported_iff check_505ecf508649_48 x
example : tests check_505ecf508649_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60dd0b435128_51 : Rule := ⟨"60dd0b435128_51", .criminal, "构成犯罪的"⟩
theorem rule_60dd0b435128_51 (x : Evidence) :
    review check_60dd0b435128_51 x = .criminal ↔ supported check_60dd0b435128_51 x :=
  supported_iff check_60dd0b435128_51 x
example : tests check_60dd0b435128_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da3c012ad40b_63 : Rule := ⟨"da3c012ad40b_63", .criminal, "构成犯罪的"⟩
theorem rule_da3c012ad40b_63 (x : Evidence) :
    review check_da3c012ad40b_63 x = .criminal ↔ supported check_da3c012ad40b_63 x :=
  supported_iff check_da3c012ad40b_63 x
example : tests check_da3c012ad40b_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
