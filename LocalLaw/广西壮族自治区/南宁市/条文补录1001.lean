import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b0480dd66ff8_30 : Rule := ⟨"b0480dd66ff8_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b0480dd66ff8_30 (x : Evidence) :
    review check_b0480dd66ff8_30 x = .follow ↔ supported check_b0480dd66ff8_30 x :=
  supported_iff check_b0480dd66ff8_30 x
example : tests check_b0480dd66ff8_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第二十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ae646ead47a4_25 : Rule := ⟨"ae646ead47a4_25", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_ae646ead47a4_25 (x : Evidence) :
    review check_ae646ead47a4_25 x = .follow ↔ supported check_ae646ead47a4_25 x :=
  supported_iff check_ae646ead47a4_25 x
example : tests check_ae646ead47a4_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_22daafd5699d_43 : Rule := ⟨"22daafd5699d_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_22daafd5699d_43 (x : Evidence) :
    review check_22daafd5699d_43 x = .follow ↔ supported check_22daafd5699d_43 x :=
  supported_iff check_22daafd5699d_43 x
example : tests check_22daafd5699d_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22daafd5699d_51 : Rule := ⟨"22daafd5699d_51", .criminal, "构成犯罪的"⟩
theorem rule_22daafd5699d_51 (x : Evidence) :
    review check_22daafd5699d_51 x = .criminal ↔ supported check_22daafd5699d_51 x :=
  supported_iff check_22daafd5699d_51 x
example : tests check_22daafd5699d_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_53f630ee850d_39 : Rule := ⟨"53f630ee850d_39", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_53f630ee850d_39 (x : Evidence) :
    review check_53f630ee850d_39 x = .follow ↔ supported check_53f630ee850d_39 x :=
  supported_iff check_53f630ee850d_39 x
example : tests check_53f630ee850d_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daf50719d6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_849f0217b32c_31 : Rule := ⟨"849f0217b32c_31", .criminal, "构成犯罪的"⟩
theorem rule_849f0217b32c_31 (x : Evidence) :
    review check_849f0217b32c_31 x = .criminal ↔ supported check_849f0217b32c_31 x :=
  supported_iff check_849f0217b32c_31 x
example : tests check_849f0217b32c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929e1b8cba57f6
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2a2244430007_25 : Rule := ⟨"2a2244430007_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2a2244430007_25 (x : Evidence) :
    review check_2a2244430007_25 x = .follow ↔ supported check_2a2244430007_25 x :=
  supported_iff check_2a2244430007_25 x
example : tests check_2a2244430007_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_402b60b11e76_47 : Rule := ⟨"402b60b11e76_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_402b60b11e76_47 (x : Evidence) :
    review check_402b60b11e76_47 x = .follow ↔ supported check_402b60b11e76_47 x :=
  supported_iff check_402b60b11e76_47 x
example : tests check_402b60b11e76_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9e8584135f
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_402b60b11e76_56 : Rule := ⟨"402b60b11e76_56", .criminal, "构成犯罪的"⟩
theorem rule_402b60b11e76_56 (x : Evidence) :
    review check_402b60b11e76_56 x = .criminal ↔ supported check_402b60b11e76_56 x :=
  supported_iff check_402b60b11e76_56 x
example : tests check_402b60b11e76_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d6750a4bd5
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a61a62e2ed06_30 : Rule := ⟨"a61a62e2ed06_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a61a62e2ed06_30 (x : Evidence) :
    review check_a61a62e2ed06_30 x = .follow ↔ supported check_a61a62e2ed06_30 x :=
  supported_iff check_a61a62e2ed06_30 x
example : tests check_a61a62e2ed06_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市城市内河湖泊保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912ae03f537d1d
原文节选
第十四条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_fc0bdabb3c50_14 : Rule := ⟨"fc0bdabb3c50_14", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_fc0bdabb3c50_14 (x : Evidence) :
    review check_fc0bdabb3c50_14 x = .follow ↔ supported check_fc0bdabb3c50_14 x :=
  supported_iff check_fc0bdabb3c50_14 x
example : tests check_fc0bdabb3c50_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189a98fc5ff4050
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3146eda80855_21 : Rule := ⟨"3146eda80855_21", .criminal, "构成犯罪的"⟩
theorem rule_3146eda80855_21 (x : Evidence) :
    review check_3146eda80855_21 x = .criminal ↔ supported check_3146eda80855_21 x :=
  supported_iff check_3146eda80855_21 x
example : tests check_3146eda80855_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_809b243de5be_49 : Rule := ⟨"809b243de5be_49", .criminal, "构成犯罪的"⟩
theorem rule_809b243de5be_49 (x : Evidence) :
    review check_809b243de5be_49 x = .criminal ↔ supported check_809b243de5be_49 x :=
  supported_iff check_809b243de5be_49 x
example : tests check_809b243de5be_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_809b243de5be_52 : Rule := ⟨"809b243de5be_52", .criminal, "构成犯罪的"⟩
theorem rule_809b243de5be_52 (x : Evidence) :
    review check_809b243de5be_52 x = .criminal ↔ supported check_809b243de5be_52 x :=
  supported_iff check_809b243de5be_52 x
example : tests check_809b243de5be_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市大明山保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee480760968
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_594d0714b7a3_38 : Rule := ⟨"594d0714b7a3_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_594d0714b7a3_38 (x : Evidence) :
    review check_594d0714b7a3_38 x = .follow ↔ supported check_594d0714b7a3_38 x :=
  supported_iff check_594d0714b7a3_38 x
example : tests check_594d0714b7a3_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_73f5c7c48a90_36 : Rule := ⟨"73f5c7c48a90_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_73f5c7c48a90_36 (x : Evidence) :
    review check_73f5c7c48a90_36 x = .follow ↔ supported check_73f5c7c48a90_36 x :=
  supported_iff check_73f5c7c48a90_36 x
example : tests check_73f5c7c48a90_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市大王滩国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc53962f0c01
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73f5c7c48a90_44 : Rule := ⟨"73f5c7c48a90_44", .criminal, "构成犯罪的"⟩
theorem rule_73f5c7c48a90_44 (x : Evidence) :
    review check_73f5c7c48a90_44 x = .criminal ↔ supported check_73f5c7c48a90_44 x :=
  supported_iff check_73f5c7c48a90_44 x
example : tests check_73f5c7c48a90_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市居民生活用水二次供水管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cb1a9c443ef
原文节选
第十六条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_add27807f3fc_16 : Rule := ⟨"add27807f3fc_16", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_add27807f3fc_16 (x : Evidence) :
    review check_add27807f3fc_16 x = .follow ↔ supported check_add27807f3fc_16 x :=
  supported_iff check_add27807f3fc_16 x
example : tests check_add27807f3fc_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第四十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_8307063fe04e_42 : Rule := ⟨"8307063fe04e_42", .criminal, "构成犯罪的"⟩
theorem rule_8307063fe04e_42 (x : Evidence) :
    review check_8307063fe04e_42 x = .criminal ↔ supported check_8307063fe04e_42 x :=
  supported_iff check_8307063fe04e_42 x
example : tests check_8307063fe04e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e03ae9f020521
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_24ad716a342c_19 : Rule := ⟨"24ad716a342c_19", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_24ad716a342c_19 (x : Evidence) :
    review check_24ad716a342c_19 x = .follow ↔ supported check_24ad716a342c_19 x :=
  supported_iff check_24ad716a342c_19 x
example : tests check_24ad716a342c_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7983f969d207_31 : Rule := ⟨"7983f969d207_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7983f969d207_31 (x : Evidence) :
    review check_7983f969d207_31 x = .follow ↔ supported check_7983f969d207_31 x :=
  supported_iff check_7983f969d207_31 x
example : tests check_7983f969d207_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7983f969d207_37 : Rule := ⟨"7983f969d207_37", .criminal, "构成犯罪的"⟩
theorem rule_7983f969d207_37 (x : Evidence) :
    review check_7983f969d207_37 x = .criminal ↔ supported check_7983f969d207_37 x :=
  supported_iff check_7983f969d207_37 x
example : tests check_7983f969d207_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7ffb79c0b015_26 : Rule := ⟨"7ffb79c0b015_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7ffb79c0b015_26 (x : Evidence) :
    review check_7ffb79c0b015_26 x = .follow ↔ supported check_7ffb79c0b015_26 x :=
  supported_iff check_7ffb79c0b015_26 x
example : tests check_7ffb79c0b015_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市昆仑关保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baef2ca353c9b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ffb79c0b015_32 : Rule := ⟨"7ffb79c0b015_32", .criminal, "构成犯罪的"⟩
theorem rule_7ffb79c0b015_32 (x : Evidence) :
    review check_7ffb79c0b015_32 x = .criminal ↔ supported check_7ffb79c0b015_32 x :=
  supported_iff check_7ffb79c0b015_32 x
example : tests check_7ffb79c0b015_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3e0acf13b01c_21 : Rule := ⟨"3e0acf13b01c_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3e0acf13b01c_21 (x : Evidence) :
    review check_3e0acf13b01c_21 x = .follow ↔ supported check_3e0acf13b01c_21 x :=
  supported_iff check_3e0acf13b01c_21 x
example : tests check_3e0acf13b01c_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ade6ac5f50edb
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e0acf13b01c_30 : Rule := ⟨"3e0acf13b01c_30", .criminal, "构成犯罪的"⟩
theorem rule_3e0acf13b01c_30 (x : Evidence) :
    review check_3e0acf13b01c_30 x = .criminal ↔ supported check_3e0acf13b01c_30 x :=
  supported_iff check_3e0acf13b01c_30 x
example : tests check_3e0acf13b01c_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第十六条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_760497c8118b_16 : Rule := ⟨"760497c8118b_16", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_760497c8118b_16 (x : Evidence) :
    review check_760497c8118b_16 x = .follow ↔ supported check_760497c8118b_16 x :=
  supported_iff check_760497c8118b_16 x
example : tests check_760497c8118b_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第三十一条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1577178cee66_31 : Rule := ⟨"1577178cee66_31", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_1577178cee66_31 (x : Evidence) :
    review check_1577178cee66_31 x = .follow ↔ supported check_1577178cee66_31 x :=
  supported_iff check_1577178cee66_31 x
example : tests check_1577178cee66_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5663b490f8fb_23 : Rule := ⟨"5663b490f8fb_23", .criminal, "构成犯罪的"⟩
theorem rule_5663b490f8fb_23 (x : Evidence) :
    review check_5663b490f8fb_23 x = .criminal ↔ supported check_5663b490f8fb_23 x :=
  supported_iff check_5663b490f8fb_23 x
example : tests check_5663b490f8fb_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe9aa876132b
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_03e98c852a3e_29 : Rule := ⟨"03e98c852a3e_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_03e98c852a3e_29 (x : Evidence) :
    review check_03e98c852a3e_29 x = .follow ↔ supported check_03e98c852a3e_29 x :=
  supported_iff check_03e98c852a3e_29 x
example : tests check_03e98c852a3e_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5c3f6b84805c_43 : Rule := ⟨"5c3f6b84805c_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5c3f6b84805c_43 (x : Evidence) :
    review check_5c3f6b84805c_43 x = .follow ↔ supported check_5c3f6b84805c_43 x :=
  supported_iff check_5c3f6b84805c_43 x
example : tests check_5c3f6b84805c_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c3f6b84805c_47 : Rule := ⟨"5c3f6b84805c_47", .criminal, "构成犯罪的"⟩
theorem rule_5c3f6b84805c_47 (x : Evidence) :
    review check_5c3f6b84805c_47 x = .criminal ↔ supported check_5c3f6b84805c_47 x :=
  supported_iff check_5c3f6b84805c_47 x
example : tests check_5c3f6b84805c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde2463b80e5f
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5e714a29ce6d_20 : Rule := ⟨"5e714a29ce6d_20", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5e714a29ce6d_20 (x : Evidence) :
    review check_5e714a29ce6d_20 x = .follow ↔ supported check_5e714a29ce6d_20 x :=
  supported_iff check_5e714a29ce6d_20 x
example : tests check_5e714a29ce6d_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6a263c1c4962_47 : Rule := ⟨"6a263c1c4962_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6a263c1c4962_47 (x : Evidence) :
    review check_6a263c1c4962_47 x = .follow ↔ supported check_6a263c1c4962_47 x :=
  supported_iff check_6a263c1c4962_47 x
example : tests check_6a263c1c4962_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a263c1c4962_52 : Rule := ⟨"6a263c1c4962_52", .criminal, "构成犯罪的"⟩
theorem rule_6a263c1c4962_52 (x : Evidence) :
    review check_6a263c1c4962_52 x = .criminal ↔ supported check_6a263c1c4962_52 x :=
  supported_iff check_6a263c1c4962_52 x
example : tests check_6a263c1c4962_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbeaa4f0f13e7
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_35a80e532b79_36 : Rule := ⟨"35a80e532b79_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_35a80e532b79_36 (x : Evidence) :
    review check_35a80e532b79_36 x = .follow ↔ supported check_35a80e532b79_36 x :=
  supported_iff check_35a80e532b79_36 x
example : tests check_35a80e532b79_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第三十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c5f3aacb4d97_30 : Rule := ⟨"c5f3aacb4d97_30", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c5f3aacb4d97_30 (x : Evidence) :
    review check_c5f3aacb4d97_30 x = .follow ↔ supported check_c5f3aacb4d97_30 x :=
  supported_iff check_c5f3aacb4d97_30 x
example : tests check_c5f3aacb4d97_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5f3aacb4d97_39 : Rule := ⟨"c5f3aacb4d97_39", .criminal, "构成犯罪的"⟩
theorem rule_c5f3aacb4d97_39 (x : Evidence) :
    review check_c5f3aacb4d97_39 x = .criminal ↔ supported check_c5f3aacb4d97_39 x :=
  supported_iff check_c5f3aacb4d97_39 x
example : tests check_c5f3aacb4d97_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市违法小广告查处规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b07fe5ecf2892
原文节选
第十五条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cdbf14db2846_15 : Rule := ⟨"cdbf14db2846_15", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cdbf14db2846_15 (x : Evidence) :
    review check_cdbf14db2846_15 x = .follow ↔ supported check_cdbf14db2846_15 x :=
  supported_iff check_cdbf14db2846_15 x
example : tests check_cdbf14db2846_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f0318f1c37752
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c0ea741b3101_49 : Rule := ⟨"c0ea741b3101_49", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c0ea741b3101_49 (x : Evidence) :
    review check_c0ea741b3101_49 x = .follow ↔ supported check_c0ea741b3101_49 x :=
  supported_iff check_c0ea741b3101_49 x
example : tests check_c0ea741b3101_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市郁江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea1248297f
原文节选
第三十七条（节选）　违反本条例的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_04302eb74247_37 : Rule := ⟨"04302eb74247_37", .regulations, "违反本条例的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_04302eb74247_37 (x : Evidence) :
    review check_04302eb74247_37 x = .follow ↔ supported check_04302eb74247_37 x :=
  supported_iff check_04302eb74247_37 x
example : tests check_04302eb74247_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c6ee43ad832_40 : Rule := ⟨"0c6ee43ad832_40", .criminal, "构成犯罪的"⟩
theorem rule_0c6ee43ad832_40 (x : Evidence) :
    review check_0c6ee43ad832_40 x = .criminal ↔ supported check_0c6ee43ad832_40 x :=
  supported_iff check_0c6ee43ad832_40 x
example : tests check_0c6ee43ad832_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_849bde8cc364_41 : Rule := ⟨"849bde8cc364_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_849bde8cc364_41 (x : Evidence) :
    review check_849bde8cc364_41 x = .follow ↔ supported check_849bde8cc364_41 x :=
  supported_iff check_849bde8cc364_41 x
example : tests check_849bde8cc364_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南宁横州市茉莉花保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e03b3547d05bb
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_849bde8cc364_45 : Rule := ⟨"849bde8cc364_45", .criminal, "构成犯罪的"⟩
theorem rule_849bde8cc364_45 (x : Evidence) :
    review check_849bde8cc364_45 x = .criminal ↔ supported check_849bde8cc364_45 x :=
  supported_iff check_849bde8cc364_45 x
example : tests check_849bde8cc364_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
