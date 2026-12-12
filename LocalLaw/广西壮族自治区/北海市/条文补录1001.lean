import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_87a1d7fc743c_28 : Rule := ⟨"87a1d7fc743c_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_87a1d7fc743c_28 (x : Evidence) :
    review check_87a1d7fc743c_28 x = .follow ↔ supported check_87a1d7fc743c_28 x :=
  supported_iff check_87a1d7fc743c_28 x
example : tests check_87a1d7fc743c_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1ceda34ac6d6_21 : Rule := ⟨"1ceda34ac6d6_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1ceda34ac6d6_21 (x : Evidence) :
    review check_1ceda34ac6d6_21 x = .follow ↔ supported check_1ceda34ac6d6_21 x :=
  supported_iff check_1ceda34ac6d6_21 x
example : tests check_1ceda34ac6d6_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市合浦汉墓群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8db319d20e08_29 : Rule := ⟨"8db319d20e08_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8db319d20e08_29 (x : Evidence) :
    review check_8db319d20e08_29 x = .follow ↔ supported check_8db319d20e08_29 x :=
  supported_iff check_8db319d20e08_29 x
example : tests check_8db319d20e08_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1a2c3b94b74e_38 : Rule := ⟨"1a2c3b94b74e_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1a2c3b94b74e_38 (x : Evidence) :
    review check_1a2c3b94b74e_38 x = .follow ↔ supported check_1a2c3b94b74e_38 x :=
  supported_iff check_1a2c3b94b74e_38 x
example : tests check_1a2c3b94b74e_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5beb8b9688e2_28 : Rule := ⟨"5beb8b9688e2_28", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5beb8b9688e2_28 (x : Evidence) :
    review check_5beb8b9688e2_28 x = .follow ↔ supported check_5beb8b9688e2_28 x :=
  supported_iff check_5beb8b9688e2_28 x
example : tests check_5beb8b9688e2_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市民宿管理和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_81b656b923e3_26 : Rule := ⟨"81b656b923e3_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_81b656b923e3_26 (x : Evidence) :
    review check_81b656b923e3_26 x = .follow ↔ supported check_81b656b923e3_26 x :=
  supported_iff check_81b656b923e3_26 x
example : tests check_81b656b923e3_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cdb6d0aa831b_25 : Rule := ⟨"cdb6d0aa831b_25", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cdb6d0aa831b_25 (x : Evidence) :
    review check_cdb6d0aa831b_25 x = .follow ↔ supported check_cdb6d0aa831b_25 x :=
  supported_iff check_cdb6d0aa831b_25 x
example : tests check_cdb6d0aa831b_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f3bf2095b7ad_39 : Rule := ⟨"f3bf2095b7ad_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f3bf2095b7ad_39 (x : Evidence) :
    review check_f3bf2095b7ad_39 x = .follow ↔ supported check_f3bf2095b7ad_39 x :=
  supported_iff check_f3bf2095b7ad_39 x
example : tests check_f3bf2095b7ad_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3bf2095b7ad_47 : Rule := ⟨"f3bf2095b7ad_47", .criminal, "构成犯罪的"⟩
theorem rule_f3bf2095b7ad_47 (x : Evidence) :
    review check_f3bf2095b7ad_47 x = .criminal ↔ supported check_f3bf2095b7ad_47 x :=
  supported_iff check_f3bf2095b7ad_47 x
example : tests check_f3bf2095b7ad_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_acc68d3d4573_21 : Rule := ⟨"acc68d3d4573_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_acc68d3d4573_21 (x : Evidence) :
    review check_acc68d3d4573_21 x = .follow ↔ supported check_acc68d3d4573_21 x :=
  supported_iff check_acc68d3d4573_21 x
example : tests check_acc68d3d4573_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acc68d3d4573_25 : Rule := ⟨"acc68d3d4573_25", .criminal, "构成犯罪的"⟩
theorem rule_acc68d3d4573_25 (x : Evidence) :
    review check_acc68d3d4573_25 x = .criminal ↔ supported check_acc68d3d4573_25 x :=
  supported_iff check_acc68d3d4573_25 x
example : tests check_acc68d3d4573_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8ac48433caf4_29 : Rule := ⟨"8ac48433caf4_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8ac48433caf4_29 (x : Evidence) :
    review check_8ac48433caf4_29 x = .follow ↔ supported check_8ac48433caf4_29 x :=
  supported_iff check_8ac48433caf4_29 x
example : tests check_8ac48433caf4_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_167d3175d0d2_26 : Rule := ⟨"167d3175d0d2_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_167d3175d0d2_26 (x : Evidence) :
    review check_167d3175d0d2_26 x = .follow ↔ supported check_167d3175d0d2_26 x :=
  supported_iff check_167d3175d0d2_26 x
example : tests check_167d3175d0d2_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《北海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_167d3175d0d2_27 : Rule := ⟨"167d3175d0d2_27", .criminal, "构成犯罪的"⟩
theorem rule_167d3175d0d2_27 (x : Evidence) :
    review check_167d3175d0d2_27 x = .criminal ↔ supported check_167d3175d0d2_27 x :=
  supported_iff check_167d3175d0d2_27 x
example : tests check_167d3175d0d2_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
