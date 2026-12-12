import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_200a2db448db_44 : Rule := ⟨"200a2db448db_44", .criminal, "构成犯罪的"⟩
theorem rule_200a2db448db_44 (x : Evidence) :
    review check_200a2db448db_44 x = .criminal ↔ supported check_200a2db448db_44 x :=
  supported_iff check_200a2db448db_44 x
example : tests check_200a2db448db_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_200a2db448db_45 : Rule := ⟨"200a2db448db_45", .criminal, "构成犯罪的"⟩
theorem rule_200a2db448db_45 (x : Evidence) :
    review check_200a2db448db_45 x = .criminal ↔ supported check_200a2db448db_45 x :=
  supported_iff check_200a2db448db_45 x
example : tests check_200a2db448db_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同土林保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773c9d776e468e
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_441f4910760c_27 : Rule := ⟨"441f4910760c_27", .criminal, "构成犯罪的"⟩
theorem rule_441f4910760c_27 (x : Evidence) :
    review check_441f4910760c_27 x = .criminal ↔ supported check_441f4910760c_27 x :=
  supported_iff check_441f4910760c_27 x
example : tests check_441f4910760c_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市企业集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174344ce1a97df9
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c095083ca06_25 : Rule := ⟨"2c095083ca06_25", .criminal, "构成犯罪的"⟩
theorem rule_2c095083ca06_25 (x : Evidence) :
    review check_2c095083ca06_25 x = .criminal ↔ supported check_2c095083ca06_25 x :=
  supported_iff check_2c095083ca06_25 x
example : tests check_2c095083ca06_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_feb4429d0b5c_14 : Rule := ⟨"feb4429d0b5c_14", .criminal, "构成犯罪的"⟩
theorem rule_feb4429d0b5c_14 (x : Evidence) :
    review check_feb4429d0b5c_14 x = .criminal ↔ supported check_feb4429d0b5c_14 x :=
  supported_iff check_feb4429d0b5c_14 x
example : tests check_feb4429d0b5c_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b32ac3500a45_34 : Rule := ⟨"b32ac3500a45_34", .criminal, "构成犯罪的"⟩
theorem rule_b32ac3500a45_34 (x : Evidence) :
    review check_b32ac3500a45_34 x = .criminal ↔ supported check_b32ac3500a45_34 x :=
  supported_iff check_b32ac3500a45_34 x
example : tests check_b32ac3500a45_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870f0e02f06
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdc9dd0261d6_40 : Rule := ⟨"fdc9dd0261d6_40", .criminal, "构成犯罪的"⟩
theorem rule_fdc9dd0261d6_40 (x : Evidence) :
    review check_fdc9dd0261d6_40 x = .criminal ↔ supported check_fdc9dd0261d6_40 x :=
  supported_iff check_fdc9dd0261d6_40 x
example : tests check_fdc9dd0261d6_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f673fc4761b25
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ffef50bce652_21 : Rule := ⟨"ffef50bce652_21", .criminal, "构成犯罪的"⟩
theorem rule_ffef50bce652_21 (x : Evidence) :
    review check_ffef50bce652_21 x = .criminal ↔ supported check_ffef50bce652_21 x :=
  supported_iff check_ffef50bce652_21 x
example : tests check_ffef50bce652_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8950c058a24_27 : Rule := ⟨"d8950c058a24_27", .criminal, "构成犯罪的"⟩
theorem rule_d8950c058a24_27 (x : Evidence) :
    review check_d8950c058a24_27 x = .criminal ↔ supported check_d8950c058a24_27 x :=
  supported_iff check_d8950c058a24_27 x
example : tests check_d8950c058a24_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5134dad0058b_48 : Rule := ⟨"5134dad0058b_48", .criminal, "构成犯罪的"⟩
theorem rule_5134dad0058b_48 (x : Evidence) :
    review check_5134dad0058b_48 x = .criminal ↔ supported check_5134dad0058b_48 x :=
  supported_iff check_5134dad0058b_48 x
example : tests check_5134dad0058b_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_972a537b5bc5_54 : Rule := ⟨"972a537b5bc5_54", .criminal, "构成犯罪的"⟩
theorem rule_972a537b5bc5_54 (x : Evidence) :
    review check_972a537b5bc5_54 x = .criminal ↔ supported check_972a537b5bc5_54 x :=
  supported_iff check_972a537b5bc5_54 x
example : tests check_972a537b5bc5_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5432534a8641_44 : Rule := ⟨"5432534a8641_44", .criminal, "构成犯罪的"⟩
theorem rule_5432534a8641_44 (x : Evidence) :
    review check_5432534a8641_44 x = .criminal ↔ supported check_5432534a8641_44 x :=
  supported_iff check_5432534a8641_44 x
example : tests check_5432534a8641_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781a1d513c3350
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4f271ab3711_40 : Rule := ⟨"c4f271ab3711_40", .criminal, "构成犯罪的"⟩
theorem rule_c4f271ab3711_40 (x : Evidence) :
    review check_c4f271ab3711_40 x = .criminal ↔ supported check_c4f271ab3711_40 x :=
  supported_iff check_c4f271ab3711_40 x
example : tests check_c4f271ab3711_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b060620975d_39 : Rule := ⟨"5b060620975d_39", .criminal, "构成犯罪的"⟩
theorem rule_5b060620975d_39 (x : Evidence) :
    review check_5b060620975d_39 x = .criminal ↔ supported check_5b060620975d_39 x :=
  supported_iff check_5b060620975d_39 x
example : tests check_5b060620975d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287659fe3444
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0669015943f_38 : Rule := ⟨"f0669015943f_38", .criminal, "构成犯罪的"⟩
theorem rule_f0669015943f_38 (x : Evidence) :
    review check_f0669015943f_38 x = .criminal ↔ supported check_f0669015943f_38 x :=
  supported_iff check_f0669015943f_38 x
example : tests check_f0669015943f_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81893798a640_32 : Rule := ⟨"81893798a640_32", .criminal, "构成犯罪的"⟩
theorem rule_81893798a640_32 (x : Evidence) :
    review check_81893798a640_32 x = .criminal ↔ supported check_81893798a640_32 x :=
  supported_iff check_81893798a640_32 x
example : tests check_81893798a640_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9413daf5037
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6937638dab03_32 : Rule := ⟨"6937638dab03_32", .criminal, "构成犯罪的"⟩
theorem rule_6937638dab03_32 (x : Evidence) :
    review check_6937638dab03_32 x = .criminal ↔ supported check_6937638dab03_32 x :=
  supported_iff check_6937638dab03_32 x
example : tests check_6937638dab03_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市大清河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_347b81e41c5a_25 : Rule := ⟨"347b81e41c5a_25", .criminal, "构成犯罪的"⟩
theorem rule_347b81e41c5a_25 (x : Evidence) :
    review check_347b81e41c5a_25 x = .criminal ↔ supported check_347b81e41c5a_25 x :=
  supported_iff check_347b81e41c5a_25 x
example : tests check_347b81e41c5a_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_945a181b61ed_47 : Rule := ⟨"945a181b61ed_47", .criminal, "构成犯罪的"⟩
theorem rule_945a181b61ed_47 (x : Evidence) :
    review check_945a181b61ed_47 x = .criminal ↔ supported check_945a181b61ed_47 x :=
  supported_iff check_945a181b61ed_47 x
example : tests check_945a181b61ed_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_163982b22200_34 : Rule := ⟨"163982b22200_34", .criminal, "构成犯罪的"⟩
theorem rule_163982b22200_34 (x : Evidence) :
    review check_163982b22200_34 x = .criminal ↔ supported check_163982b22200_34 x :=
  supported_iff check_163982b22200_34 x
example : tests check_163982b22200_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_163982b22200_35 : Rule := ⟨"163982b22200_35", .criminal, "构成犯罪的"⟩
theorem rule_163982b22200_35 (x : Evidence) :
    review check_163982b22200_35 x = .criminal ↔ supported check_163982b22200_35 x :=
  supported_iff check_163982b22200_35 x
example : tests check_163982b22200_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_163982b22200_36 : Rule := ⟨"163982b22200_36", .criminal, "构成犯罪的"⟩
theorem rule_163982b22200_36 (x : Evidence) :
    review check_163982b22200_36 x = .criminal ↔ supported check_163982b22200_36 x :=
  supported_iff check_163982b22200_36 x
example : tests check_163982b22200_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f017471d31ac20446
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8c9cf8043e2_37 : Rule := ⟨"f8c9cf8043e2_37", .criminal, "构成犯罪的"⟩
theorem rule_f8c9cf8043e2_37 (x : Evidence) :
    review check_f8c9cf8043e2_37 x = .criminal ↔ supported check_f8c9cf8043e2_37 x :=
  supported_iff check_f8c9cf8043e2_37 x
example : tests check_f8c9cf8043e2_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市御河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9437077281f
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d55b51104188_30 : Rule := ⟨"d55b51104188_30", .criminal, "构成犯罪的"⟩
theorem rule_d55b51104188_30 (x : Evidence) :
    review check_d55b51104188_30 x = .criminal ↔ supported check_d55b51104188_30 x :=
  supported_iff check_d55b51104188_30 x
example : tests check_d55b51104188_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288da0da4408
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7eb7bb3d4109_26 : Rule := ⟨"7eb7bb3d4109_26", .criminal, "构成犯罪的"⟩
theorem rule_7eb7bb3d4109_26 (x : Evidence) :
    review check_7eb7bb3d4109_26 x = .criminal ↔ supported check_7eb7bb3d4109_26 x :=
  supported_iff check_7eb7bb3d4109_26 x
example : tests check_7eb7bb3d4109_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第二十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_bfb042dda410_29 : Rule := ⟨"bfb042dda410_29", .regulations, "法律、法规另有规定的"⟩
theorem rule_bfb042dda410_29 (x : Evidence) :
    review check_bfb042dda410_29 x = .follow ↔ supported check_bfb042dda410_29 x :=
  supported_iff check_bfb042dda410_29 x
example : tests check_bfb042dda410_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768e7c24b31daf
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bfb042dda410_30 : Rule := ⟨"bfb042dda410_30", .criminal, "构成犯罪的"⟩
theorem rule_bfb042dda410_30 (x : Evidence) :
    review check_bfb042dda410_30 x = .criminal ↔ supported check_bfb042dda410_30 x :=
  supported_iff check_bfb042dda410_30 x
example : tests check_bfb042dda410_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市文瀛湖保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016947cb37221cb8
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49f911ba85e6_22 : Rule := ⟨"49f911ba85e6_22", .criminal, "构成犯罪的"⟩
theorem rule_49f911ba85e6_22 (x : Evidence) :
    review check_49f911ba85e6_22 x = .criminal ↔ supported check_49f911ba85e6_22 x :=
  supported_iff check_49f911ba85e6_22 x
example : tests check_49f911ba85e6_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_6749ea80942f_48 : Rule := ⟨"6749ea80942f_48", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_6749ea80942f_48 (x : Evidence) :
    review check_6749ea80942f_48 x = .follow ↔ supported check_6749ea80942f_48 x :=
  supported_iff check_6749ea80942f_48 x
example : tests check_6749ea80942f_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6749ea80942f_51 : Rule := ⟨"6749ea80942f_51", .criminal, "构成犯罪的"⟩
theorem rule_6749ea80942f_51 (x : Evidence) :
    review check_6749ea80942f_51 x = .criminal ↔ supported check_6749ea80942f_51 x :=
  supported_iff check_6749ea80942f_51 x
example : tests check_6749ea80942f_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e08caa80dd3
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5835f755be7_44 : Rule := ⟨"e5835f755be7_44", .criminal, "构成犯罪的"⟩
theorem rule_e5835f755be7_44 (x : Evidence) :
    review check_e5835f755be7_44 x = .criminal ↔ supported check_e5835f755be7_44 x :=
  supported_iff check_e5835f755be7_44 x
example : tests check_e5835f755be7_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cdff58aa8f4d_23 : Rule := ⟨"cdff58aa8f4d_23", .criminal, "构成犯罪的"⟩
theorem rule_cdff58aa8f4d_23 (x : Evidence) :
    review check_cdff58aa8f4d_23 x = .criminal ↔ supported check_cdff58aa8f4d_23 x :=
  supported_iff check_cdff58aa8f4d_23 x
example : tests check_cdff58aa8f4d_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce4ce292a7cb_31 : Rule := ⟨"ce4ce292a7cb_31", .criminal, "构成犯罪的"⟩
theorem rule_ce4ce292a7cb_31 (x : Evidence) :
    review check_ce4ce292a7cb_31 x = .criminal ↔ supported check_ce4ce292a7cb_31 x :=
  supported_iff check_ce4ce292a7cb_31 x
example : tests check_ce4ce292a7cb_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171634a53d33499
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_361576ddd06d_25 : Rule := ⟨"361576ddd06d_25", .criminal, "构成犯罪的"⟩
theorem rule_361576ddd06d_25 (x : Evidence) :
    review check_361576ddd06d_25 x = .criminal ↔ supported check_361576ddd06d_25 x :=
  supported_iff check_361576ddd06d_25 x
example : tests check_361576ddd06d_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a94434514ee8
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3b261dde8e6_37 : Rule := ⟨"e3b261dde8e6_37", .criminal, "构成犯罪的"⟩
theorem rule_e3b261dde8e6_37 (x : Evidence) :
    review check_e3b261dde8e6_37 x = .criminal ↔ supported check_e3b261dde8e6_37 x :=
  supported_iff check_e3b261dde8e6_37 x
example : tests check_e3b261dde8e6_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018beac93682017e
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_479b0ee48358_25 : Rule := ⟨"479b0ee48358_25", .criminal, "构成犯罪的"⟩
theorem rule_479b0ee48358_25 (x : Evidence) :
    review check_479b0ee48358_25 x = .criminal ↔ supported check_479b0ee48358_25 x :=
  supported_iff check_479b0ee48358_25 x
example : tests check_479b0ee48358_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9421a53504d
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d83fec97de0_28 : Rule := ⟨"3d83fec97de0_28", .criminal, "构成犯罪的"⟩
theorem rule_3d83fec97de0_28 (x : Evidence) :
    review check_3d83fec97de0_28 x = .criminal ↔ supported check_3d83fec97de0_28 x :=
  supported_iff check_3d83fec97de0_28 x
example : tests check_3d83fec97de0_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f6744fcb73e88
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d75c8bb2881_21 : Rule := ⟨"0d75c8bb2881_21", .criminal, "构成犯罪的"⟩
theorem rule_0d75c8bb2881_21 (x : Evidence) :
    review check_0d75c8bb2881_21 x = .criminal ↔ supported check_0d75c8bb2881_21 x :=
  supported_iff check_0d75c8bb2881_21 x
example : tests check_0d75c8bb2881_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f1fbfd5b9a98_33 : Rule := ⟨"f1fbfd5b9a98_33", .criminal, "构成犯罪的"⟩
theorem rule_f1fbfd5b9a98_33 (x : Evidence) :
    review check_f1fbfd5b9a98_33 x = .criminal ↔ supported check_f1fbfd5b9a98_33 x :=
  supported_iff check_f1fbfd5b9a98_33 x
example : tests check_f1fbfd5b9a98_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3e701e166412
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_117594f21418_35 : Rule := ⟨"117594f21418_35", .criminal, "构成犯罪的"⟩
theorem rule_117594f21418_35 (x : Evidence) :
    review check_117594f21418_35 x = .criminal ↔ supported check_117594f21418_35 x :=
  supported_iff check_117594f21418_35 x
example : tests check_117594f21418_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bec2b37490b8f
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf50ac249548_19 : Rule := ⟨"cf50ac249548_19", .criminal, "构成犯罪的"⟩
theorem rule_cf50ac249548_19 (x : Evidence) :
    review check_cf50ac249548_19 x = .criminal ↔ supported check_cf50ac249548_19 x :=
  supported_iff check_cf50ac249548_19 x
example : tests check_cf50ac249548_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_712ad7bfcee8_21 : Rule := ⟨"712ad7bfcee8_21", .criminal, "构成犯罪的"⟩
theorem rule_712ad7bfcee8_21 (x : Evidence) :
    review check_712ad7bfcee8_21 x = .criminal ↔ supported check_712ad7bfcee8_21 x :=
  supported_iff check_712ad7bfcee8_21 x
example : tests check_712ad7bfcee8_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eaf96bc6136d1
原文节选
第六十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_e3545483c009_60 : Rule := ⟨"e3545483c009_60", .judicial, "构成犯罪的"⟩
theorem rule_e3545483c009_60 (x : Evidence) :
    review check_e3545483c009_60 x = .judicial ↔ supported check_e3545483c009_60 x :=
  supported_iff check_e3545483c009_60 x
example : tests check_e3545483c009_60 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_08e395906c66_35 : Rule := ⟨"08e395906c66_35", .criminal, "构成犯罪的"⟩
theorem rule_08e395906c66_35 (x : Evidence) :
    review check_08e395906c66_35 x = .criminal ↔ supported check_08e395906c66_35 x :=
  supported_iff check_08e395906c66_35 x
example : tests check_08e395906c66_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5991f501558_27 : Rule := ⟨"e5991f501558_27", .criminal, "构成犯罪的"⟩
theorem rule_e5991f501558_27 (x : Evidence) :
    review check_e5991f501558_27 x = .criminal ↔ supported check_e5991f501558_27 x :=
  supported_iff check_e5991f501558_27 x
example : tests check_e5991f501558_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e13763d0e01
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_939d1fcd30ea_42 : Rule := ⟨"939d1fcd30ea_42", .criminal, "构成犯罪的"⟩
theorem rule_939d1fcd30ea_42 (x : Evidence) :
    review check_939d1fcd30ea_42 x = .criminal ↔ supported check_939d1fcd30ea_42 x :=
  supported_iff check_939d1fcd30ea_42 x
example : tests check_939d1fcd30ea_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_5fe93e8bc769_12 : Rule := ⟨"5fe93e8bc769_12", .regulations, "法律、法规另有规定的"⟩
theorem rule_5fe93e8bc769_12 (x : Evidence) :
    review check_5fe93e8bc769_12 x = .follow ↔ supported check_5fe93e8bc769_12 x :=
  supported_iff check_5fe93e8bc769_12 x
example : tests check_5fe93e8bc769_12 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_5fe93e8bc769_17 : Rule := ⟨"5fe93e8bc769_17", .regulations, "法律、法规另有规定的"⟩
theorem rule_5fe93e8bc769_17 (x : Evidence) :
    review check_5fe93e8bc769_17 x = .follow ↔ supported check_5fe93e8bc769_17 x :=
  supported_iff check_5fe93e8bc769_17 x
example : tests check_5fe93e8bc769_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_2efcf87bd8c9_15 : Rule := ⟨"2efcf87bd8c9_15", .criminal, "构成犯罪的"⟩
theorem rule_2efcf87bd8c9_15 (x : Evidence) :
    review check_2efcf87bd8c9_15 x = .criminal ↔ supported check_2efcf87bd8c9_15 x :=
  supported_iff check_2efcf87bd8c9_15 x
example : tests check_2efcf87bd8c9_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2efcf87bd8c9_28 : Rule := ⟨"2efcf87bd8c9_28", .criminal, "构成犯罪的"⟩
theorem rule_2efcf87bd8c9_28 (x : Evidence) :
    review check_2efcf87bd8c9_28 x = .criminal ↔ supported check_2efcf87bd8c9_28 x :=
  supported_iff check_2efcf87bd8c9_28 x
example : tests check_2efcf87bd8c9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fa4be074cf1_17 : Rule := ⟨"1fa4be074cf1_17", .criminal, "构成犯罪的"⟩
theorem rule_1fa4be074cf1_17 (x : Evidence) :
    review check_1fa4be074cf1_17 x = .criminal ↔ supported check_1fa4be074cf1_17 x :=
  supported_iff check_1fa4be074cf1_17 x
example : tests check_1fa4be074cf1_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
