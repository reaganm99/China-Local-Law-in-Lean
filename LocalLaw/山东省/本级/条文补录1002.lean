import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_eee2441a15a0_43 : Rule := ⟨"eee2441a15a0_43", .criminal, "构成犯罪的"⟩
theorem rule_eee2441a15a0_43 (x : Evidence) :
    review check_eee2441a15a0_43 x = .criminal ↔ supported check_eee2441a15a0_43 x :=
  supported_iff check_eee2441a15a0_43 x
example : tests check_eee2441a15a0_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e10d17b81038_57 : Rule := ⟨"e10d17b81038_57", .criminal, "构成犯罪的"⟩
theorem rule_e10d17b81038_57 (x : Evidence) :
    review check_e10d17b81038_57 x = .criminal ↔ supported check_e10d17b81038_57 x :=
  supported_iff check_e10d17b81038_57 x
example : tests check_e10d17b81038_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35c975c35eb8_43 : Rule := ⟨"35c975c35eb8_43", .criminal, "构成犯罪的"⟩
theorem rule_35c975c35eb8_43 (x : Evidence) :
    review check_35c975c35eb8_43 x = .criminal ↔ supported check_35c975c35eb8_43 x :=
  supported_iff check_35c975c35eb8_43 x
example : tests check_35c975c35eb8_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_9575b7730ced_40 : Rule := ⟨"9575b7730ced_40", .criminal, "构成犯罪的"⟩
theorem rule_9575b7730ced_40 (x : Evidence) :
    review check_9575b7730ced_40 x = .criminal ↔ supported check_9575b7730ced_40 x :=
  supported_iff check_9575b7730ced_40 x
example : tests check_9575b7730ced_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9575b7730ced_41 : Rule := ⟨"9575b7730ced_41", .criminal, "构成犯罪的"⟩
theorem rule_9575b7730ced_41 (x : Evidence) :
    review check_9575b7730ced_41 x = .criminal ↔ supported check_9575b7730ced_41 x :=
  supported_iff check_9575b7730ced_41 x
example : tests check_9575b7730ced_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62624f09fc8b_44 : Rule := ⟨"62624f09fc8b_44", .criminal, "构成犯罪的"⟩
theorem rule_62624f09fc8b_44 (x : Evidence) :
    review check_62624f09fc8b_44 x = .criminal ↔ supported check_62624f09fc8b_44 x :=
  supported_iff check_62624f09fc8b_44 x
example : tests check_62624f09fc8b_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db26ec271489_37 : Rule := ⟨"db26ec271489_37", .criminal, "构成犯罪的"⟩
theorem rule_db26ec271489_37 (x : Evidence) :
    review check_db26ec271489_37 x = .criminal ↔ supported check_db26ec271489_37 x :=
  supported_iff check_db26ec271489_37 x
example : tests check_db26ec271489_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31db93e940da_14 : Rule := ⟨"31db93e940da_14", .criminal, "构成犯罪的"⟩
theorem rule_31db93e940da_14 (x : Evidence) :
    review check_31db93e940da_14 x = .criminal ↔ supported check_31db93e940da_14 x :=
  supported_iff check_31db93e940da_14 x
example : tests check_31db93e940da_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e08a8f891a9_39 : Rule := ⟨"0e08a8f891a9_39", .criminal, "构成犯罪的"⟩
theorem rule_0e08a8f891a9_39 (x : Evidence) :
    review check_0e08a8f891a9_39 x = .criminal ↔ supported check_0e08a8f891a9_39 x :=
  supported_iff check_0e08a8f891a9_39 x
example : tests check_0e08a8f891a9_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e08a8f891a9_43 : Rule := ⟨"0e08a8f891a9_43", .criminal, "构成犯罪的"⟩
theorem rule_0e08a8f891a9_43 (x : Evidence) :
    review check_0e08a8f891a9_43 x = .criminal ↔ supported check_0e08a8f891a9_43 x :=
  supported_iff check_0e08a8f891a9_43 x
example : tests check_0e08a8f891a9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省规划生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ec849cf57d4
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93c4d81f64b3_35 : Rule := ⟨"93c4d81f64b3_35", .criminal, "构成犯罪的"⟩
theorem rule_93c4d81f64b3_35 (x : Evidence) :
    review check_93c4d81f64b3_35 x = .criminal ↔ supported check_93c4d81f64b3_35 x :=
  supported_iff check_93c4d81f64b3_35 x
example : tests check_93c4d81f64b3_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa7b921a7565_40 : Rule := ⟨"aa7b921a7565_40", .criminal, "构成犯罪的"⟩
theorem rule_aa7b921a7565_40 (x : Evidence) :
    review check_aa7b921a7565_40 x = .criminal ↔ supported check_aa7b921a7565_40 x :=
  supported_iff check_aa7b921a7565_40 x
example : tests check_aa7b921a7565_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f95209abc2d_35 : Rule := ⟨"6f95209abc2d_35", .criminal, "构成犯罪的"⟩
theorem rule_6f95209abc2d_35 (x : Evidence) :
    review check_6f95209abc2d_35 x = .criminal ↔ supported check_6f95209abc2d_35 x :=
  supported_iff check_6f95209abc2d_35 x
example : tests check_6f95209abc2d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6f95209abc2d_38 : Rule := ⟨"6f95209abc2d_38", .criminal, "构成犯罪的"⟩
theorem rule_6f95209abc2d_38 (x : Evidence) :
    review check_6f95209abc2d_38 x = .criminal ↔ supported check_6f95209abc2d_38 x :=
  supported_iff check_6f95209abc2d_38 x
example : tests check_6f95209abc2d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_264d51e8f2ad_59 : Rule := ⟨"264d51e8f2ad_59", .criminal, "构成犯罪的"⟩
theorem rule_264d51e8f2ad_59 (x : Evidence) :
    review check_264d51e8f2ad_59 x = .criminal ↔ supported check_264d51e8f2ad_59 x :=
  supported_iff check_264d51e8f2ad_59 x
example : tests check_264d51e8f2ad_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4df7a8190f50_47 : Rule := ⟨"4df7a8190f50_47", .criminal, "构成犯罪的"⟩
theorem rule_4df7a8190f50_47 (x : Evidence) :
    review check_4df7a8190f50_47 x = .criminal ↔ supported check_4df7a8190f50_47 x :=
  supported_iff check_4df7a8190f50_47 x
example : tests check_4df7a8190f50_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4df7a8190f50_48 : Rule := ⟨"4df7a8190f50_48", .criminal, "构成犯罪的"⟩
theorem rule_4df7a8190f50_48 (x : Evidence) :
    review check_4df7a8190f50_48 x = .criminal ↔ supported check_4df7a8190f50_48 x :=
  supported_iff check_4df7a8190f50_48 x
example : tests check_4df7a8190f50_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5adfa62d31a_30 : Rule := ⟨"f5adfa62d31a_30", .criminal, "构成犯罪的"⟩
theorem rule_f5adfa62d31a_30 (x : Evidence) :
    review check_f5adfa62d31a_30 x = .criminal ↔ supported check_f5adfa62d31a_30 x :=
  supported_iff check_f5adfa62d31a_30 x
example : tests check_f5adfa62d31a_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_643007594580_59 : Rule := ⟨"643007594580_59", .criminal, "构成犯罪的"⟩
theorem rule_643007594580_59 (x : Evidence) :
    review check_643007594580_59 x = .criminal ↔ supported check_643007594580_59 x :=
  supported_iff check_643007594580_59 x
example : tests check_643007594580_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_643007594580_63 : Rule := ⟨"643007594580_63", .criminal, "构成犯罪的"⟩
theorem rule_643007594580_63 (x : Evidence) :
    review check_643007594580_63 x = .criminal ↔ supported check_643007594580_63 x :=
  supported_iff check_643007594580_63 x
example : tests check_643007594580_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_643007594580_64 : Rule := ⟨"643007594580_64", .criminal, "构成犯罪的"⟩
theorem rule_643007594580_64 (x : Evidence) :
    review check_643007594580_64 x = .criminal ↔ supported check_643007594580_64 x :=
  supported_iff check_643007594580_64 x
example : tests check_643007594580_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e6fad004101_27 : Rule := ⟨"3e6fad004101_27", .criminal, "构成犯罪的"⟩
theorem rule_3e6fad004101_27 (x : Evidence) :
    review check_3e6fad004101_27 x = .criminal ↔ supported check_3e6fad004101_27 x :=
  supported_iff check_3e6fad004101_27 x
example : tests check_3e6fad004101_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_362e5db5185c_46 : Rule := ⟨"362e5db5185c_46", .criminal, "构成犯罪的"⟩
theorem rule_362e5db5185c_46 (x : Evidence) :
    review check_362e5db5185c_46 x = .criminal ↔ supported check_362e5db5185c_46 x :=
  supported_iff check_362e5db5185c_46 x
example : tests check_362e5db5185c_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第六十三条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0384efc776c0_63 : Rule := ⟨"0384efc776c0_63", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_0384efc776c0_63 (x : Evidence) :
    review check_0384efc776c0_63 x = .criminal ↔ supported check_0384efc776c0_63 x :=
  supported_iff check_0384efc776c0_63 x
example : tests check_0384efc776c0_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_715ec9a2c2e1_70 : Rule := ⟨"715ec9a2c2e1_70", .criminal, "构成犯罪的"⟩
theorem rule_715ec9a2c2e1_70 (x : Evidence) :
    review check_715ec9a2c2e1_70 x = .criminal ↔ supported check_715ec9a2c2e1_70 x :=
  supported_iff check_715ec9a2c2e1_70 x
example : tests check_715ec9a2c2e1_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_715ec9a2c2e1_71 : Rule := ⟨"715ec9a2c2e1_71", .criminal, "构成犯罪的"⟩
theorem rule_715ec9a2c2e1_71 (x : Evidence) :
    review check_715ec9a2c2e1_71 x = .criminal ↔ supported check_715ec9a2c2e1_71 x :=
  supported_iff check_715ec9a2c2e1_71 x
example : tests check_715ec9a2c2e1_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ca261700e48_53 : Rule := ⟨"9ca261700e48_53", .criminal, "构成犯罪的"⟩
theorem rule_9ca261700e48_53 (x : Evidence) :
    review check_9ca261700e48_53 x = .criminal ↔ supported check_9ca261700e48_53 x :=
  supported_iff check_9ca261700e48_53 x
example : tests check_9ca261700e48_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_320154dd1bad_49 : Rule := ⟨"320154dd1bad_49", .judicial, "构成犯罪的"⟩
theorem rule_320154dd1bad_49 (x : Evidence) :
    review check_320154dd1bad_49 x = .judicial ↔ supported check_320154dd1bad_49 x :=
  supported_iff check_320154dd1bad_49 x
example : tests check_320154dd1bad_49 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第五十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_320154dd1bad_50 : Rule := ⟨"320154dd1bad_50", .judicial, "构成犯罪的"⟩
theorem rule_320154dd1bad_50 (x : Evidence) :
    review check_320154dd1bad_50 x = .judicial ↔ supported check_320154dd1bad_50 x :=
  supported_iff check_320154dd1bad_50 x
example : tests check_320154dd1bad_50 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f5922f2417db_51 : Rule := ⟨"f5922f2417db_51", .criminal, "构成犯罪的"⟩
theorem rule_f5922f2417db_51 (x : Evidence) :
    review check_f5922f2417db_51 x = .criminal ↔ supported check_f5922f2417db_51 x :=
  supported_iff check_f5922f2417db_51 x
example : tests check_f5922f2417db_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第八十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74cfe4940d55_89 : Rule := ⟨"74cfe4940d55_89", .criminal, "构成犯罪的"⟩
theorem rule_74cfe4940d55_89 (x : Evidence) :
    review check_74cfe4940d55_89 x = .criminal ↔ supported check_74cfe4940d55_89 x :=
  supported_iff check_74cfe4940d55_89 x
example : tests check_74cfe4940d55_89 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_538932b88f87_48 : Rule := ⟨"538932b88f87_48", .criminal, "构成犯罪的"⟩
theorem rule_538932b88f87_48 (x : Evidence) :
    review check_538932b88f87_48 x = .criminal ↔ supported check_538932b88f87_48 x :=
  supported_iff check_538932b88f87_48 x
example : tests check_538932b88f87_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_538932b88f87_49 : Rule := ⟨"538932b88f87_49", .criminal, "构成犯罪的"⟩
theorem rule_538932b88f87_49 (x : Evidence) :
    review check_538932b88f87_49 x = .criminal ↔ supported check_538932b88f87_49 x :=
  supported_iff check_538932b88f87_49 x
example : tests check_538932b88f87_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b110b0239be_45 : Rule := ⟨"9b110b0239be_45", .criminal, "构成犯罪的"⟩
theorem rule_9b110b0239be_45 (x : Evidence) :
    review check_9b110b0239be_45 x = .criminal ↔ supported check_9b110b0239be_45 x :=
  supported_iff check_9b110b0239be_45 x
example : tests check_9b110b0239be_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
