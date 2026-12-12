import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ba7e7447f6be_46 : Rule := ⟨"ba7e7447f6be_46", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ba7e7447f6be_46 (x : Evidence) :
    review check_ba7e7447f6be_46 x = .follow ↔ supported check_ba7e7447f6be_46 x :=
  supported_iff check_ba7e7447f6be_46 x
example : tests check_ba7e7447f6be_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba7e7447f6be_50 : Rule := ⟨"ba7e7447f6be_50", .criminal, "构成犯罪的"⟩
theorem rule_ba7e7447f6be_50 (x : Evidence) :
    review check_ba7e7447f6be_50 x = .criminal ↔ supported check_ba7e7447f6be_50 x :=
  supported_iff check_ba7e7447f6be_50 x
example : tests check_ba7e7447f6be_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_70c63090629f_26 : Rule := ⟨"70c63090629f_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_70c63090629f_26 (x : Evidence) :
    review check_70c63090629f_26 x = .follow ↔ supported check_70c63090629f_26 x :=
  supported_iff check_70c63090629f_26 x
example : tests check_70c63090629f_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第四十一条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cea88217bc4f_41 : Rule := ⟨"cea88217bc4f_41", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cea88217bc4f_41 (x : Evidence) :
    review check_cea88217bc4f_41 x = .follow ↔ supported check_cea88217bc4f_41 x :=
  supported_iff check_cea88217bc4f_41 x
example : tests check_cea88217bc4f_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cea88217bc4f_46 : Rule := ⟨"cea88217bc4f_46", .criminal, "构成犯罪的"⟩
theorem rule_cea88217bc4f_46 (x : Evidence) :
    review check_cea88217bc4f_46 x = .criminal ↔ supported check_cea88217bc4f_46 x :=
  supported_iff check_cea88217bc4f_46 x
example : tests check_cea88217bc4f_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第二十一条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_70207eab974d_21 : Rule := ⟨"70207eab974d_21", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_70207eab974d_21 (x : Evidence) :
    review check_70207eab974d_21 x = .follow ↔ supported check_70207eab974d_21 x :=
  supported_iff check_70207eab974d_21 x
example : tests check_70207eab974d_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_aff1c7d77bbf_41 : Rule := ⟨"aff1c7d77bbf_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_aff1c7d77bbf_41 (x : Evidence) :
    review check_aff1c7d77bbf_41 x = .follow ↔ supported check_aff1c7d77bbf_41 x :=
  supported_iff check_aff1c7d77bbf_41 x
example : tests check_aff1c7d77bbf_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aff1c7d77bbf_49 : Rule := ⟨"aff1c7d77bbf_49", .criminal, "构成犯罪的"⟩
theorem rule_aff1c7d77bbf_49 (x : Evidence) :
    review check_aff1c7d77bbf_49 x = .criminal ↔ supported check_aff1c7d77bbf_49 x :=
  supported_iff check_aff1c7d77bbf_49 x
example : tests check_aff1c7d77bbf_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0905b5692c5c_37 : Rule := ⟨"0905b5692c5c_37", .criminal, "构成犯罪的"⟩
theorem rule_0905b5692c5c_37 (x : Evidence) :
    review check_0905b5692c5c_37 x = .criminal ↔ supported check_0905b5692c5c_37 x :=
  supported_iff check_0905b5692c5c_37 x
example : tests check_0905b5692c5c_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_dbce7bd39cdd_15 : Rule := ⟨"dbce7bd39cdd_15", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_dbce7bd39cdd_15 (x : Evidence) :
    review check_dbce7bd39cdd_15 x = .follow ↔ supported check_dbce7bd39cdd_15 x :=
  supported_iff check_dbce7bd39cdd_15 x
example : tests check_dbce7bd39cdd_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_40c11a770837_24 : Rule := ⟨"40c11a770837_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_40c11a770837_24 (x : Evidence) :
    review check_40c11a770837_24 x = .follow ↔ supported check_40c11a770837_24 x :=
  supported_iff check_40c11a770837_24 x
example : tests check_40c11a770837_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40c11a770837_25 : Rule := ⟨"40c11a770837_25", .criminal, "构成犯罪的"⟩
theorem rule_40c11a770837_25 (x : Evidence) :
    review check_40c11a770837_25 x = .criminal ↔ supported check_40c11a770837_25 x :=
  supported_iff check_40c11a770837_25 x
example : tests check_40c11a770837_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_feb7e2f8412a_22 : Rule := ⟨"feb7e2f8412a_22", .criminal, "构成犯罪的"⟩
theorem rule_feb7e2f8412a_22 (x : Evidence) :
    review check_feb7e2f8412a_22 x = .criminal ↔ supported check_feb7e2f8412a_22 x :=
  supported_iff check_feb7e2f8412a_22 x
example : tests check_feb7e2f8412a_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e6f6df3e5137_25 : Rule := ⟨"e6f6df3e5137_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e6f6df3e5137_25 (x : Evidence) :
    review check_e6f6df3e5137_25 x = .follow ↔ supported check_e6f6df3e5137_25 x :=
  supported_iff check_e6f6df3e5137_25 x
example : tests check_e6f6df3e5137_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ce885d2d1320_29 : Rule := ⟨"ce885d2d1320_29", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ce885d2d1320_29 (x : Evidence) :
    review check_ce885d2d1320_29 x = .follow ↔ supported check_ce885d2d1320_29 x :=
  supported_iff check_ce885d2d1320_29 x
example : tests check_ce885d2d1320_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十七条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9547c38a30c2_17 : Rule := ⟨"9547c38a30c2_17", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9547c38a30c2_17 (x : Evidence) :
    review check_9547c38a30c2_17 x = .follow ↔ supported check_9547c38a30c2_17 x :=
  supported_iff check_9547c38a30c2_17 x
example : tests check_9547c38a30c2_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
