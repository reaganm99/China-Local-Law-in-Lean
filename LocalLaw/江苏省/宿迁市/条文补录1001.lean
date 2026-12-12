import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第八十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9df7081475d8_84 : Rule := ⟨"9df7081475d8_84", .criminal, "构成犯罪的"⟩
theorem rule_9df7081475d8_84 (x : Evidence) :
    review check_9df7081475d8_84 x = .criminal ↔ supported check_9df7081475d8_84 x :=
  supported_iff check_9df7081475d8_84 x
example : tests check_9df7081475d8_84 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c80d78761488_33 : Rule := ⟨"c80d78761488_33", .criminal, "构成犯罪的"⟩
theorem rule_c80d78761488_33 (x : Evidence) :
    review check_c80d78761488_33 x = .criminal ↔ supported check_c80d78761488_33 x :=
  supported_iff check_c80d78761488_33 x
example : tests check_c80d78761488_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第三十四条（节选）　对违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c80d78761488_34 : Rule := ⟨"c80d78761488_34", .regulations, "对违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_c80d78761488_34 (x : Evidence) :
    review check_c80d78761488_34 x = .follow ↔ supported check_c80d78761488_34 x :=
  supported_iff check_c80d78761488_34 x
example : tests check_c80d78761488_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第二十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_29418b13b1a1_24 : Rule := ⟨"29418b13b1a1_24", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_29418b13b1a1_24 (x : Evidence) :
    review check_29418b13b1a1_24 x = .follow ↔ supported check_29418b13b1a1_24 x :=
  supported_iff check_29418b13b1a1_24 x
example : tests check_29418b13b1a1_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_29418b13b1a1_26 : Rule := ⟨"29418b13b1a1_26", .criminal, "构成犯罪的"⟩
theorem rule_29418b13b1a1_26 (x : Evidence) :
    review check_29418b13b1a1_26 x = .criminal ↔ supported check_29418b13b1a1_26 x :=
  supported_iff check_29418b13b1a1_26 x
example : tests check_29418b13b1a1_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_713f456be461_36 : Rule := ⟨"713f456be461_36", .criminal, "构成犯罪的"⟩
theorem rule_713f456be461_36 (x : Evidence) :
    review check_713f456be461_36 x = .criminal ↔ supported check_713f456be461_36 x :=
  supported_iff check_713f456be461_36 x
example : tests check_713f456be461_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第二十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5dc8c9ed18b2_28 : Rule := ⟨"5dc8c9ed18b2_28", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5dc8c9ed18b2_28 (x : Evidence) :
    review check_5dc8c9ed18b2_28 x = .follow ↔ supported check_5dc8c9ed18b2_28 x :=
  supported_iff check_5dc8c9ed18b2_28 x
example : tests check_5dc8c9ed18b2_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5dc8c9ed18b2_32 : Rule := ⟨"5dc8c9ed18b2_32", .criminal, "构成犯罪的"⟩
theorem rule_5dc8c9ed18b2_32 (x : Evidence) :
    review check_5dc8c9ed18b2_32 x = .criminal ↔ supported check_5dc8c9ed18b2_32 x :=
  supported_iff check_5dc8c9ed18b2_32 x
example : tests check_5dc8c9ed18b2_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文节选
第十六条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e901fc46b3d8_16 : Rule := ⟨"e901fc46b3d8_16", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e901fc46b3d8_16 (x : Evidence) :
    review check_e901fc46b3d8_16 x = .follow ↔ supported check_e901fc46b3d8_16 x :=
  supported_iff check_e901fc46b3d8_16 x
example : tests check_e901fc46b3d8_16 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市城市快速路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e901fc46b3d8_20 : Rule := ⟨"e901fc46b3d8_20", .criminal, "构成犯罪的"⟩
theorem rule_e901fc46b3d8_20 (x : Evidence) :
    review check_e901fc46b3d8_20 x = .criminal ↔ supported check_e901fc46b3d8_20 x :=
  supported_iff check_e901fc46b3d8_20 x
example : tests check_e901fc46b3d8_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd5ad874cf01_56 : Rule := ⟨"bd5ad874cf01_56", .criminal, "构成犯罪的"⟩
theorem rule_bd5ad874cf01_56 (x : Evidence) :
    review check_bd5ad874cf01_56 x = .criminal ↔ supported check_bd5ad874cf01_56 x :=
  supported_iff check_bd5ad874cf01_56 x
example : tests check_bd5ad874cf01_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d5a0f0e57234_32 : Rule := ⟨"d5a0f0e57234_32", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d5a0f0e57234_32 (x : Evidence) :
    review check_d5a0f0e57234_32 x = .follow ↔ supported check_d5a0f0e57234_32 x :=
  supported_iff check_d5a0f0e57234_32 x
example : tests check_d5a0f0e57234_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d5a0f0e57234_34 : Rule := ⟨"d5a0f0e57234_34", .criminal, "构成犯罪的"⟩
theorem rule_d5a0f0e57234_34 (x : Evidence) :
    review check_d5a0f0e57234_34 x = .criminal ↔ supported check_d5a0f0e57234_34 x :=
  supported_iff check_d5a0f0e57234_34 x
example : tests check_d5a0f0e57234_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e7605cb52c4c_54 : Rule := ⟨"e7605cb52c4c_54", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e7605cb52c4c_54 (x : Evidence) :
    review check_e7605cb52c4c_54 x = .follow ↔ supported check_e7605cb52c4c_54 x :=
  supported_iff check_e7605cb52c4c_54 x
example : tests check_e7605cb52c4c_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7605cb52c4c_57 : Rule := ⟨"e7605cb52c4c_57", .criminal, "构成犯罪的"⟩
theorem rule_e7605cb52c4c_57 (x : Evidence) :
    review check_e7605cb52c4c_57 x = .criminal ↔ supported check_e7605cb52c4c_57 x :=
  supported_iff check_e7605cb52c4c_57 x
example : tests check_e7605cb52c4c_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第三十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ba91a7143633_32 : Rule := ⟨"ba91a7143633_32", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ba91a7143633_32 (x : Evidence) :
    review check_ba91a7143633_32 x = .follow ↔ supported check_ba91a7143633_32 x :=
  supported_iff check_ba91a7143633_32 x
example : tests check_ba91a7143633_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba91a7143633_35 : Rule := ⟨"ba91a7143633_35", .criminal, "构成犯罪的"⟩
theorem rule_ba91a7143633_35 (x : Evidence) :
    review check_ba91a7143633_35 x = .criminal ↔ supported check_ba91a7143633_35 x :=
  supported_iff check_ba91a7143633_35 x
example : tests check_ba91a7143633_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第二十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b1c05b6a9296_28 : Rule := ⟨"b1c05b6a9296_28", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b1c05b6a9296_28 (x : Evidence) :
    review check_b1c05b6a9296_28 x = .follow ↔ supported check_b1c05b6a9296_28 x :=
  supported_iff check_b1c05b6a9296_28 x
example : tests check_b1c05b6a9296_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9cd573149f_37 : Rule := ⟨"8c9cd573149f_37", .criminal, "构成犯罪的"⟩
theorem rule_8c9cd573149f_37 (x : Evidence) :
    review check_8c9cd573149f_37 x = .criminal ↔ supported check_8c9cd573149f_37 x :=
  supported_iff check_8c9cd573149f_37 x
example : tests check_8c9cd573149f_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9cd573149f_39 : Rule := ⟨"8c9cd573149f_39", .criminal, "构成犯罪的"⟩
theorem rule_8c9cd573149f_39 (x : Evidence) :
    review check_8c9cd573149f_39 x = .criminal ↔ supported check_8c9cd573149f_39 x :=
  supported_iff check_8c9cd573149f_39 x
example : tests check_8c9cd573149f_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第四十三条（节选）　违反本条例的其他行为，法律、法规有处罚规定的，从其规定。
法律法规转致
-/
def check_8c9cd573149f_43 : Rule := ⟨"8c9cd573149f_43", .regulations, "违反本条例的其他行为，法律、法规有处罚规定的"⟩
theorem rule_8c9cd573149f_43 (x : Evidence) :
    review check_8c9cd573149f_43 x = .follow ↔ supported check_8c9cd573149f_43 x :=
  supported_iff check_8c9cd573149f_43 x
example : tests check_8c9cd573149f_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9cd573149f_44 : Rule := ⟨"8c9cd573149f_44", .criminal, "构成犯罪的"⟩
theorem rule_8c9cd573149f_44 (x : Evidence) :
    review check_8c9cd573149f_44 x = .criminal ↔ supported check_8c9cd573149f_44 x :=
  supported_iff check_8c9cd573149f_44 x
example : tests check_8c9cd573149f_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c9cd573149f_45 : Rule := ⟨"8c9cd573149f_45", .criminal, "构成犯罪的"⟩
theorem rule_8c9cd573149f_45 (x : Evidence) :
    review check_8c9cd573149f_45 x = .criminal ↔ supported check_8c9cd573149f_45 x :=
  supported_iff check_8c9cd573149f_45 x
example : tests check_8c9cd573149f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7bd1d74e24e6_45 : Rule := ⟨"7bd1d74e24e6_45", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7bd1d74e24e6_45 (x : Evidence) :
    review check_7bd1d74e24e6_45 x = .follow ↔ supported check_7bd1d74e24e6_45 x :=
  supported_iff check_7bd1d74e24e6_45 x
example : tests check_7bd1d74e24e6_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec398fad8ef5_32 : Rule := ⟨"ec398fad8ef5_32", .criminal, "构成犯罪的"⟩
theorem rule_ec398fad8ef5_32 (x : Evidence) :
    review check_ec398fad8ef5_32 x = .criminal ↔ supported check_ec398fad8ef5_32 x :=
  supported_iff check_ec398fad8ef5_32 x
example : tests check_ec398fad8ef5_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第三十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ec398fad8ef5_33 : Rule := ⟨"ec398fad8ef5_33", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ec398fad8ef5_33 (x : Evidence) :
    review check_ec398fad8ef5_33 x = .follow ↔ supported check_ec398fad8ef5_33 x :=
  supported_iff check_ec398fad8ef5_33 x
example : tests check_ec398fad8ef5_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_2e2b94654fd9_34 : Rule := ⟨"2e2b94654fd9_34", .regulations, "对违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_2e2b94654fd9_34 (x : Evidence) :
    review check_2e2b94654fd9_34 x = .follow ↔ supported check_2e2b94654fd9_34 x :=
  supported_iff check_2e2b94654fd9_34 x
example : tests check_2e2b94654fd9_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第四十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f98c956b8467_48 : Rule := ⟨"f98c956b8467_48", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_f98c956b8467_48 (x : Evidence) :
    review check_f98c956b8467_48 x = .follow ↔ supported check_f98c956b8467_48 x :=
  supported_iff check_f98c956b8467_48 x
example : tests check_f98c956b8467_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f98c956b8467_51 : Rule := ⟨"f98c956b8467_51", .criminal, "构成犯罪的"⟩
theorem rule_f98c956b8467_51 (x : Evidence) :
    review check_f98c956b8467_51 x = .criminal ↔ supported check_f98c956b8467_51 x :=
  supported_iff check_f98c956b8467_51 x
example : tests check_f98c956b8467_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第三十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9c2b30aeec61_30 : Rule := ⟨"9c2b30aeec61_30", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9c2b30aeec61_30 (x : Evidence) :
    review check_9c2b30aeec61_30 x = .follow ↔ supported check_9c2b30aeec61_30 x :=
  supported_iff check_9c2b30aeec61_30 x
example : tests check_9c2b30aeec61_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_9c2b30aeec61_32 : Rule := ⟨"9c2b30aeec61_32", .criminal, "构成犯罪的"⟩
theorem rule_9c2b30aeec61_32 (x : Evidence) :
    review check_9c2b30aeec61_32 x = .criminal ↔ supported check_9c2b30aeec61_32 x :=
  supported_iff check_9c2b30aeec61_32 x
example : tests check_9c2b30aeec61_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d363891cc18_44 : Rule := ⟨"3d363891cc18_44", .criminal, "构成犯罪的"⟩
theorem rule_3d363891cc18_44 (x : Evidence) :
    review check_3d363891cc18_44 x = .criminal ↔ supported check_3d363891cc18_44 x :=
  supported_iff check_3d363891cc18_44 x
example : tests check_3d363891cc18_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80136d626bf8_22 : Rule := ⟨"80136d626bf8_22", .criminal, "构成犯罪的"⟩
theorem rule_80136d626bf8_22 (x : Evidence) :
    review check_80136d626bf8_22 x = .criminal ↔ supported check_80136d626bf8_22 x :=
  supported_iff check_80136d626bf8_22 x
example : tests check_80136d626bf8_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80136d626bf8_23 : Rule := ⟨"80136d626bf8_23", .criminal, "构成犯罪的"⟩
theorem rule_80136d626bf8_23 (x : Evidence) :
    review check_80136d626bf8_23 x = .criminal ↔ supported check_80136d626bf8_23 x :=
  supported_iff check_80136d626bf8_23 x
example : tests check_80136d626bf8_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c8c98e524ed_41 : Rule := ⟨"2c8c98e524ed_41", .criminal, "构成犯罪的"⟩
theorem rule_2c8c98e524ed_41 (x : Evidence) :
    review check_2c8c98e524ed_41 x = .criminal ↔ supported check_2c8c98e524ed_41 x :=
  supported_iff check_2c8c98e524ed_41 x
example : tests check_2c8c98e524ed_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
