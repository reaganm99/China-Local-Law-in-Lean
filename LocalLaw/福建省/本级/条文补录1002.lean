import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3111ea86d4ef_55 : Rule := ⟨"3111ea86d4ef_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3111ea86d4ef_55 (x : Evidence) :
    review check_3111ea86d4ef_55 x = .follow ↔ supported check_3111ea86d4ef_55 x :=
  supported_iff check_3111ea86d4ef_55 x
example : tests check_3111ea86d4ef_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3111ea86d4ef_61 : Rule := ⟨"3111ea86d4ef_61", .criminal, "构成犯罪的"⟩
theorem rule_3111ea86d4ef_61 (x : Evidence) :
    review check_3111ea86d4ef_61 x = .criminal ↔ supported check_3111ea86d4ef_61 x :=
  supported_iff check_3111ea86d4ef_61 x
example : tests check_3111ea86d4ef_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十七条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_7598e0f34fdd_67 : Rule := ⟨"7598e0f34fdd_67", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_7598e0f34fdd_67 (x : Evidence) :
    review check_7598e0f34fdd_67 x = .follow ↔ supported check_7598e0f34fdd_67 x :=
  supported_iff check_7598e0f34fdd_67 x
example : tests check_7598e0f34fdd_67 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第七十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7598e0f34fdd_74 : Rule := ⟨"7598e0f34fdd_74", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7598e0f34fdd_74 (x : Evidence) :
    review check_7598e0f34fdd_74 x = .follow ↔ supported check_7598e0f34fdd_74 x :=
  supported_iff check_7598e0f34fdd_74 x
example : tests check_7598e0f34fdd_74 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2f2ccac6d2cf_34 : Rule := ⟨"2f2ccac6d2cf_34", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2f2ccac6d2cf_34 (x : Evidence) :
    review check_2f2ccac6d2cf_34 x = .follow ↔ supported check_2f2ccac6d2cf_34 x :=
  supported_iff check_2f2ccac6d2cf_34 x
example : tests check_2f2ccac6d2cf_34 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f2ccac6d2cf_36 : Rule := ⟨"2f2ccac6d2cf_36", .criminal, "构成犯罪的"⟩
theorem rule_2f2ccac6d2cf_36 (x : Evidence) :
    review check_2f2ccac6d2cf_36 x = .criminal ↔ supported check_2f2ccac6d2cf_36 x :=
  supported_iff check_2f2ccac6d2cf_36 x
example : tests check_2f2ccac6d2cf_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2f2ccac6d2cf_38 : Rule := ⟨"2f2ccac6d2cf_38", .criminal, "构成犯罪的"⟩
theorem rule_2f2ccac6d2cf_38 (x : Evidence) :
    review check_2f2ccac6d2cf_38 x = .criminal ↔ supported check_2f2ccac6d2cf_38 x :=
  supported_iff check_2f2ccac6d2cf_38 x
example : tests check_2f2ccac6d2cf_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9d12f80c5e90_25 : Rule := ⟨"9d12f80c5e90_25", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9d12f80c5e90_25 (x : Evidence) :
    review check_9d12f80c5e90_25 x = .follow ↔ supported check_9d12f80c5e90_25 x :=
  supported_iff check_9d12f80c5e90_25 x
example : tests check_9d12f80c5e90_25 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d12f80c5e90_31 : Rule := ⟨"9d12f80c5e90_31", .criminal, "构成犯罪的"⟩
theorem rule_9d12f80c5e90_31 (x : Evidence) :
    review check_9d12f80c5e90_31 x = .criminal ↔ supported check_9d12f80c5e90_31 x :=
  supported_iff check_9d12f80c5e90_31 x
example : tests check_9d12f80c5e90_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b2492101078_49 : Rule := ⟨"2b2492101078_49", .criminal, "构成犯罪的"⟩
theorem rule_2b2492101078_49 (x : Evidence) :
    review check_2b2492101078_49 x = .criminal ↔ supported check_2b2492101078_49 x :=
  supported_iff check_2b2492101078_49 x
example : tests check_2b2492101078_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5bae0adced72_18 : Rule := ⟨"5bae0adced72_18", .criminal, "构成犯罪的"⟩
theorem rule_5bae0adced72_18 (x : Evidence) :
    review check_5bae0adced72_18 x = .criminal ↔ supported check_5bae0adced72_18 x :=
  supported_iff check_5bae0adced72_18 x
example : tests check_5bae0adced72_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5bae0adced72_20 : Rule := ⟨"5bae0adced72_20", .criminal, "构成犯罪的"⟩
theorem rule_5bae0adced72_20 (x : Evidence) :
    review check_5bae0adced72_20 x = .criminal ↔ supported check_5bae0adced72_20 x :=
  supported_iff check_5bae0adced72_20 x
example : tests check_5bae0adced72_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b68f96ee18c7_56 : Rule := ⟨"b68f96ee18c7_56", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b68f96ee18c7_56 (x : Evidence) :
    review check_b68f96ee18c7_56 x = .follow ↔ supported check_b68f96ee18c7_56 x :=
  supported_iff check_b68f96ee18c7_56 x
example : tests check_b68f96ee18c7_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2cd644869775_41 : Rule := ⟨"2cd644869775_41", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2cd644869775_41 (x : Evidence) :
    review check_2cd644869775_41 x = .follow ↔ supported check_2cd644869775_41 x :=
  supported_iff check_2cd644869775_41 x
example : tests check_2cd644869775_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2cd644869775_45 : Rule := ⟨"2cd644869775_45", .criminal, "构成犯罪的"⟩
theorem rule_2cd644869775_45 (x : Evidence) :
    review check_2cd644869775_45 x = .criminal ↔ supported check_2cd644869775_45 x :=
  supported_iff check_2cd644869775_45 x
example : tests check_2cd644869775_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_a068e8f87dec_33 : Rule := ⟨"a068e8f87dec_33", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_a068e8f87dec_33 (x : Evidence) :
    review check_a068e8f87dec_33 x = .follow ↔ supported check_a068e8f87dec_33 x :=
  supported_iff check_a068e8f87dec_33 x
example : tests check_a068e8f87dec_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c9b5488f0aca_29 : Rule := ⟨"c9b5488f0aca_29", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c9b5488f0aca_29 (x : Evidence) :
    review check_c9b5488f0aca_29 x = .follow ↔ supported check_c9b5488f0aca_29 x :=
  supported_iff check_c9b5488f0aca_29 x
example : tests check_c9b5488f0aca_29 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c9b5488f0aca_35 : Rule := ⟨"c9b5488f0aca_35", .criminal, "构成犯罪的"⟩
theorem rule_c9b5488f0aca_35 (x : Evidence) :
    review check_c9b5488f0aca_35 x = .criminal ↔ supported check_c9b5488f0aca_35 x :=
  supported_iff check_c9b5488f0aca_35 x
example : tests check_c9b5488f0aca_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_5ca802163610_59 : Rule := ⟨"5ca802163610_59", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_5ca802163610_59 (x : Evidence) :
    review check_5ca802163610_59 x = .follow ↔ supported check_5ca802163610_59 x :=
  supported_iff check_5ca802163610_59 x
example : tests check_5ca802163610_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ca802163610_65 : Rule := ⟨"5ca802163610_65", .criminal, "构成犯罪的"⟩
theorem rule_5ca802163610_65 (x : Evidence) :
    review check_5ca802163610_65 x = .criminal ↔ supported check_5ca802163610_65 x :=
  supported_iff check_5ca802163610_65 x
example : tests check_5ca802163610_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f310a655a25c_42 : Rule := ⟨"f310a655a25c_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f310a655a25c_42 (x : Evidence) :
    review check_f310a655a25c_42 x = .follow ↔ supported check_f310a655a25c_42 x :=
  supported_iff check_f310a655a25c_42 x
example : tests check_f310a655a25c_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f310a655a25c_44 : Rule := ⟨"f310a655a25c_44", .criminal, "构成犯罪的"⟩
theorem rule_f310a655a25c_44 (x : Evidence) :
    review check_f310a655a25c_44 x = .criminal ↔ supported check_f310a655a25c_44 x :=
  supported_iff check_f310a655a25c_44 x
example : tests check_f310a655a25c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f310a655a25c_46 : Rule := ⟨"f310a655a25c_46", .criminal, "构成犯罪的"⟩
theorem rule_f310a655a25c_46 (x : Evidence) :
    review check_f310a655a25c_46 x = .criminal ↔ supported check_f310a655a25c_46 x :=
  supported_iff check_f310a655a25c_46 x
example : tests check_f310a655a25c_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d90097a694d_34 : Rule := ⟨"5d90097a694d_34", .criminal, "构成犯罪的"⟩
theorem rule_5d90097a694d_34 (x : Evidence) :
    review check_5d90097a694d_34 x = .criminal ↔ supported check_5d90097a694d_34 x :=
  supported_iff check_5d90097a694d_34 x
example : tests check_5d90097a694d_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f2574a4b8563_25 : Rule := ⟨"f2574a4b8563_25", .regulations, "法律、法规另有规定的"⟩
theorem rule_f2574a4b8563_25 (x : Evidence) :
    review check_f2574a4b8563_25 x = .follow ↔ supported check_f2574a4b8563_25 x :=
  supported_iff check_f2574a4b8563_25 x
example : tests check_f2574a4b8563_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2574a4b8563_48 : Rule := ⟨"f2574a4b8563_48", .criminal, "构成犯罪的"⟩
theorem rule_f2574a4b8563_48 (x : Evidence) :
    review check_f2574a4b8563_48 x = .criminal ↔ supported check_f2574a4b8563_48 x :=
  supported_iff check_f2574a4b8563_48 x
example : tests check_f2574a4b8563_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2a297d8fe7c6_28 : Rule := ⟨"2a297d8fe7c6_28", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2a297d8fe7c6_28 (x : Evidence) :
    review check_2a297d8fe7c6_28 x = .follow ↔ supported check_2a297d8fe7c6_28 x :=
  supported_iff check_2a297d8fe7c6_28 x
example : tests check_2a297d8fe7c6_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a297d8fe7c6_36 : Rule := ⟨"2a297d8fe7c6_36", .criminal, "构成犯罪的"⟩
theorem rule_2a297d8fe7c6_36 (x : Evidence) :
    review check_2a297d8fe7c6_36 x = .criminal ↔ supported check_2a297d8fe7c6_36 x :=
  supported_iff check_2a297d8fe7c6_36 x
example : tests check_2a297d8fe7c6_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_827a225daf50_35 : Rule := ⟨"827a225daf50_35", .criminal, "构成犯罪的"⟩
theorem rule_827a225daf50_35 (x : Evidence) :
    review check_827a225daf50_35 x = .criminal ↔ supported check_827a225daf50_35 x :=
  supported_iff check_827a225daf50_35 x
example : tests check_827a225daf50_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_827a225daf50_37 : Rule := ⟨"827a225daf50_37", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_827a225daf50_37 (x : Evidence) :
    review check_827a225daf50_37 x = .follow ↔ supported check_827a225daf50_37 x :=
  supported_iff check_827a225daf50_37 x
example : tests check_827a225daf50_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6753008d634f
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94ce44fbded7_60 : Rule := ⟨"94ce44fbded7_60", .criminal, "构成犯罪的"⟩
theorem rule_94ce44fbded7_60 (x : Evidence) :
    review check_94ce44fbded7_60 x = .criminal ↔ supported check_94ce44fbded7_60 x :=
  supported_iff check_94ce44fbded7_60 x
example : tests check_94ce44fbded7_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第六十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_ef8e53219b83_60 : Rule := ⟨"ef8e53219b83_60", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_ef8e53219b83_60 (x : Evidence) :
    review check_ef8e53219b83_60 x = .follow ↔ supported check_ef8e53219b83_60 x :=
  supported_iff check_ef8e53219b83_60 x
example : tests check_ef8e53219b83_60 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ef8e53219b83_70 : Rule := ⟨"ef8e53219b83_70", .criminal, "构成犯罪的"⟩
theorem rule_ef8e53219b83_70 (x : Evidence) :
    review check_ef8e53219b83_70 x = .criminal ↔ supported check_ef8e53219b83_70 x :=
  supported_iff check_ef8e53219b83_70 x
example : tests check_ef8e53219b83_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e15f6fdb746a_43 : Rule := ⟨"e15f6fdb746a_43", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e15f6fdb746a_43 (x : Evidence) :
    review check_e15f6fdb746a_43 x = .follow ↔ supported check_e15f6fdb746a_43 x :=
  supported_iff check_e15f6fdb746a_43 x
example : tests check_e15f6fdb746a_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_34bc449f8e32_35 : Rule := ⟨"34bc449f8e32_35", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_34bc449f8e32_35 (x : Evidence) :
    review check_34bc449f8e32_35 x = .follow ↔ supported check_34bc449f8e32_35 x :=
  supported_iff check_34bc449f8e32_35 x
example : tests check_34bc449f8e32_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1289ae3a3fe4_61 : Rule := ⟨"1289ae3a3fe4_61", .criminal, "构成犯罪的"⟩
theorem rule_1289ae3a3fe4_61 (x : Evidence) :
    review check_1289ae3a3fe4_61 x = .criminal ↔ supported check_1289ae3a3fe4_61 x :=
  supported_iff check_1289ae3a3fe4_61 x
example : tests check_1289ae3a3fe4_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_52156570acf2_75 : Rule := ⟨"52156570acf2_75", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_52156570acf2_75 (x : Evidence) :
    review check_52156570acf2_75 x = .follow ↔ supported check_52156570acf2_75 x :=
  supported_iff check_52156570acf2_75 x
example : tests check_52156570acf2_75 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第八十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52156570acf2_86 : Rule := ⟨"52156570acf2_86", .criminal, "构成犯罪的"⟩
theorem rule_52156570acf2_86 (x : Evidence) :
    review check_52156570acf2_86 x = .criminal ↔ supported check_52156570acf2_86 x :=
  supported_iff check_52156570acf2_86 x
example : tests check_52156570acf2_86 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f61940fa982d_42 : Rule := ⟨"f61940fa982d_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f61940fa982d_42 (x : Evidence) :
    review check_f61940fa982d_42 x = .follow ↔ supported check_f61940fa982d_42 x :=
  supported_iff check_f61940fa982d_42 x
example : tests check_f61940fa982d_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f61940fa982d_54 : Rule := ⟨"f61940fa982d_54", .criminal, "构成犯罪的"⟩
theorem rule_f61940fa982d_54 (x : Evidence) :
    review check_f61940fa982d_54 x = .criminal ↔ supported check_f61940fa982d_54 x :=
  supported_iff check_f61940fa982d_54 x
example : tests check_f61940fa982d_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_87af5dab2e76_23 : Rule := ⟨"87af5dab2e76_23", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_87af5dab2e76_23 (x : Evidence) :
    review check_87af5dab2e76_23 x = .follow ↔ supported check_87af5dab2e76_23 x :=
  supported_iff check_87af5dab2e76_23 x
example : tests check_87af5dab2e76_23 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4396bc09c9d_45 : Rule := ⟨"f4396bc09c9d_45", .criminal, "构成犯罪的"⟩
theorem rule_f4396bc09c9d_45 (x : Evidence) :
    review check_f4396bc09c9d_45 x = .criminal ↔ supported check_f4396bc09c9d_45 x :=
  supported_iff check_f4396bc09c9d_45 x
example : tests check_f4396bc09c9d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4396bc09c9d_47 : Rule := ⟨"f4396bc09c9d_47", .criminal, "构成犯罪的"⟩
theorem rule_f4396bc09c9d_47 (x : Evidence) :
    review check_f4396bc09c9d_47 x = .criminal ↔ supported check_f4396bc09c9d_47 x :=
  supported_iff check_f4396bc09c9d_47 x
example : tests check_f4396bc09c9d_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bda2b8785d
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6d04900bfbf_70 : Rule := ⟨"a6d04900bfbf_70", .criminal, "构成犯罪的"⟩
theorem rule_a6d04900bfbf_70 (x : Evidence) :
    review check_a6d04900bfbf_70 x = .criminal ↔ supported check_a6d04900bfbf_70 x :=
  supported_iff check_a6d04900bfbf_70 x
example : tests check_a6d04900bfbf_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第六十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定；
法律行政法规转致
-/
def check_476cf185ee3b_63 : Rule := ⟨"476cf185ee3b_63", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_476cf185ee3b_63 (x : Evidence) :
    review check_476cf185ee3b_63 x = .follow ↔ supported check_476cf185ee3b_63 x :=
  supported_iff check_476cf185ee3b_63 x
example : tests check_476cf185ee3b_63 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdf5f53d1ffe_39 : Rule := ⟨"fdf5f53d1ffe_39", .criminal, "构成犯罪的"⟩
theorem rule_fdf5f53d1ffe_39 (x : Evidence) :
    review check_fdf5f53d1ffe_39 x = .criminal ↔ supported check_fdf5f53d1ffe_39 x :=
  supported_iff check_fdf5f53d1ffe_39 x
example : tests check_fdf5f53d1ffe_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_e3195043a382_64 : Rule := ⟨"e3195043a382_64", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e3195043a382_64 (x : Evidence) :
    review check_e3195043a382_64 x = .follow ↔ supported check_e3195043a382_64 x :=
  supported_iff check_e3195043a382_64 x
example : tests check_e3195043a382_64 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_28cf3d04b0e9_44 : Rule := ⟨"28cf3d04b0e9_44", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_28cf3d04b0e9_44 (x : Evidence) :
    review check_28cf3d04b0e9_44 x = .follow ↔ supported check_28cf3d04b0e9_44 x :=
  supported_iff check_28cf3d04b0e9_44 x
example : tests check_28cf3d04b0e9_44 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_28cf3d04b0e9_52 : Rule := ⟨"28cf3d04b0e9_52", .criminal, "构成犯罪的"⟩
theorem rule_28cf3d04b0e9_52 (x : Evidence) :
    review check_28cf3d04b0e9_52 x = .criminal ↔ supported check_28cf3d04b0e9_52 x :=
  supported_iff check_28cf3d04b0e9_52 x
example : tests check_28cf3d04b0e9_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_28cf3d04b0e9_53 : Rule := ⟨"28cf3d04b0e9_53", .criminal, "构成犯罪的"⟩
theorem rule_28cf3d04b0e9_53 (x : Evidence) :
    review check_28cf3d04b0e9_53 x = .criminal ↔ supported check_28cf3d04b0e9_53 x :=
  supported_iff check_28cf3d04b0e9_53 x
example : tests check_28cf3d04b0e9_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第五十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1a181ee11d8c_50 : Rule := ⟨"1a181ee11d8c_50", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_1a181ee11d8c_50 (x : Evidence) :
    review check_1a181ee11d8c_50 x = .follow ↔ supported check_1a181ee11d8c_50 x :=
  supported_iff check_1a181ee11d8c_50 x
example : tests check_1a181ee11d8c_50 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a181ee11d8c_53 : Rule := ⟨"1a181ee11d8c_53", .criminal, "构成犯罪的"⟩
theorem rule_1a181ee11d8c_53 (x : Evidence) :
    review check_1a181ee11d8c_53 x = .criminal ↔ supported check_1a181ee11d8c_53 x :=
  supported_iff check_1a181ee11d8c_53 x
example : tests check_1a181ee11d8c_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第四十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_db10386e0afb_44 : Rule := ⟨"db10386e0afb_44", .judicial, "构成犯罪的"⟩
theorem rule_db10386e0afb_44 (x : Evidence) :
    review check_db10386e0afb_44 x = .judicial ↔ supported check_db10386e0afb_44 x :=
  supported_iff check_db10386e0afb_44 x
example : tests check_db10386e0afb_44 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_57dff31da651_48 : Rule := ⟨"57dff31da651_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_57dff31da651_48 (x : Evidence) :
    review check_57dff31da651_48 x = .follow ↔ supported check_57dff31da651_48 x :=
  supported_iff check_57dff31da651_48 x
example : tests check_57dff31da651_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_57dff31da651_50 : Rule := ⟨"57dff31da651_50", .criminal, "构成犯罪的"⟩
theorem rule_57dff31da651_50 (x : Evidence) :
    review check_57dff31da651_50 x = .criminal ↔ supported check_57dff31da651_50 x :=
  supported_iff check_57dff31da651_50 x
example : tests check_57dff31da651_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa9f8bfcad5f_28 : Rule := ⟨"aa9f8bfcad5f_28", .criminal, "构成犯罪的"⟩
theorem rule_aa9f8bfcad5f_28 (x : Evidence) :
    review check_aa9f8bfcad5f_28 x = .criminal ↔ supported check_aa9f8bfcad5f_28 x :=
  supported_iff check_aa9f8bfcad5f_28 x
example : tests check_aa9f8bfcad5f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa9f8bfcad5f_29 : Rule := ⟨"aa9f8bfcad5f_29", .criminal, "构成犯罪的"⟩
theorem rule_aa9f8bfcad5f_29 (x : Evidence) :
    review check_aa9f8bfcad5f_29 x = .criminal ↔ supported check_aa9f8bfcad5f_29 x :=
  supported_iff check_aa9f8bfcad5f_29 x
example : tests check_aa9f8bfcad5f_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f954203a03
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa9f8bfcad5f_30 : Rule := ⟨"aa9f8bfcad5f_30", .criminal, "构成犯罪的"⟩
theorem rule_aa9f8bfcad5f_30 (x : Evidence) :
    review check_aa9f8bfcad5f_30 x = .criminal ↔ supported check_aa9f8bfcad5f_30 x :=
  supported_iff check_aa9f8bfcad5f_30 x
example : tests check_aa9f8bfcad5f_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_573f0acfc483_43 : Rule := ⟨"573f0acfc483_43", .administrative, "违反本条例规定的行为，法律、行政法规另有规定的"⟩
theorem rule_573f0acfc483_43 (x : Evidence) :
    review check_573f0acfc483_43 x = .follow ↔ supported check_573f0acfc483_43 x :=
  supported_iff check_573f0acfc483_43 x
example : tests check_573f0acfc483_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8bdf4ba8a836_43 : Rule := ⟨"8bdf4ba8a836_43", .administrative, "违反本条例规定的行为，法律、行政法规有法律责任规定的"⟩
theorem rule_8bdf4ba8a836_43 (x : Evidence) :
    review check_8bdf4ba8a836_43 x = .follow ↔ supported check_8bdf4ba8a836_43 x :=
  supported_iff check_8bdf4ba8a836_43 x
example : tests check_8bdf4ba8a836_43 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bdf4ba8a836_50 : Rule := ⟨"8bdf4ba8a836_50", .criminal, "构成犯罪的"⟩
theorem rule_8bdf4ba8a836_50 (x : Evidence) :
    review check_8bdf4ba8a836_50 x = .criminal ↔ supported check_8bdf4ba8a836_50 x :=
  supported_iff check_8bdf4ba8a836_50 x
example : tests check_8bdf4ba8a836_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d253e906b541_28 : Rule := ⟨"d253e906b541_28", .criminal, "构成犯罪的"⟩
theorem rule_d253e906b541_28 (x : Evidence) :
    review check_d253e906b541_28 x = .criminal ↔ supported check_d253e906b541_28 x :=
  supported_iff check_d253e906b541_28 x
example : tests check_d253e906b541_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d253e906b541_30 : Rule := ⟨"d253e906b541_30", .criminal, "构成犯罪的"⟩
theorem rule_d253e906b541_30 (x : Evidence) :
    review check_d253e906b541_30 x = .criminal ↔ supported check_d253e906b541_30 x :=
  supported_iff check_d253e906b541_30 x
example : tests check_d253e906b541_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d253e906b541_31 : Rule := ⟨"d253e906b541_31", .criminal, "构成犯罪的"⟩
theorem rule_d253e906b541_31 (x : Evidence) :
    review check_d253e906b541_31 x = .criminal ↔ supported check_d253e906b541_31 x :=
  supported_iff check_d253e906b541_31 x
example : tests check_d253e906b541_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4463078aba46_54 : Rule := ⟨"4463078aba46_54", .criminal, "构成犯罪的"⟩
theorem rule_4463078aba46_54 (x : Evidence) :
    review check_4463078aba46_54 x = .criminal ↔ supported check_4463078aba46_54 x :=
  supported_iff check_4463078aba46_54 x
example : tests check_4463078aba46_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3eec6a90b5bc_59 : Rule := ⟨"3eec6a90b5bc_59", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3eec6a90b5bc_59 (x : Evidence) :
    review check_3eec6a90b5bc_59 x = .follow ↔ supported check_3eec6a90b5bc_59 x :=
  supported_iff check_3eec6a90b5bc_59 x
example : tests check_3eec6a90b5bc_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3eec6a90b5bc_62 : Rule := ⟨"3eec6a90b5bc_62", .criminal, "构成犯罪的"⟩
theorem rule_3eec6a90b5bc_62 (x : Evidence) :
    review check_3eec6a90b5bc_62 x = .criminal ↔ supported check_3eec6a90b5bc_62 x :=
  supported_iff check_3eec6a90b5bc_62 x
example : tests check_3eec6a90b5bc_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73a95ddf73e6_26 : Rule := ⟨"73a95ddf73e6_26", .criminal, "构成犯罪的"⟩
theorem rule_73a95ddf73e6_26 (x : Evidence) :
    review check_73a95ddf73e6_26 x = .criminal ↔ supported check_73a95ddf73e6_26 x :=
  supported_iff check_73a95ddf73e6_26 x
example : tests check_73a95ddf73e6_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_3e274fecfd86_31 : Rule := ⟨"3e274fecfd86_31", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_3e274fecfd86_31 (x : Evidence) :
    review check_3e274fecfd86_31 x = .follow ↔ supported check_3e274fecfd86_31 x :=
  supported_iff check_3e274fecfd86_31 x
example : tests check_3e274fecfd86_31 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e274fecfd86_33 : Rule := ⟨"3e274fecfd86_33", .criminal, "构成犯罪的"⟩
theorem rule_3e274fecfd86_33 (x : Evidence) :
    review check_3e274fecfd86_33 x = .criminal ↔ supported check_3e274fecfd86_33 x :=
  supported_iff check_3e274fecfd86_33 x
example : tests check_3e274fecfd86_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e274fecfd86_34 : Rule := ⟨"3e274fecfd86_34", .criminal, "构成犯罪的"⟩
theorem rule_3e274fecfd86_34 (x : Evidence) :
    review check_3e274fecfd86_34 x = .criminal ↔ supported check_3e274fecfd86_34 x :=
  supported_iff check_3e274fecfd86_34 x
example : tests check_3e274fecfd86_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_94ec5413429e_30 : Rule := ⟨"94ec5413429e_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_94ec5413429e_30 (x : Evidence) :
    review check_94ec5413429e_30 x = .follow ↔ supported check_94ec5413429e_30 x :=
  supported_iff check_94ec5413429e_30 x
example : tests check_94ec5413429e_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94ec5413429e_32 : Rule := ⟨"94ec5413429e_32", .criminal, "构成犯罪的"⟩
theorem rule_94ec5413429e_32 (x : Evidence) :
    review check_94ec5413429e_32 x = .criminal ↔ supported check_94ec5413429e_32 x :=
  supported_iff check_94ec5413429e_32 x
example : tests check_94ec5413429e_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_86fe564a3c5e_39 : Rule := ⟨"86fe564a3c5e_39", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_86fe564a3c5e_39 (x : Evidence) :
    review check_86fe564a3c5e_39 x = .follow ↔ supported check_86fe564a3c5e_39 x :=
  supported_iff check_86fe564a3c5e_39 x
example : tests check_86fe564a3c5e_39 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86fe564a3c5e_45 : Rule := ⟨"86fe564a3c5e_45", .criminal, "构成犯罪的"⟩
theorem rule_86fe564a3c5e_45 (x : Evidence) :
    review check_86fe564a3c5e_45 x = .criminal ↔ supported check_86fe564a3c5e_45 x :=
  supported_iff check_86fe564a3c5e_45 x
example : tests check_86fe564a3c5e_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_852b3b54a213_67 : Rule := ⟨"852b3b54a213_67", .criminal, "构成犯罪的"⟩
theorem rule_852b3b54a213_67 (x : Evidence) :
    review check_852b3b54a213_67 x = .criminal ↔ supported check_852b3b54a213_67 x :=
  supported_iff check_852b3b54a213_67 x
example : tests check_852b3b54a213_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_852b3b54a213_69 : Rule := ⟨"852b3b54a213_69", .criminal, "构成犯罪的"⟩
theorem rule_852b3b54a213_69 (x : Evidence) :
    review check_852b3b54a213_69 x = .criminal ↔ supported check_852b3b54a213_69 x :=
  supported_iff check_852b3b54a213_69 x
example : tests check_852b3b54a213_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_852b3b54a213_71 : Rule := ⟨"852b3b54a213_71", .criminal, "构成犯罪的"⟩
theorem rule_852b3b54a213_71 (x : Evidence) :
    review check_852b3b54a213_71 x = .criminal ↔ supported check_852b3b54a213_71 x :=
  supported_iff check_852b3b54a213_71 x
example : tests check_852b3b54a213_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定；
法律法规转致
-/
def check_d3d7983851b4_48 : Rule := ⟨"d3d7983851b4_48", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_d3d7983851b4_48 (x : Evidence) :
    review check_d3d7983851b4_48 x = .follow ↔ supported check_d3d7983851b4_48 x :=
  supported_iff check_d3d7983851b4_48 x
example : tests check_d3d7983851b4_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3d71c1a3787_29 : Rule := ⟨"f3d71c1a3787_29", .criminal, "构成犯罪的"⟩
theorem rule_f3d71c1a3787_29 (x : Evidence) :
    review check_f3d71c1a3787_29 x = .criminal ↔ supported check_f3d71c1a3787_29 x :=
  supported_iff check_f3d71c1a3787_29 x
example : tests check_f3d71c1a3787_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3d71c1a3787_30 : Rule := ⟨"f3d71c1a3787_30", .criminal, "构成犯罪的"⟩
theorem rule_f3d71c1a3787_30 (x : Evidence) :
    review check_f3d71c1a3787_30 x = .criminal ↔ supported check_f3d71c1a3787_30 x :=
  supported_iff check_f3d71c1a3787_30 x
example : tests check_f3d71c1a3787_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3d71c1a3787_31 : Rule := ⟨"f3d71c1a3787_31", .criminal, "构成犯罪的"⟩
theorem rule_f3d71c1a3787_31 (x : Evidence) :
    review check_f3d71c1a3787_31 x = .criminal ↔ supported check_f3d71c1a3787_31 x :=
  supported_iff check_f3d71c1a3787_31 x
example : tests check_f3d71c1a3787_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10af3cef6da8_70 : Rule := ⟨"10af3cef6da8_70", .criminal, "构成犯罪的"⟩
theorem rule_10af3cef6da8_70 (x : Evidence) :
    review check_10af3cef6da8_70 x = .criminal ↔ supported check_10af3cef6da8_70 x :=
  supported_iff check_10af3cef6da8_70 x
example : tests check_10af3cef6da8_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69957600e75c_28 : Rule := ⟨"69957600e75c_28", .criminal, "构成犯罪的"⟩
theorem rule_69957600e75c_28 (x : Evidence) :
    review check_69957600e75c_28 x = .criminal ↔ supported check_69957600e75c_28 x :=
  supported_iff check_69957600e75c_28 x
example : tests check_69957600e75c_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb9214469b24_30 : Rule := ⟨"bb9214469b24_30", .criminal, "构成犯罪的"⟩
theorem rule_bb9214469b24_30 (x : Evidence) :
    review check_bb9214469b24_30 x = .criminal ↔ supported check_bb9214469b24_30 x :=
  supported_iff check_bb9214469b24_30 x
example : tests check_bb9214469b24_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c08378a8bc7_30 : Rule := ⟨"4c08378a8bc7_30", .criminal, "构成犯罪的"⟩
theorem rule_4c08378a8bc7_30 (x : Evidence) :
    review check_4c08378a8bc7_30 x = .criminal ↔ supported check_4c08378a8bc7_30 x :=
  supported_iff check_4c08378a8bc7_30 x
example : tests check_4c08378a8bc7_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c08378a8bc7_31 : Rule := ⟨"4c08378a8bc7_31", .criminal, "构成犯罪的"⟩
theorem rule_4c08378a8bc7_31 (x : Evidence) :
    review check_4c08378a8bc7_31 x = .criminal ↔ supported check_4c08378a8bc7_31 x :=
  supported_iff check_4c08378a8bc7_31 x
example : tests check_4c08378a8bc7_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4c08378a8bc7_33 : Rule := ⟨"4c08378a8bc7_33", .criminal, "构成犯罪的"⟩
theorem rule_4c08378a8bc7_33 (x : Evidence) :
    review check_4c08378a8bc7_33 x = .criminal ↔ supported check_4c08378a8bc7_33 x :=
  supported_iff check_4c08378a8bc7_33 x
example : tests check_4c08378a8bc7_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe853cffe6c2_16 : Rule := ⟨"fe853cffe6c2_16", .criminal, "构成犯罪的"⟩
theorem rule_fe853cffe6c2_16 (x : Evidence) :
    review check_fe853cffe6c2_16 x = .criminal ↔ supported check_fe853cffe6c2_16 x :=
  supported_iff check_fe853cffe6c2_16 x
example : tests check_fe853cffe6c2_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe853cffe6c2_17 : Rule := ⟨"fe853cffe6c2_17", .criminal, "构成犯罪的"⟩
theorem rule_fe853cffe6c2_17 (x : Evidence) :
    review check_fe853cffe6c2_17 x = .criminal ↔ supported check_fe853cffe6c2_17 x :=
  supported_iff check_fe853cffe6c2_17 x
example : tests check_fe853cffe6c2_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed8422b99659_23 : Rule := ⟨"ed8422b99659_23", .criminal, "构成犯罪的"⟩
theorem rule_ed8422b99659_23 (x : Evidence) :
    review check_ed8422b99659_23 x = .criminal ↔ supported check_ed8422b99659_23 x :=
  supported_iff check_ed8422b99659_23 x
example : tests check_ed8422b99659_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c69bb6a47609_55 : Rule := ⟨"c69bb6a47609_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c69bb6a47609_55 (x : Evidence) :
    review check_c69bb6a47609_55 x = .follow ↔ supported check_c69bb6a47609_55 x :=
  supported_iff check_c69bb6a47609_55 x
example : tests check_c69bb6a47609_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c69bb6a47609_59 : Rule := ⟨"c69bb6a47609_59", .criminal, "构成犯罪的"⟩
theorem rule_c69bb6a47609_59 (x : Evidence) :
    review check_c69bb6a47609_59 x = .criminal ↔ supported check_c69bb6a47609_59 x :=
  supported_iff check_c69bb6a47609_59 x
example : tests check_c69bb6a47609_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0948cd3f72e_49 : Rule := ⟨"f0948cd3f72e_49", .criminal, "构成犯罪的"⟩
theorem rule_f0948cd3f72e_49 (x : Evidence) :
    review check_f0948cd3f72e_49 x = .criminal ↔ supported check_f0948cd3f72e_49 x :=
  supported_iff check_f0948cd3f72e_49 x
example : tests check_f0948cd3f72e_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_184ed64d7549_50 : Rule := ⟨"184ed64d7549_50", .criminal, "构成犯罪的"⟩
theorem rule_184ed64d7549_50 (x : Evidence) :
    review check_184ed64d7549_50 x = .criminal ↔ supported check_184ed64d7549_50 x :=
  supported_iff check_184ed64d7549_50 x
example : tests check_184ed64d7549_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a43174cee011b
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已经有法律责任规定的，从其规定。
法律法规转致
-/
def check_a7b32e078eb1_41 : Rule := ⟨"a7b32e078eb1_41", .regulations, "违反本条例规定的行为，法律、法规已经有法律责任规定的"⟩
theorem rule_a7b32e078eb1_41 (x : Evidence) :
    review check_a7b32e078eb1_41 x = .follow ↔ supported check_a7b32e078eb1_41 x :=
  supported_iff check_a7b32e078eb1_41 x
example : tests check_a7b32e078eb1_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第五十一条（节选）　对违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_d4eef2272051_51 : Rule := ⟨"d4eef2272051_51", .administrative, "对违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_d4eef2272051_51 (x : Evidence) :
    review check_d4eef2272051_51 x = .follow ↔ supported check_d4eef2272051_51 x :=
  supported_iff check_d4eef2272051_51 x
example : tests check_d4eef2272051_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4eef2272051_53 : Rule := ⟨"d4eef2272051_53", .criminal, "构成犯罪的"⟩
theorem rule_d4eef2272051_53 (x : Evidence) :
    review check_d4eef2272051_53 x = .criminal ↔ supported check_d4eef2272051_53 x :=
  supported_iff check_d4eef2272051_53 x
example : tests check_d4eef2272051_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第四十七条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_73e408255b19_47 : Rule := ⟨"73e408255b19_47", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_73e408255b19_47 (x : Evidence) :
    review check_73e408255b19_47 x = .follow ↔ supported check_73e408255b19_47 x :=
  supported_iff check_73e408255b19_47 x
example : tests check_73e408255b19_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73e408255b19_52 : Rule := ⟨"73e408255b19_52", .criminal, "构成犯罪的"⟩
theorem rule_73e408255b19_52 (x : Evidence) :
    review check_73e408255b19_52 x = .criminal ↔ supported check_73e408255b19_52 x :=
  supported_iff check_73e408255b19_52 x
example : tests check_73e408255b19_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73e408255b19_54 : Rule := ⟨"73e408255b19_54", .criminal, "构成犯罪的"⟩
theorem rule_73e408255b19_54 (x : Evidence) :
    review check_73e408255b19_54 x = .criminal ↔ supported check_73e408255b19_54 x :=
  supported_iff check_73e408255b19_54 x
example : tests check_73e408255b19_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73e408255b19_57 : Rule := ⟨"73e408255b19_57", .criminal, "构成犯罪的"⟩
theorem rule_73e408255b19_57 (x : Evidence) :
    review check_73e408255b19_57 x = .criminal ↔ supported check_73e408255b19_57 x :=
  supported_iff check_73e408255b19_57 x
example : tests check_73e408255b19_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第九十六条（节选）　违反本条例规定的行为，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_13c31f72871c_96 : Rule := ⟨"13c31f72871c_96", .administrative, "违反本条例规定的行为，法律、行政法规已有行政处罚规定的"⟩
theorem rule_13c31f72871c_96 (x : Evidence) :
    review check_13c31f72871c_96 x = .follow ↔ supported check_13c31f72871c_96 x :=
  supported_iff check_13c31f72871c_96 x
example : tests check_13c31f72871c_96 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第一百一十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13c31f72871c_118 : Rule := ⟨"13c31f72871c_118", .criminal, "构成犯罪的"⟩
theorem rule_13c31f72871c_118 (x : Evidence) :
    review check_13c31f72871c_118 x = .criminal ↔ supported check_13c31f72871c_118 x :=
  supported_iff check_13c31f72871c_118 x
example : tests check_13c31f72871c_118 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b5b6bf305be7_55 : Rule := ⟨"b5b6bf305be7_55", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b5b6bf305be7_55 (x : Evidence) :
    review check_b5b6bf305be7_55 x = .follow ↔ supported check_b5b6bf305be7_55 x :=
  supported_iff check_b5b6bf305be7_55 x
example : tests check_b5b6bf305be7_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5b6bf305be7_56 : Rule := ⟨"b5b6bf305be7_56", .criminal, "构成犯罪的"⟩
theorem rule_b5b6bf305be7_56 (x : Evidence) :
    review check_b5b6bf305be7_56 x = .criminal ↔ supported check_b5b6bf305be7_56 x :=
  supported_iff check_b5b6bf305be7_56 x
example : tests check_b5b6bf305be7_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5b6bf305be7_57 : Rule := ⟨"b5b6bf305be7_57", .criminal, "构成犯罪的"⟩
theorem rule_b5b6bf305be7_57 (x : Evidence) :
    review check_b5b6bf305be7_57 x = .criminal ↔ supported check_b5b6bf305be7_57 x :=
  supported_iff check_b5b6bf305be7_57 x
example : tests check_b5b6bf305be7_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
