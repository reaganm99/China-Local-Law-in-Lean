import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《池州市九华黄精产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_0d26eba84595_22 : Rule := ⟨"0d26eba84595_22", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_0d26eba84595_22 (x : Evidence) :
    review check_0d26eba84595_22 x = .follow ↔ supported check_0d26eba84595_22 x :=
  supported_iff check_0d26eba84595_22 x
example : tests check_0d26eba84595_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_d5f2004d02a6_56 : Rule := ⟨"d5f2004d02a6_56", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d5f2004d02a6_56 (x : Evidence) :
    review check_d5f2004d02a6_56 x = .follow ↔ supported check_d5f2004d02a6_56 x :=
  supported_iff check_d5f2004d02a6_56 x
example : tests check_d5f2004d02a6_56 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_2f5904455293_26 : Rule := ⟨"2f5904455293_26", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_2f5904455293_26 (x : Evidence) :
    review check_2f5904455293_26 x = .follow ↔ supported check_2f5904455293_26 x :=
  supported_iff check_2f5904455293_26 x
example : tests check_2f5904455293_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_97f30cab418c_43 : Rule := ⟨"97f30cab418c_43", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_97f30cab418c_43 (x : Evidence) :
    review check_97f30cab418c_43 x = .follow ↔ supported check_97f30cab418c_43 x :=
  supported_iff check_97f30cab418c_43 x
example : tests check_97f30cab418c_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_6ff258f3d1be_26 : Rule := ⟨"6ff258f3d1be_26", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_6ff258f3d1be_26 (x : Evidence) :
    review check_6ff258f3d1be_26 x = .follow ↔ supported check_6ff258f3d1be_26 x :=
  supported_iff check_6ff258f3d1be_26 x
example : tests check_6ff258f3d1be_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae117bee136b_39 : Rule := ⟨"ae117bee136b_39", .criminal, "构成犯罪的"⟩
theorem rule_ae117bee136b_39 (x : Evidence) :
    review check_ae117bee136b_39 x = .criminal ↔ supported check_ae117bee136b_39 x :=
  supported_iff check_ae117bee136b_39 x
example : tests check_ae117bee136b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d8df5b731ae0_39 : Rule := ⟨"d8df5b731ae0_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d8df5b731ae0_39 (x : Evidence) :
    review check_d8df5b731ae0_39 x = .follow ↔ supported check_d8df5b731ae0_39 x :=
  supported_iff check_d8df5b731ae0_39 x
example : tests check_d8df5b731ae0_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_9ddf1a8e5ec8_62 : Rule := ⟨"9ddf1a8e5ec8_62", .regulations, "违反本条例规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_9ddf1a8e5ec8_62 (x : Evidence) :
    review check_9ddf1a8e5ec8_62 x = .follow ↔ supported check_9ddf1a8e5ec8_62 x :=
  supported_iff check_9ddf1a8e5ec8_62 x
example : tests check_9ddf1a8e5ec8_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a25ae08e6792_36 : Rule := ⟨"a25ae08e6792_36", .criminal, "构成犯罪的"⟩
theorem rule_a25ae08e6792_36 (x : Evidence) :
    review check_a25ae08e6792_36 x = .criminal ↔ supported check_a25ae08e6792_36 x :=
  supported_iff check_a25ae08e6792_36 x
example : tests check_a25ae08e6792_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第三十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a25ae08e6792_38 : Rule := ⟨"a25ae08e6792_38", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_a25ae08e6792_38 (x : Evidence) :
    review check_a25ae08e6792_38 x = .follow ↔ supported check_a25ae08e6792_38 x :=
  supported_iff check_a25ae08e6792_38 x
example : tests check_a25ae08e6792_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_13d2d2e04aa2_32 : Rule := ⟨"13d2d2e04aa2_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_13d2d2e04aa2_32 (x : Evidence) :
    review check_13d2d2e04aa2_32 x = .follow ↔ supported check_13d2d2e04aa2_32 x :=
  supported_iff check_13d2d2e04aa2_32 x
example : tests check_13d2d2e04aa2_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市旅游垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4
原文节选
第十六条（节选）　违反本办法规定的行为，法律、法规已有行政处罚规定的，从其规定；
法律法规转致
-/
def check_258bd5866c6b_16 : Rule := ⟨"258bd5866c6b_16", .regulations, "违反本办法规定的行为，法律、法规已有行政处罚规定的"⟩
theorem rule_258bd5866c6b_16 (x : Evidence) :
    review check_258bd5866c6b_16 x = .follow ↔ supported check_258bd5866c6b_16 x :=
  supported_iff check_258bd5866c6b_16 x
example : tests check_258bd5866c6b_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_18ad8f5e61a1_22 : Rule := ⟨"18ad8f5e61a1_22", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_18ad8f5e61a1_22 (x : Evidence) :
    review check_18ad8f5e61a1_22 x = .follow ↔ supported check_18ad8f5e61a1_22 x :=
  supported_iff check_18ad8f5e61a1_22 x
example : tests check_18ad8f5e61a1_22 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5d04df693b27_40 : Rule := ⟨"5d04df693b27_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_5d04df693b27_40 (x : Evidence) :
    review check_5d04df693b27_40 x = .follow ↔ supported check_5d04df693b27_40 x :=
  supported_iff check_5d04df693b27_40 x
example : tests check_5d04df693b27_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6f9b970f7a58_33 : Rule := ⟨"6f9b970f7a58_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6f9b970f7a58_33 (x : Evidence) :
    review check_6f9b970f7a58_33 x = .follow ↔ supported check_6f9b970f7a58_33 x :=
  supported_iff check_6f9b970f7a58_33 x
example : tests check_6f9b970f7a58_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_1295ef560f3e_21 : Rule := ⟨"1295ef560f3e_21", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_1295ef560f3e_21 (x : Evidence) :
    review check_1295ef560f3e_21 x = .follow ↔ supported check_1295ef560f3e_21 x :=
  supported_iff check_1295ef560f3e_21 x
example : tests check_1295ef560f3e_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1d40e6196a55_22 : Rule := ⟨"1d40e6196a55_22", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1d40e6196a55_22 (x : Evidence) :
    review check_1d40e6196a55_22 x = .follow ↔ supported check_1d40e6196a55_22 x :=
  supported_iff check_1d40e6196a55_22 x
example : tests check_1d40e6196a55_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
