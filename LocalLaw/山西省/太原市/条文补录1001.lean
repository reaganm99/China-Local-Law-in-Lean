import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12753e8c963d_28 : Rule := ⟨"12753e8c963d_28", .criminal, "构成犯罪的"⟩
theorem rule_12753e8c963d_28 (x : Evidence) :
    review check_12753e8c963d_28 x = .criminal ↔ supported check_12753e8c963d_28 x :=
  supported_iff check_12753e8c963d_28 x
example : tests check_12753e8c963d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市中小学校教学用地保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d65ea5eac
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_22dbd4157278_13 : Rule := ⟨"22dbd4157278_13", .criminal, "构成犯罪的"⟩
theorem rule_22dbd4157278_13 (x : Evidence) :
    review check_22dbd4157278_13 x = .criminal ↔ supported check_22dbd4157278_13 x :=
  supported_iff check_22dbd4157278_13 x
example : tests check_22dbd4157278_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市人民防空工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128171d8857b5
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e9bd1489c3a_25 : Rule := ⟨"3e9bd1489c3a_25", .criminal, "构成犯罪的"⟩
theorem rule_3e9bd1489c3a_25 (x : Evidence) :
    review check_3e9bd1489c3a_25 x = .criminal ↔ supported check_3e9bd1489c3a_25 x :=
  supported_iff check_3e9bd1489c3a_25 x
example : tests check_3e9bd1489c3a_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9910a0d76cfa_42 : Rule := ⟨"9910a0d76cfa_42", .criminal, "构成犯罪的"⟩
theorem rule_9910a0d76cfa_42 (x : Evidence) :
    review check_9910a0d76cfa_42 x = .criminal ↔ supported check_9910a0d76cfa_42 x :=
  supported_iff check_9910a0d76cfa_42 x
example : tests check_9910a0d76cfa_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7284fbcbe79_57 : Rule := ⟨"c7284fbcbe79_57", .criminal, "构成犯罪的"⟩
theorem rule_c7284fbcbe79_57 (x : Evidence) :
    review check_c7284fbcbe79_57 x = .criminal ↔ supported check_c7284fbcbe79_57 x :=
  supported_iff check_c7284fbcbe79_57 x
example : tests check_c7284fbcbe79_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d6bf2d4a39f_25 : Rule := ⟨"4d6bf2d4a39f_25", .criminal, "构成犯罪的"⟩
theorem rule_4d6bf2d4a39f_25 (x : Evidence) :
    review check_4d6bf2d4a39f_25 x = .criminal ↔ supported check_4d6bf2d4a39f_25 x :=
  supported_iff check_4d6bf2d4a39f_25 x
example : tests check_4d6bf2d4a39f_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d37420083469_26 : Rule := ⟨"d37420083469_26", .criminal, "构成犯罪的"⟩
theorem rule_d37420083469_26 (x : Evidence) :
    review check_d37420083469_26 x = .criminal ↔ supported check_d37420083469_26 x :=
  supported_iff check_d37420083469_26 x
example : tests check_d37420083469_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d9d6755b5dc_62 : Rule := ⟨"8d9d6755b5dc_62", .criminal, "构成犯罪的"⟩
theorem rule_8d9d6755b5dc_62 (x : Evidence) :
    review check_8d9d6755b5dc_62 x = .criminal ↔ supported check_8d9d6755b5dc_62 x :=
  supported_iff check_8d9d6755b5dc_62 x
example : tests check_8d9d6755b5dc_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b05487710c02_66 : Rule := ⟨"b05487710c02_66", .criminal, "构成犯罪的"⟩
theorem rule_b05487710c02_66 (x : Evidence) :
    review check_b05487710c02_66 x = .criminal ↔ supported check_b05487710c02_66 x :=
  supported_iff check_b05487710c02_66 x
example : tests check_b05487710c02_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_02613bc8e383_53 : Rule := ⟨"02613bc8e383_53", .criminal, "构成犯罪的"⟩
theorem rule_02613bc8e383_53 (x : Evidence) :
    review check_02613bc8e383_53 x = .criminal ↔ supported check_02613bc8e383_53 x :=
  supported_iff check_02613bc8e383_53 x
example : tests check_02613bc8e383_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0484d56bea63_49 : Rule := ⟨"0484d56bea63_49", .criminal, "构成犯罪的"⟩
theorem rule_0484d56bea63_49 (x : Evidence) :
    review check_0484d56bea63_49 x = .criminal ↔ supported check_0484d56bea63_49 x :=
  supported_iff check_0484d56bea63_49 x
example : tests check_0484d56bea63_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa05841297a5_37 : Rule := ⟨"fa05841297a5_37", .criminal, "构成犯罪的"⟩
theorem rule_fa05841297a5_37 (x : Evidence) :
    review check_fa05841297a5_37 x = .criminal ↔ supported check_fa05841297a5_37 x :=
  supported_iff check_fa05841297a5_37 x
example : tests check_fa05841297a5_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa05841297a5_41 : Rule := ⟨"fa05841297a5_41", .criminal, "构成犯罪的"⟩
theorem rule_fa05841297a5_41 (x : Evidence) :
    review check_fa05841297a5_41 x = .criminal ↔ supported check_fa05841297a5_41 x :=
  supported_iff check_fa05841297a5_41 x
example : tests check_fa05841297a5_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b4e1c458090_30 : Rule := ⟨"0b4e1c458090_30", .criminal, "构成犯罪的"⟩
theorem rule_0b4e1c458090_30 (x : Evidence) :
    review check_0b4e1c458090_30 x = .criminal ↔ supported check_0b4e1c458090_30 x :=
  supported_iff check_0b4e1c458090_30 x
example : tests check_0b4e1c458090_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b4e1c458090_31 : Rule := ⟨"0b4e1c458090_31", .criminal, "构成犯罪的"⟩
theorem rule_0b4e1c458090_31 (x : Evidence) :
    review check_0b4e1c458090_31 x = .criminal ↔ supported check_0b4e1c458090_31 x :=
  supported_iff check_0b4e1c458090_31 x
example : tests check_0b4e1c458090_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_8a78364c442b_22 : Rule := ⟨"8a78364c442b_22", .judicial, "构成犯罪的"⟩
theorem rule_8a78364c442b_22 (x : Evidence) :
    review check_8a78364c442b_22 x = .judicial ↔ supported check_8a78364c442b_22 x :=
  supported_iff check_8a78364c442b_22 x
example : tests check_8a78364c442b_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3241ce50f9c9_28 : Rule := ⟨"3241ce50f9c9_28", .criminal, "构成犯罪的"⟩
theorem rule_3241ce50f9c9_28 (x : Evidence) :
    review check_3241ce50f9c9_28 x = .criminal ↔ supported check_3241ce50f9c9_28 x :=
  supported_iff check_3241ce50f9c9_28 x
example : tests check_3241ce50f9c9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3241ce50f9c9_30 : Rule := ⟨"3241ce50f9c9_30", .criminal, "构成犯罪的"⟩
theorem rule_3241ce50f9c9_30 (x : Evidence) :
    review check_3241ce50f9c9_30 x = .criminal ↔ supported check_3241ce50f9c9_30 x :=
  supported_iff check_3241ce50f9c9_30 x
example : tests check_3241ce50f9c9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a40f2a7cf73e_30 : Rule := ⟨"a40f2a7cf73e_30", .criminal, "构成犯罪的"⟩
theorem rule_a40f2a7cf73e_30 (x : Evidence) :
    review check_a40f2a7cf73e_30 x = .criminal ↔ supported check_a40f2a7cf73e_30 x :=
  supported_iff check_a40f2a7cf73e_30 x
example : tests check_a40f2a7cf73e_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8e921adfebe_52 : Rule := ⟨"d8e921adfebe_52", .criminal, "构成犯罪的"⟩
theorem rule_d8e921adfebe_52 (x : Evidence) :
    review check_d8e921adfebe_52 x = .criminal ↔ supported check_d8e921adfebe_52 x :=
  supported_iff check_d8e921adfebe_52 x
example : tests check_d8e921adfebe_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ab59f7882512_48 : Rule := ⟨"ab59f7882512_48", .criminal, "构成犯罪的"⟩
theorem rule_ab59f7882512_48 (x : Evidence) :
    review check_ab59f7882512_48 x = .criminal ↔ supported check_ab59f7882512_48 x :=
  supported_iff check_ab59f7882512_48 x
example : tests check_ab59f7882512_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d7fe684ef23_45 : Rule := ⟨"0d7fe684ef23_45", .criminal, "构成犯罪的"⟩
theorem rule_0d7fe684ef23_45 (x : Evidence) :
    review check_0d7fe684ef23_45 x = .criminal ↔ supported check_0d7fe684ef23_45 x :=
  supported_iff check_0d7fe684ef23_45 x
example : tests check_0d7fe684ef23_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第六十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_95e8e9156565_63 : Rule := ⟨"95e8e9156565_63", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_95e8e9156565_63 (x : Evidence) :
    review check_95e8e9156565_63 x = .follow ↔ supported check_95e8e9156565_63 x :=
  supported_iff check_95e8e9156565_63 x
example : tests check_95e8e9156565_63 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e25811167d23_55 : Rule := ⟨"e25811167d23_55", .criminal, "构成犯罪的"⟩
theorem rule_e25811167d23_55 (x : Evidence) :
    review check_e25811167d23_55 x = .criminal ↔ supported check_e25811167d23_55 x :=
  supported_iff check_e25811167d23_55 x
example : tests check_e25811167d23_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67c417e9b154_49 : Rule := ⟨"67c417e9b154_49", .criminal, "构成犯罪的"⟩
theorem rule_67c417e9b154_49 (x : Evidence) :
    review check_67c417e9b154_49 x = .criminal ↔ supported check_67c417e9b154_49 x :=
  supported_iff check_67c417e9b154_49 x
example : tests check_67c417e9b154_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_67c417e9b154_50 : Rule := ⟨"67c417e9b154_50", .criminal, "构成犯罪的"⟩
theorem rule_67c417e9b154_50 (x : Evidence) :
    review check_67c417e9b154_50 x = .criminal ↔ supported check_67c417e9b154_50 x :=
  supported_iff check_67c417e9b154_50 x
example : tests check_67c417e9b154_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51625aff058f_42 : Rule := ⟨"51625aff058f_42", .criminal, "构成犯罪的"⟩
theorem rule_51625aff058f_42 (x : Evidence) :
    review check_51625aff058f_42 x = .criminal ↔ supported check_51625aff058f_42 x :=
  supported_iff check_51625aff058f_42 x
example : tests check_51625aff058f_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2ddfae5d921_51 : Rule := ⟨"c2ddfae5d921_51", .criminal, "构成犯罪的"⟩
theorem rule_c2ddfae5d921_51 (x : Evidence) :
    review check_c2ddfae5d921_51 x = .criminal ↔ supported check_c2ddfae5d921_51 x :=
  supported_iff check_c2ddfae5d921_51 x
example : tests check_c2ddfae5d921_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eb9b05a7743c_30 : Rule := ⟨"eb9b05a7743c_30", .criminal, "构成犯罪的"⟩
theorem rule_eb9b05a7743c_30 (x : Evidence) :
    review check_eb9b05a7743c_30 x = .criminal ↔ supported check_eb9b05a7743c_30 x :=
  supported_iff check_eb9b05a7743c_30 x
example : tests check_eb9b05a7743c_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_177735afc76c_50 : Rule := ⟨"177735afc76c_50", .criminal, "构成犯罪的"⟩
theorem rule_177735afc76c_50 (x : Evidence) :
    review check_177735afc76c_50 x = .criminal ↔ supported check_177735afc76c_50 x :=
  supported_iff check_177735afc76c_50 x
example : tests check_177735afc76c_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4875b17260ec_29 : Rule := ⟨"4875b17260ec_29", .criminal, "构成犯罪的"⟩
theorem rule_4875b17260ec_29 (x : Evidence) :
    review check_4875b17260ec_29 x = .criminal ↔ supported check_4875b17260ec_29 x :=
  supported_iff check_4875b17260ec_29 x
example : tests check_4875b17260ec_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4875b17260ec_30 : Rule := ⟨"4875b17260ec_30", .criminal, "构成犯罪的"⟩
theorem rule_4875b17260ec_30 (x : Evidence) :
    review check_4875b17260ec_30 x = .criminal ↔ supported check_4875b17260ec_30 x :=
  supported_iff check_4875b17260ec_30 x
example : tests check_4875b17260ec_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f42d9794473_31 : Rule := ⟨"6f42d9794473_31", .criminal, "构成犯罪的"⟩
theorem rule_6f42d9794473_31 (x : Evidence) :
    review check_6f42d9794473_31 x = .criminal ↔ supported check_6f42d9794473_31 x :=
  supported_iff check_6f42d9794473_31 x
example : tests check_6f42d9794473_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a835eea91058_39 : Rule := ⟨"a835eea91058_39", .criminal, "构成犯罪的"⟩
theorem rule_a835eea91058_39 (x : Evidence) :
    review check_a835eea91058_39 x = .criminal ↔ supported check_a835eea91058_39 x :=
  supported_iff check_a835eea91058_39 x
example : tests check_a835eea91058_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_66330a78c297_27 : Rule := ⟨"66330a78c297_27", .criminal, "构成犯罪的"⟩
theorem rule_66330a78c297_27 (x : Evidence) :
    review check_66330a78c297_27 x = .criminal ↔ supported check_66330a78c297_27 x :=
  supported_iff check_66330a78c297_27 x
example : tests check_66330a78c297_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be0e44880a10_52 : Rule := ⟨"be0e44880a10_52", .criminal, "构成犯罪的"⟩
theorem rule_be0e44880a10_52 (x : Evidence) :
    review check_be0e44880a10_52 x = .criminal ↔ supported check_be0e44880a10_52 x :=
  supported_iff check_be0e44880a10_52 x
example : tests check_be0e44880a10_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be0e44880a10_53 : Rule := ⟨"be0e44880a10_53", .criminal, "构成犯罪的"⟩
theorem rule_be0e44880a10_53 (x : Evidence) :
    review check_be0e44880a10_53 x = .criminal ↔ supported check_be0e44880a10_53 x :=
  supported_iff check_be0e44880a10_53 x
example : tests check_be0e44880a10_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be0e44880a10_54 : Rule := ⟨"be0e44880a10_54", .criminal, "构成犯罪的"⟩
theorem rule_be0e44880a10_54 (x : Evidence) :
    review check_be0e44880a10_54 x = .criminal ↔ supported check_be0e44880a10_54 x :=
  supported_iff check_be0e44880a10_54 x
example : tests check_be0e44880a10_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be0e44880a10_55 : Rule := ⟨"be0e44880a10_55", .criminal, "构成犯罪的"⟩
theorem rule_be0e44880a10_55 (x : Evidence) :
    review check_be0e44880a10_55 x = .criminal ↔ supported check_be0e44880a10_55 x :=
  supported_iff check_be0e44880a10_55 x
example : tests check_be0e44880a10_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_be0e44880a10_56 : Rule := ⟨"be0e44880a10_56", .criminal, "构成犯罪的"⟩
theorem rule_be0e44880a10_56 (x : Evidence) :
    review check_be0e44880a10_56 x = .criminal ↔ supported check_be0e44880a10_56 x :=
  supported_iff check_be0e44880a10_56 x
example : tests check_be0e44880a10_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第四十六条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d90e3285a65_46 : Rule := ⟨"3d90e3285a65_46", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_3d90e3285a65_46 (x : Evidence) :
    review check_3d90e3285a65_46 x = .criminal ↔ supported check_3d90e3285a65_46 x :=
  supported_iff check_3d90e3285a65_46 x
example : tests check_3d90e3285a65_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf479d4cf2c6_30 : Rule := ⟨"bf479d4cf2c6_30", .criminal, "构成犯罪的"⟩
theorem rule_bf479d4cf2c6_30 (x : Evidence) :
    review check_bf479d4cf2c6_30 x = .criminal ↔ supported check_bf479d4cf2c6_30 x :=
  supported_iff check_bf479d4cf2c6_30 x
example : tests check_bf479d4cf2c6_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_978e1ca95937_59 : Rule := ⟨"978e1ca95937_59", .criminal, "构成犯罪的"⟩
theorem rule_978e1ca95937_59 (x : Evidence) :
    review check_978e1ca95937_59 x = .criminal ↔ supported check_978e1ca95937_59 x :=
  supported_iff check_978e1ca95937_59 x
example : tests check_978e1ca95937_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_978e1ca95937_60 : Rule := ⟨"978e1ca95937_60", .criminal, "构成犯罪的"⟩
theorem rule_978e1ca95937_60 (x : Evidence) :
    review check_978e1ca95937_60 x = .criminal ↔ supported check_978e1ca95937_60 x :=
  supported_iff check_978e1ca95937_60 x
example : tests check_978e1ca95937_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ade98f2ce3fb_34 : Rule := ⟨"ade98f2ce3fb_34", .criminal, "构成犯罪的"⟩
theorem rule_ade98f2ce3fb_34 (x : Evidence) :
    review check_ade98f2ce3fb_34 x = .criminal ↔ supported check_ade98f2ce3fb_34 x :=
  supported_iff check_ade98f2ce3fb_34 x
example : tests check_ade98f2ce3fb_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ade98f2ce3fb_35 : Rule := ⟨"ade98f2ce3fb_35", .criminal, "构成犯罪的"⟩
theorem rule_ade98f2ce3fb_35 (x : Evidence) :
    review check_ade98f2ce3fb_35 x = .criminal ↔ supported check_ade98f2ce3fb_35 x :=
  supported_iff check_ade98f2ce3fb_35 x
example : tests check_ade98f2ce3fb_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d817394c7037_42 : Rule := ⟨"d817394c7037_42", .criminal, "构成犯罪的"⟩
theorem rule_d817394c7037_42 (x : Evidence) :
    review check_d817394c7037_42 x = .criminal ↔ supported check_d817394c7037_42 x :=
  supported_iff check_d817394c7037_42 x
example : tests check_d817394c7037_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第四十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d817394c7037_43 : Rule := ⟨"d817394c7037_43", .regulations, "法律、法规另有规定的"⟩
theorem rule_d817394c7037_43 (x : Evidence) :
    review check_d817394c7037_43 x = .follow ↔ supported check_d817394c7037_43 x :=
  supported_iff check_d817394c7037_43 x
example : tests check_d817394c7037_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b305528cc6c1_28 : Rule := ⟨"b305528cc6c1_28", .criminal, "构成犯罪的"⟩
theorem rule_b305528cc6c1_28 (x : Evidence) :
    review check_b305528cc6c1_28 x = .criminal ↔ supported check_b305528cc6c1_28 x :=
  supported_iff check_b305528cc6c1_28 x
example : tests check_b305528cc6c1_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1be7eda5f05_22 : Rule := ⟨"b1be7eda5f05_22", .criminal, "构成犯罪的"⟩
theorem rule_b1be7eda5f05_22 (x : Evidence) :
    review check_b1be7eda5f05_22 x = .criminal ↔ supported check_b1be7eda5f05_22 x :=
  supported_iff check_b1be7eda5f05_22 x
example : tests check_b1be7eda5f05_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5289593fbb88_27 : Rule := ⟨"5289593fbb88_27", .criminal, "构成犯罪的"⟩
theorem rule_5289593fbb88_27 (x : Evidence) :
    review check_5289593fbb88_27 x = .criminal ↔ supported check_5289593fbb88_27 x :=
  supported_iff check_5289593fbb88_27 x
example : tests check_5289593fbb88_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce1786100d58_25 : Rule := ⟨"ce1786100d58_25", .criminal, "构成犯罪的"⟩
theorem rule_ce1786100d58_25 (x : Evidence) :
    review check_ce1786100d58_25 x = .criminal ↔ supported check_ce1786100d58_25 x :=
  supported_iff check_ce1786100d58_25 x
example : tests check_ce1786100d58_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7d3b02e592c_36 : Rule := ⟨"d7d3b02e592c_36", .criminal, "构成犯罪的"⟩
theorem rule_d7d3b02e592c_36 (x : Evidence) :
    review check_d7d3b02e592c_36 x = .criminal ↔ supported check_d7d3b02e592c_36 x :=
  supported_iff check_d7d3b02e592c_36 x
example : tests check_d7d3b02e592c_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ba9e0822b7a_40 : Rule := ⟨"6ba9e0822b7a_40", .criminal, "构成犯罪的"⟩
theorem rule_6ba9e0822b7a_40 (x : Evidence) :
    review check_6ba9e0822b7a_40 x = .criminal ↔ supported check_6ba9e0822b7a_40 x :=
  supported_iff check_6ba9e0822b7a_40 x
example : tests check_6ba9e0822b7a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5adcd3d18e69_53 : Rule := ⟨"5adcd3d18e69_53", .criminal, "构成犯罪的"⟩
theorem rule_5adcd3d18e69_53 (x : Evidence) :
    review check_5adcd3d18e69_53 x = .criminal ↔ supported check_5adcd3d18e69_53 x :=
  supported_iff check_5adcd3d18e69_53 x
example : tests check_5adcd3d18e69_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da2ff37411b1_29 : Rule := ⟨"da2ff37411b1_29", .criminal, "构成犯罪的"⟩
theorem rule_da2ff37411b1_29 (x : Evidence) :
    review check_da2ff37411b1_29 x = .criminal ↔ supported check_da2ff37411b1_29 x :=
  supported_iff check_da2ff37411b1_29 x
example : tests check_da2ff37411b1_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da2ff37411b1_30 : Rule := ⟨"da2ff37411b1_30", .criminal, "构成犯罪的"⟩
theorem rule_da2ff37411b1_30 (x : Evidence) :
    review check_da2ff37411b1_30 x = .criminal ↔ supported check_da2ff37411b1_30 x :=
  supported_iff check_da2ff37411b1_30 x
example : tests check_da2ff37411b1_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7b021c09fea8_40 : Rule := ⟨"7b021c09fea8_40", .criminal, "构成犯罪的"⟩
theorem rule_7b021c09fea8_40 (x : Evidence) :
    review check_7b021c09fea8_40 x = .criminal ↔ supported check_7b021c09fea8_40 x :=
  supported_iff check_7b021c09fea8_40 x
example : tests check_7b021c09fea8_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1364724a2e98_37 : Rule := ⟨"1364724a2e98_37", .criminal, "构成犯罪的"⟩
theorem rule_1364724a2e98_37 (x : Evidence) :
    review check_1364724a2e98_37 x = .criminal ↔ supported check_1364724a2e98_37 x :=
  supported_iff check_1364724a2e98_37 x
example : tests check_1364724a2e98_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9475638fdb3_63 : Rule := ⟨"a9475638fdb3_63", .criminal, "构成犯罪的"⟩
theorem rule_a9475638fdb3_63 (x : Evidence) :
    review check_a9475638fdb3_63 x = .criminal ↔ supported check_a9475638fdb3_63 x :=
  supported_iff check_a9475638fdb3_63 x
example : tests check_a9475638fdb3_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d1e46b165a9_46 : Rule := ⟨"0d1e46b165a9_46", .criminal, "构成犯罪的"⟩
theorem rule_0d1e46b165a9_46 (x : Evidence) :
    review check_0d1e46b165a9_46 x = .criminal ↔ supported check_0d1e46b165a9_46 x :=
  supported_iff check_0d1e46b165a9_46 x
example : tests check_0d1e46b165a9_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d1e46b165a9_47 : Rule := ⟨"0d1e46b165a9_47", .criminal, "构成犯罪的"⟩
theorem rule_0d1e46b165a9_47 (x : Evidence) :
    review check_0d1e46b165a9_47 x = .criminal ↔ supported check_0d1e46b165a9_47 x :=
  supported_iff check_0d1e46b165a9_47 x
example : tests check_0d1e46b165a9_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_785c70d9d9af_44 : Rule := ⟨"785c70d9d9af_44", .criminal, "构成犯罪的"⟩
theorem rule_785c70d9d9af_44 (x : Evidence) :
    review check_785c70d9d9af_44 x = .criminal ↔ supported check_785c70d9d9af_44 x :=
  supported_iff check_785c70d9d9af_44 x
example : tests check_785c70d9d9af_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_034014c7c57e_44 : Rule := ⟨"034014c7c57e_44", .criminal, "构成犯罪的"⟩
theorem rule_034014c7c57e_44 (x : Evidence) :
    review check_034014c7c57e_44 x = .criminal ↔ supported check_034014c7c57e_44 x :=
  supported_iff check_034014c7c57e_44 x
example : tests check_034014c7c57e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_efcbc5125ba5_51 : Rule := ⟨"efcbc5125ba5_51", .criminal, "构成犯罪的"⟩
theorem rule_efcbc5125ba5_51 (x : Evidence) :
    review check_efcbc5125ba5_51 x = .criminal ↔ supported check_efcbc5125ba5_51 x :=
  supported_iff check_efcbc5125ba5_51 x
example : tests check_efcbc5125ba5_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0edf19583ac1_7 : Rule := ⟨"0edf19583ac1_7", .criminal, "构成犯罪的"⟩
theorem rule_0edf19583ac1_7 (x : Evidence) :
    review check_0edf19583ac1_7 x = .criminal ↔ supported check_0edf19583ac1_7 x :=
  supported_iff check_0edf19583ac1_7 x
example : tests check_0edf19583ac1_7 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7aa0757f96b2_39 : Rule := ⟨"7aa0757f96b2_39", .criminal, "构成犯罪的"⟩
theorem rule_7aa0757f96b2_39 (x : Evidence) :
    review check_7aa0757f96b2_39 x = .criminal ↔ supported check_7aa0757f96b2_39 x :=
  supported_iff check_7aa0757f96b2_39 x
example : tests check_7aa0757f96b2_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7aa0757f96b2_40 : Rule := ⟨"7aa0757f96b2_40", .criminal, "构成犯罪的"⟩
theorem rule_7aa0757f96b2_40 (x : Evidence) :
    review check_7aa0757f96b2_40 x = .criminal ↔ supported check_7aa0757f96b2_40 x :=
  supported_iff check_7aa0757f96b2_40 x
example : tests check_7aa0757f96b2_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7aa0757f96b2_41 : Rule := ⟨"7aa0757f96b2_41", .criminal, "构成犯罪的"⟩
theorem rule_7aa0757f96b2_41 (x : Evidence) :
    review check_7aa0757f96b2_41 x = .criminal ↔ supported check_7aa0757f96b2_41 x :=
  supported_iff check_7aa0757f96b2_41 x
example : tests check_7aa0757f96b2_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e83094b3ac4_18 : Rule := ⟨"1e83094b3ac4_18", .criminal, "构成犯罪的"⟩
theorem rule_1e83094b3ac4_18 (x : Evidence) :
    review check_1e83094b3ac4_18 x = .criminal ↔ supported check_1e83094b3ac4_18 x :=
  supported_iff check_1e83094b3ac4_18 x
example : tests check_1e83094b3ac4_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bca7d91571b_44 : Rule := ⟨"4bca7d91571b_44", .criminal, "构成犯罪的"⟩
theorem rule_4bca7d91571b_44 (x : Evidence) :
    review check_4bca7d91571b_44 x = .criminal ↔ supported check_4bca7d91571b_44 x :=
  supported_iff check_4bca7d91571b_44 x
example : tests check_4bca7d91571b_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85861e3d6f3a_55 : Rule := ⟨"85861e3d6f3a_55", .criminal, "构成犯罪的"⟩
theorem rule_85861e3d6f3a_55 (x : Evidence) :
    review check_85861e3d6f3a_55 x = .criminal ↔ supported check_85861e3d6f3a_55 x :=
  supported_iff check_85861e3d6f3a_55 x
example : tests check_85861e3d6f3a_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8a3ff8ccc4bd_37 : Rule := ⟨"8a3ff8ccc4bd_37", .criminal, "构成犯罪的"⟩
theorem rule_8a3ff8ccc4bd_37 (x : Evidence) :
    review check_8a3ff8ccc4bd_37 x = .criminal ↔ supported check_8a3ff8ccc4bd_37 x :=
  supported_iff check_8a3ff8ccc4bd_37 x
example : tests check_8a3ff8ccc4bd_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dad72953b103_42 : Rule := ⟨"dad72953b103_42", .criminal, "构成犯罪的"⟩
theorem rule_dad72953b103_42 (x : Evidence) :
    review check_dad72953b103_42 x = .criminal ↔ supported check_dad72953b103_42 x :=
  supported_iff check_dad72953b103_42 x
example : tests check_dad72953b103_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3a1147da111_15 : Rule := ⟨"e3a1147da111_15", .criminal, "构成犯罪的"⟩
theorem rule_e3a1147da111_15 (x : Evidence) :
    review check_e3a1147da111_15 x = .criminal ↔ supported check_e3a1147da111_15 x :=
  supported_iff check_e3a1147da111_15 x
example : tests check_e3a1147da111_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58a46af76686_69 : Rule := ⟨"58a46af76686_69", .criminal, "构成犯罪的"⟩
theorem rule_58a46af76686_69 (x : Evidence) :
    review check_58a46af76686_69 x = .criminal ↔ supported check_58a46af76686_69 x :=
  supported_iff check_58a46af76686_69 x
example : tests check_58a46af76686_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58a46af76686_74 : Rule := ⟨"58a46af76686_74", .criminal, "构成犯罪的"⟩
theorem rule_58a46af76686_74 (x : Evidence) :
    review check_58a46af76686_74 x = .criminal ↔ supported check_58a46af76686_74 x :=
  supported_iff check_58a46af76686_74 x
example : tests check_58a46af76686_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16545f4b3045_27 : Rule := ⟨"16545f4b3045_27", .criminal, "构成犯罪的"⟩
theorem rule_16545f4b3045_27 (x : Evidence) :
    review check_16545f4b3045_27 x = .criminal ↔ supported check_16545f4b3045_27 x :=
  supported_iff check_16545f4b3045_27 x
example : tests check_16545f4b3045_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
