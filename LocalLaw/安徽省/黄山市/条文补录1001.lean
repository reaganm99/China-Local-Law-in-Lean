import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e00c3f7fa86a_41 : Rule := ⟨"e00c3f7fa86a_41", .criminal, "构成犯罪的"⟩
theorem rule_e00c3f7fa86a_41 (x : Evidence) :
    review check_e00c3f7fa86a_41 x = .criminal ↔ supported check_e00c3f7fa86a_41 x :=
  supported_iff check_e00c3f7fa86a_41 x
example : tests check_e00c3f7fa86a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_8c9207a71c16_35 : Rule := ⟨"8c9207a71c16_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8c9207a71c16_35 (x : Evidence) :
    review check_8c9207a71c16_35 x = .follow ↔ supported check_8c9207a71c16_35 x :=
  supported_iff check_8c9207a71c16_35 x
example : tests check_8c9207a71c16_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_804c3d8efeb6_25 : Rule := ⟨"804c3d8efeb6_25", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_804c3d8efeb6_25 (x : Evidence) :
    review check_804c3d8efeb6_25 x = .follow ↔ supported check_804c3d8efeb6_25 x :=
  supported_iff check_804c3d8efeb6_25 x
example : tests check_804c3d8efeb6_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_1697c28ebab5_36 : Rule := ⟨"1697c28ebab5_36", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1697c28ebab5_36 (x : Evidence) :
    review check_1697c28ebab5_36 x = .follow ↔ supported check_1697c28ebab5_36 x :=
  supported_iff check_1697c28ebab5_36 x
example : tests check_1697c28ebab5_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市农药安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6d07235dbb
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8cbff785e51_28 : Rule := ⟨"d8cbff785e51_28", .criminal, "构成犯罪的"⟩
theorem rule_d8cbff785e51_28 (x : Evidence) :
    review check_d8cbff785e51_28 x = .criminal ↔ supported check_d8cbff785e51_28 x :=
  supported_iff check_d8cbff785e51_28 x
example : tests check_d8cbff785e51_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a6c185b5db5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_68630ddc37b0_25 : Rule := ⟨"68630ddc37b0_25", .criminal, "构成犯罪的"⟩
theorem rule_68630ddc37b0_25 (x : Evidence) :
    review check_68630ddc37b0_25 x = .criminal ↔ supported check_68630ddc37b0_25 x :=
  supported_iff check_68630ddc37b0_25 x
example : tests check_68630ddc37b0_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11481a4da9fc_29 : Rule := ⟨"11481a4da9fc_29", .criminal, "构成犯罪的"⟩
theorem rule_11481a4da9fc_29 (x : Evidence) :
    review check_11481a4da9fc_29 x = .criminal ↔ supported check_11481a4da9fc_29 x :=
  supported_iff check_11481a4da9fc_29 x
example : tests check_11481a4da9fc_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560e91151727d
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d51081f77de1_28 : Rule := ⟨"d51081f77de1_28", .criminal, "构成犯罪的"⟩
theorem rule_d51081f77de1_28 (x : Evidence) :
    review check_d51081f77de1_28 x = .criminal ↔ supported check_d51081f77de1_28 x :=
  supported_iff check_d51081f77de1_28 x
example : tests check_d51081f77de1_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市屯溪老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197522b9e103b68
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_0a4f9a15755d_26 : Rule := ⟨"0a4f9a15755d_26", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0a4f9a15755d_26 (x : Evidence) :
    review check_0a4f9a15755d_26 x = .follow ↔ supported check_0a4f9a15755d_26 x :=
  supported_iff check_0a4f9a15755d_26 x
example : tests check_0a4f9a15755d_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3fbcb742542d_26 : Rule := ⟨"3fbcb742542d_26", .criminal, "构成犯罪的"⟩
theorem rule_3fbcb742542d_26 (x : Evidence) :
    review check_3fbcb742542d_26 x = .criminal ↔ supported check_3fbcb742542d_26 x :=
  supported_iff check_3fbcb742542d_26 x
example : tests check_3fbcb742542d_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市徽州文书档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b68ade8046c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29a86f92f04e_28 : Rule := ⟨"29a86f92f04e_28", .criminal, "构成犯罪的"⟩
theorem rule_29a86f92f04e_28 (x : Evidence) :
    review check_29a86f92f04e_28 x = .criminal ↔ supported check_29a86f92f04e_28 x :=
  supported_iff check_29a86f92f04e_28 x
example : tests check_29a86f92f04e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第二十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_96bf4bd3dc1d_28 : Rule := ⟨"96bf4bd3dc1d_28", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_96bf4bd3dc1d_28 (x : Evidence) :
    review check_96bf4bd3dc1d_28 x = .follow ↔ supported check_96bf4bd3dc1d_28 x :=
  supported_iff check_96bf4bd3dc1d_28 x
example : tests check_96bf4bd3dc1d_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄山市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf5968606f91
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_664bf67f0ee1_23 : Rule := ⟨"664bf67f0ee1_23", .criminal, "构成犯罪的"⟩
theorem rule_664bf67f0ee1_23 (x : Evidence) :
    review check_664bf67f0ee1_23 x = .criminal ↔ supported check_664bf67f0ee1_23 x :=
  supported_iff check_664bf67f0ee1_23 x
example : tests check_664bf67f0ee1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cd4986b2bce7_26 : Rule := ⟨"cd4986b2bce7_26", .criminal, "构成犯罪的"⟩
theorem rule_cd4986b2bce7_26 (x : Evidence) :
    review check_cd4986b2bce7_26 x = .criminal ↔ supported check_cd4986b2bce7_26 x :=
  supported_iff check_cd4986b2bce7_26 x
example : tests check_cd4986b2bce7_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
