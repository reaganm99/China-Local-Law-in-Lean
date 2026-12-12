import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2edb1bc5388_36 : Rule := ⟨"b2edb1bc5388_36", .criminal, "构成犯罪的"⟩
theorem rule_b2edb1bc5388_36 (x : Evidence) :
    review check_b2edb1bc5388_36 x = .criminal ↔ supported check_b2edb1bc5388_36 x :=
  supported_iff check_b2edb1bc5388_36 x
example : tests check_b2edb1bc5388_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b771d4e7926d5
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a5727a6fbf98_56 : Rule := ⟨"a5727a6fbf98_56", .criminal, "构成犯罪的"⟩
theorem rule_a5727a6fbf98_56 (x : Evidence) :
    review check_a5727a6fbf98_56 x = .criminal ↔ supported check_a5727a6fbf98_56 x :=
  supported_iff check_a5727a6fbf98_56 x
example : tests check_a5727a6fbf98_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8eac5d407c67_32 : Rule := ⟨"8eac5d407c67_32", .criminal, "构成犯罪的"⟩
theorem rule_8eac5d407c67_32 (x : Evidence) :
    review check_8eac5d407c67_32 x = .criminal ↔ supported check_8eac5d407c67_32 x :=
  supported_iff check_8eac5d407c67_32 x
example : tests check_8eac5d407c67_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee848b5b04cf_33 : Rule := ⟨"ee848b5b04cf_33", .criminal, "构成犯罪的"⟩
theorem rule_ee848b5b04cf_33 (x : Evidence) :
    review check_ee848b5b04cf_33 x = .criminal ↔ supported check_ee848b5b04cf_33 x :=
  supported_iff check_ee848b5b04cf_33 x
example : tests check_ee848b5b04cf_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee848b5b04cf_34 : Rule := ⟨"ee848b5b04cf_34", .criminal, "构成犯罪的"⟩
theorem rule_ee848b5b04cf_34 (x : Evidence) :
    review check_ee848b5b04cf_34 x = .criminal ↔ supported check_ee848b5b04cf_34 x :=
  supported_iff check_ee848b5b04cf_34 x
example : tests check_ee848b5b04cf_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc12a371715c_39 : Rule := ⟨"bc12a371715c_39", .criminal, "构成犯罪的"⟩
theorem rule_bc12a371715c_39 (x : Evidence) :
    review check_bc12a371715c_39 x = .criminal ↔ supported check_bc12a371715c_39 x :=
  supported_iff check_bc12a371715c_39 x
example : tests check_bc12a371715c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc12a371715c_43 : Rule := ⟨"bc12a371715c_43", .criminal, "构成犯罪的"⟩
theorem rule_bc12a371715c_43 (x : Evidence) :
    review check_bc12a371715c_43 x = .criminal ↔ supported check_bc12a371715c_43 x :=
  supported_iff check_bc12a371715c_43 x
example : tests check_bc12a371715c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc12a371715c_44 : Rule := ⟨"bc12a371715c_44", .criminal, "构成犯罪的"⟩
theorem rule_bc12a371715c_44 (x : Evidence) :
    review check_bc12a371715c_44 x = .criminal ↔ supported check_bc12a371715c_44 x :=
  supported_iff check_bc12a371715c_44 x
example : tests check_bc12a371715c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842290301ab
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0000635c91b0_18 : Rule := ⟨"0000635c91b0_18", .criminal, "构成犯罪的"⟩
theorem rule_0000635c91b0_18 (x : Evidence) :
    review check_0000635c91b0_18 x = .criminal ↔ supported check_0000635c91b0_18 x :=
  supported_iff check_0000635c91b0_18 x
example : tests check_0000635c91b0_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee428110763c_47 : Rule := ⟨"ee428110763c_47", .criminal, "构成犯罪的"⟩
theorem rule_ee428110763c_47 (x : Evidence) :
    review check_ee428110763c_47 x = .criminal ↔ supported check_ee428110763c_47 x :=
  supported_iff check_ee428110763c_47 x
example : tests check_ee428110763c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128404e827fce
原文节选
第九条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_faca61ffbb45_9 : Rule := ⟨"faca61ffbb45_9", .criminal, "构成犯罪的"⟩
theorem rule_faca61ffbb45_9 (x : Evidence) :
    review check_faca61ffbb45_9 x = .criminal ↔ supported check_faca61ffbb45_9 x :=
  supported_iff check_faca61ffbb45_9 x
example : tests check_faca61ffbb45_9 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10d60a1ac5a5_15 : Rule := ⟨"10d60a1ac5a5_15", .criminal, "构成犯罪的"⟩
theorem rule_10d60a1ac5a5_15 (x : Evidence) :
    review check_10d60a1ac5a5_15 x = .criminal ↔ supported check_10d60a1ac5a5_15 x :=
  supported_iff check_10d60a1ac5a5_15 x
example : tests check_10d60a1ac5a5_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38b348623363_49 : Rule := ⟨"38b348623363_49", .criminal, "构成犯罪的"⟩
theorem rule_38b348623363_49 (x : Evidence) :
    review check_38b348623363_49 x = .criminal ↔ supported check_38b348623363_49 x :=
  supported_iff check_38b348623363_49 x
example : tests check_38b348623363_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38b348623363_51 : Rule := ⟨"38b348623363_51", .criminal, "构成犯罪的"⟩
theorem rule_38b348623363_51 (x : Evidence) :
    review check_38b348623363_51 x = .criminal ↔ supported check_38b348623363_51 x :=
  supported_iff check_38b348623363_51 x
example : tests check_38b348623363_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_38b348623363_52 : Rule := ⟨"38b348623363_52", .criminal, "构成犯罪的"⟩
theorem rule_38b348623363_52 (x : Evidence) :
    review check_38b348623363_52 x = .criminal ↔ supported check_38b348623363_52 x :=
  supported_iff check_38b348623363_52 x
example : tests check_38b348623363_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_984b277318d8_43 : Rule := ⟨"984b277318d8_43", .criminal, "构成犯罪的"⟩
theorem rule_984b277318d8_43 (x : Evidence) :
    review check_984b277318d8_43 x = .criminal ↔ supported check_984b277318d8_43 x :=
  supported_iff check_984b277318d8_43 x
example : tests check_984b277318d8_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_984b277318d8_45 : Rule := ⟨"984b277318d8_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_984b277318d8_45 (x : Evidence) :
    review check_984b277318d8_45 x = .follow ↔ supported check_984b277318d8_45 x :=
  supported_iff check_984b277318d8_45 x
example : tests check_984b277318d8_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98c9515980b5_56 : Rule := ⟨"98c9515980b5_56", .criminal, "构成犯罪的"⟩
theorem rule_98c9515980b5_56 (x : Evidence) :
    review check_98c9515980b5_56 x = .criminal ↔ supported check_98c9515980b5_56 x :=
  supported_iff check_98c9515980b5_56 x
example : tests check_98c9515980b5_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5097f06455cc_80 : Rule := ⟨"5097f06455cc_80", .criminal, "构成犯罪的"⟩
theorem rule_5097f06455cc_80 (x : Evidence) :
    review check_5097f06455cc_80 x = .criminal ↔ supported check_5097f06455cc_80 x :=
  supported_iff check_5097f06455cc_80 x
example : tests check_5097f06455cc_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5097f06455cc_85 : Rule := ⟨"5097f06455cc_85", .criminal, "构成犯罪的"⟩
theorem rule_5097f06455cc_85 (x : Evidence) :
    review check_5097f06455cc_85 x = .criminal ↔ supported check_5097f06455cc_85 x :=
  supported_iff check_5097f06455cc_85 x
example : tests check_5097f06455cc_85 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_941dbcbe1aaf_33 : Rule := ⟨"941dbcbe1aaf_33", .criminal, "构成犯罪的"⟩
theorem rule_941dbcbe1aaf_33 (x : Evidence) :
    review check_941dbcbe1aaf_33 x = .criminal ↔ supported check_941dbcbe1aaf_33 x :=
  supported_iff check_941dbcbe1aaf_33 x
example : tests check_941dbcbe1aaf_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03304b9e1c24_56 : Rule := ⟨"03304b9e1c24_56", .criminal, "构成犯罪的"⟩
theorem rule_03304b9e1c24_56 (x : Evidence) :
    review check_03304b9e1c24_56 x = .criminal ↔ supported check_03304b9e1c24_56 x :=
  supported_iff check_03304b9e1c24_56 x
example : tests check_03304b9e1c24_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4726bd58a5b3_38 : Rule := ⟨"4726bd58a5b3_38", .criminal, "构成犯罪的"⟩
theorem rule_4726bd58a5b3_38 (x : Evidence) :
    review check_4726bd58a5b3_38 x = .criminal ↔ supported check_4726bd58a5b3_38 x :=
  supported_iff check_4726bd58a5b3_38 x
example : tests check_4726bd58a5b3_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4726bd58a5b3_39 : Rule := ⟨"4726bd58a5b3_39", .criminal, "构成犯罪的"⟩
theorem rule_4726bd58a5b3_39 (x : Evidence) :
    review check_4726bd58a5b3_39 x = .criminal ↔ supported check_4726bd58a5b3_39 x :=
  supported_iff check_4726bd58a5b3_39 x
example : tests check_4726bd58a5b3_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4726bd58a5b3_40 : Rule := ⟨"4726bd58a5b3_40", .criminal, "构成犯罪的"⟩
theorem rule_4726bd58a5b3_40 (x : Evidence) :
    review check_4726bd58a5b3_40 x = .criminal ↔ supported check_4726bd58a5b3_40 x :=
  supported_iff check_4726bd58a5b3_40 x
example : tests check_4726bd58a5b3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省化妆品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a78a45700c1
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da649505dfcc_63 : Rule := ⟨"da649505dfcc_63", .criminal, "构成犯罪的"⟩
theorem rule_da649505dfcc_63 (x : Evidence) :
    review check_da649505dfcc_63 x = .criminal ↔ supported check_da649505dfcc_63 x :=
  supported_iff check_da649505dfcc_63 x
example : tests check_da649505dfcc_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6653551a691d_19 : Rule := ⟨"6653551a691d_19", .criminal, "构成犯罪的"⟩
theorem rule_6653551a691d_19 (x : Evidence) :
    review check_6653551a691d_19 x = .criminal ↔ supported check_6653551a691d_19 x :=
  supported_iff check_6653551a691d_19 x
example : tests check_6653551a691d_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8c061280b
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49e727816ee5_14 : Rule := ⟨"49e727816ee5_14", .criminal, "构成犯罪的"⟩
theorem rule_49e727816ee5_14 (x : Evidence) :
    review check_49e727816ee5_14 x = .criminal ↔ supported check_49e727816ee5_14 x :=
  supported_iff check_49e727816ee5_14 x
example : tests check_49e727816ee5_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d2c208bd80d_44 : Rule := ⟨"4d2c208bd80d_44", .criminal, "构成犯罪的"⟩
theorem rule_4d2c208bd80d_44 (x : Evidence) :
    review check_4d2c208bd80d_44 x = .criminal ↔ supported check_4d2c208bd80d_44 x :=
  supported_iff check_4d2c208bd80d_44 x
example : tests check_4d2c208bd80d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a240eddbb710_32 : Rule := ⟨"a240eddbb710_32", .criminal, "构成犯罪的"⟩
theorem rule_a240eddbb710_32 (x : Evidence) :
    review check_a240eddbb710_32 x = .criminal ↔ supported check_a240eddbb710_32 x :=
  supported_iff check_a240eddbb710_32 x
example : tests check_a240eddbb710_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a240eddbb710_34 : Rule := ⟨"a240eddbb710_34", .criminal, "构成犯罪的"⟩
theorem rule_a240eddbb710_34 (x : Evidence) :
    review check_a240eddbb710_34 x = .criminal ↔ supported check_a240eddbb710_34 x :=
  supported_iff check_a240eddbb710_34 x
example : tests check_a240eddbb710_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省国防教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c016532b8253701d3
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39cdaeadabad_37 : Rule := ⟨"39cdaeadabad_37", .criminal, "构成犯罪的"⟩
theorem rule_39cdaeadabad_37 (x : Evidence) :
    review check_39cdaeadabad_37 x = .criminal ↔ supported check_39cdaeadabad_37 x :=
  supported_iff check_39cdaeadabad_37 x
example : tests check_39cdaeadabad_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7e614c390f1_20 : Rule := ⟨"b7e614c390f1_20", .criminal, "构成犯罪的"⟩
theorem rule_b7e614c390f1_20 (x : Evidence) :
    review check_b7e614c390f1_20 x = .criminal ↔ supported check_b7e614c390f1_20 x :=
  supported_iff check_b7e614c390f1_20 x
example : tests check_b7e614c390f1_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7e614c390f1_23 : Rule := ⟨"b7e614c390f1_23", .criminal, "构成犯罪的"⟩
theorem rule_b7e614c390f1_23 (x : Evidence) :
    review check_b7e614c390f1_23 x = .criminal ↔ supported check_b7e614c390f1_23 x :=
  supported_iff check_b7e614c390f1_23 x
example : tests check_b7e614c390f1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7e614c390f1_24 : Rule := ⟨"b7e614c390f1_24", .criminal, "构成犯罪的"⟩
theorem rule_b7e614c390f1_24 (x : Evidence) :
    review check_b7e614c390f1_24 x = .criminal ↔ supported check_b7e614c390f1_24 x :=
  supported_iff check_b7e614c390f1_24 x
example : tests check_b7e614c390f1_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_1495b88b4382_38 : Rule := ⟨"1495b88b4382_38", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_1495b88b4382_38 (x : Evidence) :
    review check_1495b88b4382_38 x = .follow ↔ supported check_1495b88b4382_38 x :=
  supported_iff check_1495b88b4382_38 x
example : tests check_1495b88b4382_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de589094c9ee_33 : Rule := ⟨"de589094c9ee_33", .criminal, "构成犯罪的"⟩
theorem rule_de589094c9ee_33 (x : Evidence) :
    review check_de589094c9ee_33 x = .criminal ↔ supported check_de589094c9ee_33 x :=
  supported_iff check_de589094c9ee_33 x
example : tests check_de589094c9ee_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_86e00acbdc40_30 : Rule := ⟨"86e00acbdc40_30", .criminal, "构成犯罪的"⟩
theorem rule_86e00acbdc40_30 (x : Evidence) :
    review check_86e00acbdc40_30 x = .criminal ↔ supported check_86e00acbdc40_30 x :=
  supported_iff check_86e00acbdc40_30 x
example : tests check_86e00acbdc40_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省地理标志条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533b37dcb7c49
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10d10634e36c_26 : Rule := ⟨"10d10634e36c_26", .criminal, "构成犯罪的"⟩
theorem rule_10d10634e36c_26 (x : Evidence) :
    review check_10d10634e36c_26 x = .criminal ↔ supported check_10d10634e36c_26 x :=
  supported_iff check_10d10634e36c_26 x
example : tests check_10d10634e36c_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dca7ece526e2_27 : Rule := ⟨"dca7ece526e2_27", .criminal, "构成犯罪的"⟩
theorem rule_dca7ece526e2_27 (x : Evidence) :
    review check_dca7ece526e2_27 x = .criminal ↔ supported check_dca7ece526e2_27 x :=
  supported_iff check_dca7ece526e2_27 x
example : tests check_dca7ece526e2_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城镇华侨房屋征收补偿规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd25c9d95efa
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3b68abb5c63_13 : Rule := ⟨"f3b68abb5c63_13", .criminal, "构成犯罪的"⟩
theorem rule_f3b68abb5c63_13 (x : Evidence) :
    review check_f3b68abb5c63_13 x = .criminal ↔ supported check_f3b68abb5c63_13 x :=
  supported_iff check_f3b68abb5c63_13 x
example : tests check_f3b68abb5c63_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_82befb60cb79_2 : Rule := ⟨"82befb60cb79_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_82befb60cb79_2 (x : Evidence) :
    review check_82befb60cb79_2 x = .follow ↔ supported check_82befb60cb79_2 x :=
  supported_iff check_82befb60cb79_2 x
example : tests check_82befb60cb79_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第七十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_2365ca7868c5_79 : Rule := ⟨"2365ca7868c5_79", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_2365ca7868c5_79 (x : Evidence) :
    review check_2365ca7868c5_79 x = .follow ↔ supported check_2365ca7868c5_79 x :=
  supported_iff check_2365ca7868c5_79 x
example : tests check_2365ca7868c5_79 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1f6be3fb7d81_69 : Rule := ⟨"1f6be3fb7d81_69", .criminal, "构成犯罪的"⟩
theorem rule_1f6be3fb7d81_69 (x : Evidence) :
    review check_1f6be3fb7d81_69 x = .criminal ↔ supported check_1f6be3fb7d81_69 x :=
  supported_iff check_1f6be3fb7d81_69 x
example : tests check_1f6be3fb7d81_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_1f6be3fb7d81_70 : Rule := ⟨"1f6be3fb7d81_70", .criminal, "构成犯罪的"⟩
theorem rule_1f6be3fb7d81_70 (x : Evidence) :
    review check_1f6be3fb7d81_70 x = .criminal ↔ supported check_1f6be3fb7d81_70 x :=
  supported_iff check_1f6be3fb7d81_70 x
example : tests check_1f6be3fb7d81_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172082b32017217885fdd0a5a
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_1f6be3fb7d81_71 : Rule := ⟨"1f6be3fb7d81_71", .criminal, "构成犯罪的"⟩
theorem rule_1f6be3fb7d81_71 (x : Evidence) :
    review check_1f6be3fb7d81_71 x = .criminal ↔ supported check_1f6be3fb7d81_71 x :=
  supported_iff check_1f6be3fb7d81_71 x
example : tests check_1f6be3fb7d81_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_030df7071791_47 : Rule := ⟨"030df7071791_47", .criminal, "构成犯罪的"⟩
theorem rule_030df7071791_47 (x : Evidence) :
    review check_030df7071791_47 x = .criminal ↔ supported check_030df7071791_47 x :=
  supported_iff check_030df7071791_47 x
example : tests check_030df7071791_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_030df7071791_48 : Rule := ⟨"030df7071791_48", .criminal, "构成犯罪的"⟩
theorem rule_030df7071791_48 (x : Evidence) :
    review check_030df7071791_48 x = .criminal ↔ supported check_030df7071791_48 x :=
  supported_iff check_030df7071791_48 x
example : tests check_030df7071791_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_030df7071791_49 : Rule := ⟨"030df7071791_49", .criminal, "构成犯罪的"⟩
theorem rule_030df7071791_49 (x : Evidence) :
    review check_030df7071791_49 x = .criminal ↔ supported check_030df7071791_49 x :=
  supported_iff check_030df7071791_49 x
example : tests check_030df7071791_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64a6d65d61f0_45 : Rule := ⟨"64a6d65d61f0_45", .criminal, "构成犯罪的"⟩
theorem rule_64a6d65d61f0_45 (x : Evidence) :
    review check_64a6d65d61f0_45 x = .criminal ↔ supported check_64a6d65d61f0_45 x :=
  supported_iff check_64a6d65d61f0_45 x
example : tests check_64a6d65d61f0_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_310e80837642_22 : Rule := ⟨"310e80837642_22", .criminal, "构成犯罪的"⟩
theorem rule_310e80837642_22 (x : Evidence) :
    review check_310e80837642_22 x = .criminal ↔ supported check_310e80837642_22 x :=
  supported_iff check_310e80837642_22 x
example : tests check_310e80837642_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128421f4a01a1
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_310e80837642_23 : Rule := ⟨"310e80837642_23", .criminal, "构成犯罪的"⟩
theorem rule_310e80837642_23 (x : Evidence) :
    review check_310e80837642_23 x = .criminal ↔ supported check_310e80837642_23 x :=
  supported_iff check_310e80837642_23 x
example : tests check_310e80837642_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_1cd413525f61_15 : Rule := ⟨"1cd413525f61_15", .regulations, "法律、法规另有规定的"⟩
theorem rule_1cd413525f61_15 (x : Evidence) :
    review check_1cd413525f61_15 x = .follow ↔ supported check_1cd413525f61_15 x :=
  supported_iff check_1cd413525f61_15 x
example : tests check_1cd413525f61_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cd413525f61_28 : Rule := ⟨"1cd413525f61_28", .criminal, "构成犯罪的"⟩
theorem rule_1cd413525f61_28 (x : Evidence) :
    review check_1cd413525f61_28 x = .criminal ↔ supported check_1cd413525f61_28 x :=
  supported_iff check_1cd413525f61_28 x
example : tests check_1cd413525f61_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1cd413525f61_29 : Rule := ⟨"1cd413525f61_29", .criminal, "构成犯罪的"⟩
theorem rule_1cd413525f61_29 (x : Evidence) :
    review check_1cd413525f61_29 x = .criminal ↔ supported check_1cd413525f61_29 x :=
  supported_iff check_1cd413525f61_29 x
example : tests check_1cd413525f61_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba712d508c39_46 : Rule := ⟨"ba712d508c39_46", .criminal, "构成犯罪的"⟩
theorem rule_ba712d508c39_46 (x : Evidence) :
    review check_ba712d508c39_46 x = .criminal ↔ supported check_ba712d508c39_46 x :=
  supported_iff check_ba712d508c39_46 x
example : tests check_ba712d508c39_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba712d508c39_48 : Rule := ⟨"ba712d508c39_48", .criminal, "构成犯罪的"⟩
theorem rule_ba712d508c39_48 (x : Evidence) :
    review check_ba712d508c39_48 x = .criminal ↔ supported check_ba712d508c39_48 x :=
  supported_iff check_ba712d508c39_48 x
example : tests check_ba712d508c39_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba712d508c39_49 : Rule := ⟨"ba712d508c39_49", .criminal, "构成犯罪的"⟩
theorem rule_ba712d508c39_49 (x : Evidence) :
    review check_ba712d508c39_49 x = .criminal ↔ supported check_ba712d508c39_49 x :=
  supported_iff check_ba712d508c39_49 x
example : tests check_ba712d508c39_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_96c1fcec6903_26 : Rule := ⟨"96c1fcec6903_26", .judicial, "构成犯罪的"⟩
theorem rule_96c1fcec6903_26 (x : Evidence) :
    review check_96c1fcec6903_26 x = .judicial ↔ supported check_96c1fcec6903_26 x :=
  supported_iff check_96c1fcec6903_26 x
example : tests check_96c1fcec6903_26 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e47fe1722c
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_085a7ebd5578_58 : Rule := ⟨"085a7ebd5578_58", .criminal, "构成犯罪的"⟩
theorem rule_085a7ebd5578_58 (x : Evidence) :
    review check_085a7ebd5578_58 x = .criminal ↔ supported check_085a7ebd5578_58 x :=
  supported_iff check_085a7ebd5578_58 x
example : tests check_085a7ebd5578_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af53c6979373_20 : Rule := ⟨"af53c6979373_20", .criminal, "构成犯罪的"⟩
theorem rule_af53c6979373_20 (x : Evidence) :
    review check_af53c6979373_20 x = .criminal ↔ supported check_af53c6979373_20 x :=
  supported_iff check_af53c6979373_20 x
example : tests check_af53c6979373_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af53c6979373_21 : Rule := ⟨"af53c6979373_21", .criminal, "构成犯罪的"⟩
theorem rule_af53c6979373_21 (x : Evidence) :
    review check_af53c6979373_21 x = .criminal ↔ supported check_af53c6979373_21 x :=
  supported_iff check_af53c6979373_21 x
example : tests check_af53c6979373_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_af53c6979373_22 : Rule := ⟨"af53c6979373_22", .criminal, "构成犯罪的"⟩
theorem rule_af53c6979373_22 (x : Evidence) :
    review check_af53c6979373_22 x = .criminal ↔ supported check_af53c6979373_22 x :=
  supported_iff check_af53c6979373_22 x
example : tests check_af53c6979373_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_796684305ebc_37 : Rule := ⟨"796684305ebc_37", .criminal, "构成犯罪的"⟩
theorem rule_796684305ebc_37 (x : Evidence) :
    review check_796684305ebc_37 x = .criminal ↔ supported check_796684305ebc_37 x :=
  supported_iff check_796684305ebc_37 x
example : tests check_796684305ebc_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_796684305ebc_39 : Rule := ⟨"796684305ebc_39", .criminal, "构成犯罪的"⟩
theorem rule_796684305ebc_39 (x : Evidence) :
    review check_796684305ebc_39 x = .criminal ↔ supported check_796684305ebc_39 x :=
  supported_iff check_796684305ebc_39 x
example : tests check_796684305ebc_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_effc2d126e0f_75 : Rule := ⟨"effc2d126e0f_75", .criminal, "构成犯罪的"⟩
theorem rule_effc2d126e0f_75 (x : Evidence) :
    review check_effc2d126e0f_75 x = .criminal ↔ supported check_effc2d126e0f_75 x :=
  supported_iff check_effc2d126e0f_75 x
example : tests check_effc2d126e0f_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_effc2d126e0f_79 : Rule := ⟨"effc2d126e0f_79", .criminal, "构成犯罪的"⟩
theorem rule_effc2d126e0f_79 (x : Evidence) :
    review check_effc2d126e0f_79 x = .criminal ↔ supported check_effc2d126e0f_79 x :=
  supported_iff check_effc2d126e0f_79 x
example : tests check_effc2d126e0f_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_effc2d126e0f_80 : Rule := ⟨"effc2d126e0f_80", .criminal, "构成犯罪的"⟩
theorem rule_effc2d126e0f_80 (x : Evidence) :
    review check_effc2d126e0f_80 x = .criminal ↔ supported check_effc2d126e0f_80 x :=
  supported_iff check_effc2d126e0f_80 x
example : tests check_effc2d126e0f_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a527fc6e3f4_62 : Rule := ⟨"9a527fc6e3f4_62", .criminal, "构成犯罪的"⟩
theorem rule_9a527fc6e3f4_62 (x : Evidence) :
    review check_9a527fc6e3f4_62 x = .criminal ↔ supported check_9a527fc6e3f4_62 x :=
  supported_iff check_9a527fc6e3f4_62 x
example : tests check_9a527fc6e3f4_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a527fc6e3f4_64 : Rule := ⟨"9a527fc6e3f4_64", .criminal, "构成犯罪的"⟩
theorem rule_9a527fc6e3f4_64 (x : Evidence) :
    review check_9a527fc6e3f4_64 x = .criminal ↔ supported check_9a527fc6e3f4_64 x :=
  supported_iff check_9a527fc6e3f4_64 x
example : tests check_9a527fc6e3f4_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2616f76cfd7_41 : Rule := ⟨"b2616f76cfd7_41", .criminal, "构成犯罪的"⟩
theorem rule_b2616f76cfd7_41 (x : Evidence) :
    review check_b2616f76cfd7_41 x = .criminal ↔ supported check_b2616f76cfd7_41 x :=
  supported_iff check_b2616f76cfd7_41 x
example : tests check_b2616f76cfd7_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十四条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f9550d03b971_24 : Rule := ⟨"f9550d03b971_24", .regulations, "法律、法规另有规定的"⟩
theorem rule_f9550d03b971_24 (x : Evidence) :
    review check_f9550d03b971_24 x = .follow ↔ supported check_f9550d03b971_24 x :=
  supported_iff check_f9550d03b971_24 x
example : tests check_f9550d03b971_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_4dc9ee201108_9 : Rule := ⟨"4dc9ee201108_9", .regulations, "法律、法规另有规定的"⟩
theorem rule_4dc9ee201108_9 (x : Evidence) :
    review check_4dc9ee201108_9 x = .follow ↔ supported check_4dc9ee201108_9 x :=
  supported_iff check_4dc9ee201108_9 x
example : tests check_4dc9ee201108_9 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cddbaa8c4725_49 : Rule := ⟨"cddbaa8c4725_49", .criminal, "构成犯罪的"⟩
theorem rule_cddbaa8c4725_49 (x : Evidence) :
    review check_cddbaa8c4725_49 x = .criminal ↔ supported check_cddbaa8c4725_49 x :=
  supported_iff check_cddbaa8c4725_49 x
example : tests check_cddbaa8c4725_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省成品油流通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299cc0c8f507f
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c1cb9277218b_27 : Rule := ⟨"c1cb9277218b_27", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_c1cb9277218b_27 (x : Evidence) :
    review check_c1cb9277218b_27 x = .follow ↔ supported check_c1cb9277218b_27 x :=
  supported_iff check_c1cb9277218b_27 x
example : tests check_c1cb9277218b_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省房地产开发经营条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017660b8c6b97752
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b412aa7e86aa_29 : Rule := ⟨"b412aa7e86aa_29", .criminal, "构成犯罪的"⟩
theorem rule_b412aa7e86aa_29 (x : Evidence) :
    review check_b412aa7e86aa_29 x = .criminal ↔ supported check_b412aa7e86aa_29 x :=
  supported_iff check_b412aa7e86aa_29 x
example : tests check_b412aa7e86aa_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省技能人才发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a34839f4454
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eeaad685b987_36 : Rule := ⟨"eeaad685b987_36", .criminal, "构成犯罪的"⟩
theorem rule_eeaad685b987_36 (x : Evidence) :
    review check_eeaad685b987_36 x = .criminal ↔ supported check_eeaad685b987_36 x :=
  supported_iff check_eeaad685b987_36 x
example : tests check_eeaad685b987_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省政务服务数字化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d27703b1b96
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dfc53b17879f_32 : Rule := ⟨"dfc53b17879f_32", .criminal, "构成犯罪的"⟩
theorem rule_dfc53b17879f_32 (x : Evidence) :
    review check_dfc53b17879f_32 x = .criminal ↔ supported check_dfc53b17879f_32 x :=
  supported_iff check_dfc53b17879f_32 x
example : tests check_dfc53b17879f_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_296539ecca20_29 : Rule := ⟨"296539ecca20_29", .criminal, "构成犯罪的"⟩
theorem rule_296539ecca20_29 (x : Evidence) :
    review check_296539ecca20_29 x = .criminal ↔ supported check_296539ecca20_29 x :=
  supported_iff check_296539ecca20_29 x
example : tests check_296539ecca20_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_296539ecca20_32 : Rule := ⟨"296539ecca20_32", .criminal, "构成犯罪的"⟩
theorem rule_296539ecca20_32 (x : Evidence) :
    review check_296539ecca20_32 x = .criminal ↔ supported check_296539ecca20_32 x :=
  supported_iff check_296539ecca20_32 x
example : tests check_296539ecca20_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_296539ecca20_33 : Rule := ⟨"296539ecca20_33", .criminal, "构成犯罪的"⟩
theorem rule_296539ecca20_33 (x : Evidence) :
    review check_296539ecca20_33 x = .criminal ↔ supported check_296539ecca20_33 x :=
  supported_iff check_296539ecca20_33 x
example : tests check_296539ecca20_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74e9b18dd9da_45 : Rule := ⟨"74e9b18dd9da_45", .criminal, "构成犯罪的"⟩
theorem rule_74e9b18dd9da_45 (x : Evidence) :
    review check_74e9b18dd9da_45 x = .criminal ↔ supported check_74e9b18dd9da_45 x :=
  supported_iff check_74e9b18dd9da_45 x
example : tests check_74e9b18dd9da_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42272f657f0e_63 : Rule := ⟨"42272f657f0e_63", .criminal, "构成犯罪的"⟩
theorem rule_42272f657f0e_63 (x : Evidence) :
    review check_42272f657f0e_63 x = .criminal ↔ supported check_42272f657f0e_63 x :=
  supported_iff check_42272f657f0e_63 x
example : tests check_42272f657f0e_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7af62f10d57_47 : Rule := ⟨"d7af62f10d57_47", .criminal, "构成犯罪的"⟩
theorem rule_d7af62f10d57_47 (x : Evidence) :
    review check_d7af62f10d57_47 x = .criminal ↔ supported check_d7af62f10d57_47 x :=
  supported_iff check_d7af62f10d57_47 x
example : tests check_d7af62f10d57_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d7af62f10d57_48 : Rule := ⟨"d7af62f10d57_48", .criminal, "构成犯罪的"⟩
theorem rule_d7af62f10d57_48 (x : Evidence) :
    review check_d7af62f10d57_48 x = .criminal ↔ supported check_d7af62f10d57_48 x :=
  supported_iff check_d7af62f10d57_48 x
example : tests check_d7af62f10d57_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49b213a3db02_52 : Rule := ⟨"49b213a3db02_52", .criminal, "构成犯罪的"⟩
theorem rule_49b213a3db02_52 (x : Evidence) :
    review check_49b213a3db02_52 x = .criminal ↔ supported check_49b213a3db02_52 x :=
  supported_iff check_49b213a3db02_52 x
example : tests check_49b213a3db02_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_cc1bc7fc310f_57 : Rule := ⟨"cc1bc7fc310f_57", .regulations, "法律、法规另有规定的"⟩
theorem rule_cc1bc7fc310f_57 (x : Evidence) :
    review check_cc1bc7fc310f_57 x = .follow ↔ supported check_cc1bc7fc310f_57 x :=
  supported_iff check_cc1bc7fc310f_57 x
example : tests check_cc1bc7fc310f_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_cc1bc7fc310f_59 : Rule := ⟨"cc1bc7fc310f_59", .regulations, "法律、法规另有规定的"⟩
theorem rule_cc1bc7fc310f_59 (x : Evidence) :
    review check_cc1bc7fc310f_59 x = .follow ↔ supported check_cc1bc7fc310f_59 x :=
  supported_iff check_cc1bc7fc310f_59 x
example : tests check_cc1bc7fc310f_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_847b7b9ab5dc_47 : Rule := ⟨"847b7b9ab5dc_47", .criminal, "构成犯罪的"⟩
theorem rule_847b7b9ab5dc_47 (x : Evidence) :
    review check_847b7b9ab5dc_47 x = .criminal ↔ supported check_847b7b9ab5dc_47 x :=
  supported_iff check_847b7b9ab5dc_47 x
example : tests check_847b7b9ab5dc_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_847b7b9ab5dc_48 : Rule := ⟨"847b7b9ab5dc_48", .criminal, "构成犯罪的"⟩
theorem rule_847b7b9ab5dc_48 (x : Evidence) :
    review check_847b7b9ab5dc_48 x = .criminal ↔ supported check_847b7b9ab5dc_48 x :=
  supported_iff check_847b7b9ab5dc_48 x
example : tests check_847b7b9ab5dc_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3dc273cf44ae_59 : Rule := ⟨"3dc273cf44ae_59", .criminal, "构成犯罪的"⟩
theorem rule_3dc273cf44ae_59 (x : Evidence) :
    review check_3dc273cf44ae_59 x = .criminal ↔ supported check_3dc273cf44ae_59 x :=
  supported_iff check_3dc273cf44ae_59 x
example : tests check_3dc273cf44ae_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省母婴保健管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f6b701878cdec8e971bd
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fadcd7aa31ed_24 : Rule := ⟨"fadcd7aa31ed_24", .criminal, "构成犯罪的"⟩
theorem rule_fadcd7aa31ed_24 (x : Evidence) :
    review check_fadcd7aa31ed_24 x = .criminal ↔ supported check_fadcd7aa31ed_24 x :=
  supported_iff check_fadcd7aa31ed_24 x
example : tests check_fadcd7aa31ed_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省民用核设施核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191550f4b5a0a92
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7da45bb7b2d_23 : Rule := ⟨"c7da45bb7b2d_23", .criminal, "构成犯罪的"⟩
theorem rule_c7da45bb7b2d_23 (x : Evidence) :
    review check_c7da45bb7b2d_23 x = .criminal ↔ supported check_c7da45bb7b2d_23 x :=
  supported_iff check_c7da45bb7b2d_23 x
example : tests check_c7da45bb7b2d_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_0a929c6257c0_16 : Rule := ⟨"0a929c6257c0_16", .judicial, "构成犯罪的"⟩
theorem rule_0a929c6257c0_16 (x : Evidence) :
    review check_0a929c6257c0_16 x = .judicial ↔ supported check_0a929c6257c0_16 x :=
  supported_iff check_0a929c6257c0_16 x
example : tests check_0a929c6257c0_16 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_986893156eb5_34 : Rule := ⟨"986893156eb5_34", .criminal, "构成犯罪的"⟩
theorem rule_986893156eb5_34 (x : Evidence) :
    review check_986893156eb5_34 x = .criminal ↔ supported check_986893156eb5_34 x :=
  supported_iff check_986893156eb5_34 x
example : tests check_986893156eb5_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_986893156eb5_35 : Rule := ⟨"986893156eb5_35", .criminal, "构成犯罪的"⟩
theorem rule_986893156eb5_35 (x : Evidence) :
    review check_986893156eb5_35 x = .criminal ↔ supported check_986893156eb5_35 x :=
  supported_iff check_986893156eb5_35 x
example : tests check_986893156eb5_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851baff1175
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a1b48d54ba55_34 : Rule := ⟨"a1b48d54ba55_34", .criminal, "构成犯罪的"⟩
theorem rule_a1b48d54ba55_34 (x : Evidence) :
    review check_a1b48d54ba55_34 x = .criminal ↔ supported check_a1b48d54ba55_34 x :=
  supported_iff check_a1b48d54ba55_34 x
example : tests check_a1b48d54ba55_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第六十条（节选）　违反本条例规定，法律、行政法规已有行政处罚规定的，从其规定；
法律行政法规转致
-/
def check_fa0ffd2b5a0f_60 : Rule := ⟨"fa0ffd2b5a0f_60", .administrative, "违反本条例规定，法律、行政法规已有行政处罚规定的"⟩
theorem rule_fa0ffd2b5a0f_60 (x : Evidence) :
    review check_fa0ffd2b5a0f_60 x = .follow ↔ supported check_fa0ffd2b5a0f_60 x :=
  supported_iff check_fa0ffd2b5a0f_60 x
example : tests check_fa0ffd2b5a0f_60 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1097b28602ee_30 : Rule := ⟨"1097b28602ee_30", .criminal, "构成犯罪的"⟩
theorem rule_1097b28602ee_30 (x : Evidence) :
    review check_1097b28602ee_30 x = .criminal ↔ supported check_1097b28602ee_30 x :=
  supported_iff check_1097b28602ee_30 x
example : tests check_1097b28602ee_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1097b28602ee_31 : Rule := ⟨"1097b28602ee_31", .criminal, "构成犯罪的"⟩
theorem rule_1097b28602ee_31 (x : Evidence) :
    review check_1097b28602ee_31 x = .criminal ↔ supported check_1097b28602ee_31 x :=
  supported_iff check_1097b28602ee_31 x
example : tests check_1097b28602ee_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_acca8ae37184_28 : Rule := ⟨"acca8ae37184_28", .criminal, "构成犯罪的"⟩
theorem rule_acca8ae37184_28 (x : Evidence) :
    review check_acca8ae37184_28 x = .criminal ↔ supported check_acca8ae37184_28 x :=
  supported_iff check_acca8ae37184_28 x
example : tests check_acca8ae37184_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a4d2fb00dff_42 : Rule := ⟨"0a4d2fb00dff_42", .criminal, "构成犯罪的"⟩
theorem rule_0a4d2fb00dff_42 (x : Evidence) :
    review check_0a4d2fb00dff_42 x = .criminal ↔ supported check_0a4d2fb00dff_42 x :=
  supported_iff check_0a4d2fb00dff_42 x
example : tests check_0a4d2fb00dff_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第四十七条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_ba3a17fc959b_47 : Rule := ⟨"ba3a17fc959b_47", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_ba3a17fc959b_47 (x : Evidence) :
    review check_ba3a17fc959b_47 x = .follow ↔ supported check_ba3a17fc959b_47 x :=
  supported_iff check_ba3a17fc959b_47 x
example : tests check_ba3a17fc959b_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5cb5fa1f73a2_43 : Rule := ⟨"5cb5fa1f73a2_43", .criminal, "构成犯罪的"⟩
theorem rule_5cb5fa1f73a2_43 (x : Evidence) :
    review check_5cb5fa1f73a2_43 x = .criminal ↔ supported check_5cb5fa1f73a2_43 x :=
  supported_iff check_5cb5fa1f73a2_43 x
example : tests check_5cb5fa1f73a2_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_282842e0aa2d_39 : Rule := ⟨"282842e0aa2d_39", .criminal, "构成犯罪的"⟩
theorem rule_282842e0aa2d_39 (x : Evidence) :
    review check_282842e0aa2d_39 x = .criminal ↔ supported check_282842e0aa2d_39 x :=
  supported_iff check_282842e0aa2d_39 x
example : tests check_282842e0aa2d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_282842e0aa2d_41 : Rule := ⟨"282842e0aa2d_41", .criminal, "构成犯罪的"⟩
theorem rule_282842e0aa2d_41 (x : Evidence) :
    review check_282842e0aa2d_41 x = .criminal ↔ supported check_282842e0aa2d_41 x :=
  supported_iff check_282842e0aa2d_41 x
example : tests check_282842e0aa2d_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_73217265eb57_35 : Rule := ⟨"73217265eb57_35", .criminal, "构成犯罪的"⟩
theorem rule_73217265eb57_35 (x : Evidence) :
    review check_73217265eb57_35 x = .criminal ↔ supported check_73217265eb57_35 x :=
  supported_iff check_73217265eb57_35 x
example : tests check_73217265eb57_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_73217265eb57_41 : Rule := ⟨"73217265eb57_41", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_73217265eb57_41 (x : Evidence) :
    review check_73217265eb57_41 x = .follow ↔ supported check_73217265eb57_41 x :=
  supported_iff check_73217265eb57_41 x
example : tests check_73217265eb57_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed8512bba398_64 : Rule := ⟨"ed8512bba398_64", .criminal, "构成犯罪的"⟩
theorem rule_ed8512bba398_64 (x : Evidence) :
    review check_ed8512bba398_64 x = .criminal ↔ supported check_ed8512bba398_64 x :=
  supported_iff check_ed8512bba398_64 x
example : tests check_ed8512bba398_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed8512bba398_66 : Rule := ⟨"ed8512bba398_66", .criminal, "构成犯罪的"⟩
theorem rule_ed8512bba398_66 (x : Evidence) :
    review check_ed8512bba398_66 x = .criminal ↔ supported check_ed8512bba398_66 x :=
  supported_iff check_ed8512bba398_66 x
example : tests check_ed8512bba398_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed8512bba398_69 : Rule := ⟨"ed8512bba398_69", .criminal, "构成犯罪的"⟩
theorem rule_ed8512bba398_69 (x : Evidence) :
    review check_ed8512bba398_69 x = .criminal ↔ supported check_ed8512bba398_69 x :=
  supported_iff check_ed8512bba398_69 x
example : tests check_ed8512bba398_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf7d1ab4f64
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8e1f04055e97_47 : Rule := ⟨"8e1f04055e97_47", .criminal, "构成犯罪的"⟩
theorem rule_8e1f04055e97_47 (x : Evidence) :
    review check_8e1f04055e97_47 x = .criminal ↔ supported check_8e1f04055e97_47 x :=
  supported_iff check_8e1f04055e97_47 x
example : tests check_8e1f04055e97_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第九条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_c0f52610da60_9 : Rule := ⟨"c0f52610da60_9", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_c0f52610da60_9 (x : Evidence) :
    review check_c0f52610da60_9 x = .follow ↔ supported check_c0f52610da60_9 x :=
  supported_iff check_c0f52610da60_9 x
example : tests check_c0f52610da60_9 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第十条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_c0f52610da60_10 : Rule := ⟨"c0f52610da60_10", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_c0f52610da60_10 (x : Evidence) :
    review check_c0f52610da60_10 x = .follow ↔ supported check_c0f52610da60_10 x :=
  supported_iff check_c0f52610da60_10 x
example : tests check_c0f52610da60_10 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c0f52610da60_18 : Rule := ⟨"c0f52610da60_18", .regulations, "法律、法规另有规定的"⟩
theorem rule_c0f52610da60_18 (x : Evidence) :
    review check_c0f52610da60_18 x = .follow ↔ supported check_c0f52610da60_18 x :=
  supported_iff check_c0f52610da60_18 x
example : tests check_c0f52610da60_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0f52610da60_21 : Rule := ⟨"c0f52610da60_21", .criminal, "构成犯罪的"⟩
theorem rule_c0f52610da60_21 (x : Evidence) :
    review check_c0f52610da60_21 x = .criminal ↔ supported check_c0f52610da60_21 x :=
  supported_iff check_c0f52610da60_21 x
example : tests check_c0f52610da60_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f33edbcd2fa9_57 : Rule := ⟨"f33edbcd2fa9_57", .criminal, "构成犯罪的"⟩
theorem rule_f33edbcd2fa9_57 (x : Evidence) :
    review check_f33edbcd2fa9_57 x = .criminal ↔ supported check_f33edbcd2fa9_57 x :=
  supported_iff check_f33edbcd2fa9_57 x
example : tests check_f33edbcd2fa9_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_dbc68c29efae_32 : Rule := ⟨"dbc68c29efae_32", .judicial, "构成犯罪的"⟩
theorem rule_dbc68c29efae_32 (x : Evidence) :
    review check_dbc68c29efae_32 x = .judicial ↔ supported check_dbc68c29efae_32 x :=
  supported_iff check_dbc68c29efae_32 x
example : tests check_dbc68c29efae_32 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_dbc68c29efae_34 : Rule := ⟨"dbc68c29efae_34", .judicial, "构成犯罪的"⟩
theorem rule_dbc68c29efae_34 (x : Evidence) :
    review check_dbc68c29efae_34 x = .judicial ↔ supported check_dbc68c29efae_34 x :=
  supported_iff check_dbc68c29efae_34 x
example : tests check_dbc68c29efae_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2e25f8bfe74_41 : Rule := ⟨"c2e25f8bfe74_41", .criminal, "构成犯罪的"⟩
theorem rule_c2e25f8bfe74_41 (x : Evidence) :
    review check_c2e25f8bfe74_41 x = .criminal ↔ supported check_c2e25f8bfe74_41 x :=
  supported_iff check_c2e25f8bfe74_41 x
example : tests check_c2e25f8bfe74_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2e25f8bfe74_42 : Rule := ⟨"c2e25f8bfe74_42", .criminal, "构成犯罪的"⟩
theorem rule_c2e25f8bfe74_42 (x : Evidence) :
    review check_c2e25f8bfe74_42 x = .criminal ↔ supported check_c2e25f8bfe74_42 x :=
  supported_iff check_c2e25f8bfe74_42 x
example : tests check_c2e25f8bfe74_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2e25f8bfe74_43 : Rule := ⟨"c2e25f8bfe74_43", .criminal, "构成犯罪的"⟩
theorem rule_c2e25f8bfe74_43 (x : Evidence) :
    review check_c2e25f8bfe74_43 x = .criminal ↔ supported check_c2e25f8bfe74_43 x :=
  supported_iff check_c2e25f8bfe74_43 x
example : tests check_c2e25f8bfe74_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3a67e12db
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2e25f8bfe74_44 : Rule := ⟨"c2e25f8bfe74_44", .criminal, "构成犯罪的"⟩
theorem rule_c2e25f8bfe74_44 (x : Evidence) :
    review check_c2e25f8bfe74_44 x = .criminal ↔ supported check_c2e25f8bfe74_44 x :=
  supported_iff check_c2e25f8bfe74_44 x
example : tests check_c2e25f8bfe74_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0bfc5e30677_56 : Rule := ⟨"f0bfc5e30677_56", .criminal, "构成犯罪的"⟩
theorem rule_f0bfc5e30677_56 (x : Evidence) :
    review check_f0bfc5e30677_56 x = .criminal ↔ supported check_f0bfc5e30677_56 x :=
  supported_iff check_f0bfc5e30677_56 x
example : tests check_f0bfc5e30677_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0bfc5e30677_59 : Rule := ⟨"f0bfc5e30677_59", .criminal, "构成犯罪的"⟩
theorem rule_f0bfc5e30677_59 (x : Evidence) :
    review check_f0bfc5e30677_59 x = .criminal ↔ supported check_f0bfc5e30677_59 x :=
  supported_iff check_f0bfc5e30677_59 x
example : tests check_f0bfc5e30677_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第九十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_85cd4dd0c58e_90 : Rule := ⟨"85cd4dd0c58e_90", .criminal, "构成犯罪的"⟩
theorem rule_85cd4dd0c58e_90 (x : Evidence) :
    review check_85cd4dd0c58e_90 x = .criminal ↔ supported check_85cd4dd0c58e_90 x :=
  supported_iff check_85cd4dd0c58e_90 x
example : tests check_85cd4dd0c58e_90 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550c2c2207ff
原文节选
第九十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_85cd4dd0c58e_92 : Rule := ⟨"85cd4dd0c58e_92", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_85cd4dd0c58e_92 (x : Evidence) :
    review check_85cd4dd0c58e_92 x = .follow ↔ supported check_85cd4dd0c58e_92 x :=
  supported_iff check_85cd4dd0c58e_92 x
example : tests check_85cd4dd0c58e_92 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6857baa7519_25 : Rule := ⟨"d6857baa7519_25", .criminal, "构成犯罪的"⟩
theorem rule_d6857baa7519_25 (x : Evidence) :
    review check_d6857baa7519_25 x = .criminal ↔ supported check_d6857baa7519_25 x :=
  supported_iff check_d6857baa7519_25 x
example : tests check_d6857baa7519_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省粤港澳大湾区内地九市进口港澳药品医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915504f49807ab
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_8311c39bb2bf_29 : Rule := ⟨"8311c39bb2bf_29", .criminal, "构成犯罪的"⟩
theorem rule_8311c39bb2bf_29 (x : Evidence) :
    review check_8311c39bb2bf_29 x = .criminal ↔ supported check_8311c39bb2bf_29 x :=
  supported_iff check_8311c39bb2bf_29 x
example : tests check_8311c39bb2bf_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc2036c8f60a_39 : Rule := ⟨"fc2036c8f60a_39", .criminal, "构成犯罪的"⟩
theorem rule_fc2036c8f60a_39 (x : Evidence) :
    review check_fc2036c8f60a_39 x = .criminal ↔ supported check_fc2036c8f60a_39 x :=
  supported_iff check_fc2036c8f60a_39 x
example : tests check_fc2036c8f60a_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c6650fa83a0d
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61ad0282761c_27 : Rule := ⟨"61ad0282761c_27", .criminal, "构成犯罪的"⟩
theorem rule_61ad0282761c_27 (x : Evidence) :
    review check_61ad0282761c_27 x = .criminal ↔ supported check_61ad0282761c_27 x :=
  supported_iff check_61ad0282761c_27 x
example : tests check_61ad0282761c_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_dcad5e46f835_57 : Rule := ⟨"dcad5e46f835_57", .regulations, "违反本条例规定的其他行为，法律、法规已有规定的"⟩
theorem rule_dcad5e46f835_57 (x : Evidence) :
    review check_dcad5e46f835_57 x = .follow ↔ supported check_dcad5e46f835_57 x :=
  supported_iff check_dcad5e46f835_57 x
example : tests check_dcad5e46f835_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第三十三条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_07285a1726b2_33 : Rule := ⟨"07285a1726b2_33", .judicial, "构成犯罪的"⟩
theorem rule_07285a1726b2_33 (x : Evidence) :
    review check_07285a1726b2_33 x = .judicial ↔ supported check_07285a1726b2_33 x :=
  supported_iff check_07285a1726b2_33 x
example : tests check_07285a1726b2_33 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第三十四条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_07285a1726b2_34 : Rule := ⟨"07285a1726b2_34", .judicial, "构成犯罪的"⟩
theorem rule_07285a1726b2_34 (x : Evidence) :
    review check_07285a1726b2_34 x = .judicial ↔ supported check_07285a1726b2_34 x :=
  supported_iff check_07285a1726b2_34 x
example : tests check_07285a1726b2_34 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第九条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_1ed78d4841c5_9 : Rule := ⟨"1ed78d4841c5_9", .statutes, "法律另有规定的"⟩
theorem rule_1ed78d4841c5_9 (x : Evidence) :
    review check_1ed78d4841c5_9 x = .follow ↔ supported check_1ed78d4841c5_9 x :=
  supported_iff check_1ed78d4841c5_9 x
example : tests check_1ed78d4841c5_9 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ed78d4841c5_37 : Rule := ⟨"1ed78d4841c5_37", .criminal, "构成犯罪的"⟩
theorem rule_1ed78d4841c5_37 (x : Evidence) :
    review check_1ed78d4841c5_37 x = .criminal ↔ supported check_1ed78d4841c5_37 x :=
  supported_iff check_1ed78d4841c5_37 x
example : tests check_1ed78d4841c5_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1ed78d4841c5_39 : Rule := ⟨"1ed78d4841c5_39", .criminal, "构成犯罪的"⟩
theorem rule_1ed78d4841c5_39 (x : Evidence) :
    review check_1ed78d4841c5_39 x = .criminal ↔ supported check_1ed78d4841c5_39 x :=
  supported_iff check_1ed78d4841c5_39 x
example : tests check_1ed78d4841c5_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_42a641fe546f_11 : Rule := ⟨"42a641fe546f_11", .regulations, "法律、法规另有规定的"⟩
theorem rule_42a641fe546f_11 (x : Evidence) :
    review check_42a641fe546f_11 x = .follow ↔ supported check_42a641fe546f_11 x :=
  supported_iff check_42a641fe546f_11 x
example : tests check_42a641fe546f_11 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_42a641fe546f_18 : Rule := ⟨"42a641fe546f_18", .regulations, "法律、法规另有规定的"⟩
theorem rule_42a641fe546f_18 (x : Evidence) :
    review check_42a641fe546f_18 x = .follow ↔ supported check_42a641fe546f_18 x :=
  supported_iff check_42a641fe546f_18 x
example : tests check_42a641fe546f_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_42a641fe546f_43 : Rule := ⟨"42a641fe546f_43", .criminal, "构成犯罪的"⟩
theorem rule_42a641fe546f_43 (x : Evidence) :
    review check_42a641fe546f_43 x = .criminal ↔ supported check_42a641fe546f_43 x :=
  supported_iff check_42a641fe546f_43 x
example : tests check_42a641fe546f_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
