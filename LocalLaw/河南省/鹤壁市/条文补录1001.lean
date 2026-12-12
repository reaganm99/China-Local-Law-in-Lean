import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《鹤壁市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dae0d98ef92d_22 : Rule := ⟨"dae0d98ef92d_22", .criminal, "构成犯罪的"⟩
theorem rule_dae0d98ef92d_22 (x : Evidence) :
    review check_dae0d98ef92d_22 x = .criminal ↔ supported check_dae0d98ef92d_22 x :=
  supported_iff check_dae0d98ef92d_22 x
example : tests check_dae0d98ef92d_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c0c15245c16_26 : Rule := ⟨"5c0c15245c16_26", .criminal, "构成犯罪的"⟩
theorem rule_5c0c15245c16_26 (x : Evidence) :
    review check_5c0c15245c16_26 x = .criminal ↔ supported check_5c0c15245c16_26 x :=
  supported_iff check_5c0c15245c16_26 x
example : tests check_5c0c15245c16_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7695cffe7983_27 : Rule := ⟨"7695cffe7983_27", .criminal, "构成犯罪的"⟩
theorem rule_7695cffe7983_27 (x : Evidence) :
    review check_7695cffe7983_27 x = .criminal ↔ supported check_7695cffe7983_27 x :=
  supported_iff check_7695cffe7983_27 x
example : tests check_7695cffe7983_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二十八条（节选）　对违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7695cffe7983_28 : Rule := ⟨"7695cffe7983_28", .regulations, "对违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_7695cffe7983_28 (x : Evidence) :
    review check_7695cffe7983_28 x = .follow ↔ supported check_7695cffe7983_28 x :=
  supported_iff check_7695cffe7983_28 x
example : tests check_7695cffe7983_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_856b8d6d6417_41 : Rule := ⟨"856b8d6d6417_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_856b8d6d6417_41 (x : Evidence) :
    review check_856b8d6d6417_41 x = .follow ↔ supported check_856b8d6d6417_41 x :=
  supported_iff check_856b8d6d6417_41 x
example : tests check_856b8d6d6417_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_856b8d6d6417_43 : Rule := ⟨"856b8d6d6417_43", .criminal, "构成犯罪的"⟩
theorem rule_856b8d6d6417_43 (x : Evidence) :
    review check_856b8d6d6417_43 x = .criminal ↔ supported check_856b8d6d6417_43 x :=
  supported_iff check_856b8d6d6417_43 x
example : tests check_856b8d6d6417_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c9df224107f8_34 : Rule := ⟨"c9df224107f8_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c9df224107f8_34 (x : Evidence) :
    review check_c9df224107f8_34 x = .follow ↔ supported check_c9df224107f8_34 x :=
  supported_iff check_c9df224107f8_34 x
example : tests check_c9df224107f8_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c08dbbbb647_22 : Rule := ⟨"2c08dbbbb647_22", .criminal, "构成犯罪的"⟩
theorem rule_2c08dbbbb647_22 (x : Evidence) :
    review check_2c08dbbbb647_22 x = .criminal ↔ supported check_2c08dbbbb647_22 x :=
  supported_iff check_2c08dbbbb647_22 x
example : tests check_2c08dbbbb647_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_2c08dbbbb647_23 : Rule := ⟨"2c08dbbbb647_23", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_2c08dbbbb647_23 (x : Evidence) :
    review check_2c08dbbbb647_23 x = .follow ↔ supported check_2c08dbbbb647_23 x :=
  supported_iff check_2c08dbbbb647_23 x
example : tests check_2c08dbbbb647_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b642e31db52_58 : Rule := ⟨"1b642e31db52_58", .criminal, "构成犯罪的"⟩
theorem rule_1b642e31db52_58 (x : Evidence) :
    review check_1b642e31db52_58 x = .criminal ↔ supported check_1b642e31db52_58 x :=
  supported_iff check_1b642e31db52_58 x
example : tests check_1b642e31db52_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf4b205d10d3_25 : Rule := ⟨"cf4b205d10d3_25", .criminal, "构成犯罪的"⟩
theorem rule_cf4b205d10d3_25 (x : Evidence) :
    review check_cf4b205d10d3_25 x = .criminal ↔ supported check_cf4b205d10d3_25 x :=
  supported_iff check_cf4b205d10d3_25 x
example : tests check_cf4b205d10d3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cf4b205d10d3_26 : Rule := ⟨"cf4b205d10d3_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cf4b205d10d3_26 (x : Evidence) :
    review check_cf4b205d10d3_26 x = .follow ↔ supported check_cf4b205d10d3_26 x :=
  supported_iff check_cf4b205d10d3_26 x
example : tests check_cf4b205d10d3_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_815670e9a2aa_45 : Rule := ⟨"815670e9a2aa_45", .criminal, "构成犯罪的"⟩
theorem rule_815670e9a2aa_45 (x : Evidence) :
    review check_815670e9a2aa_45 x = .criminal ↔ supported check_815670e9a2aa_45 x :=
  supported_iff check_815670e9a2aa_45 x
example : tests check_815670e9a2aa_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第五十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_815670e9a2aa_52 : Rule := ⟨"815670e9a2aa_52", .criminal, "构成犯罪的"⟩
theorem rule_815670e9a2aa_52 (x : Evidence) :
    review check_815670e9a2aa_52 x = .criminal ↔ supported check_815670e9a2aa_52 x :=
  supported_iff check_815670e9a2aa_52 x
example : tests check_815670e9a2aa_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ba15b4c85b7_40 : Rule := ⟨"7ba15b4c85b7_40", .criminal, "构成犯罪的"⟩
theorem rule_7ba15b4c85b7_40 (x : Evidence) :
    review check_7ba15b4c85b7_40 x = .criminal ↔ supported check_7ba15b4c85b7_40 x :=
  supported_iff check_7ba15b4c85b7_40 x
example : tests check_7ba15b4c85b7_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca5b4197d59e_25 : Rule := ⟨"ca5b4197d59e_25", .criminal, "构成犯罪的"⟩
theorem rule_ca5b4197d59e_25 (x : Evidence) :
    review check_ca5b4197d59e_25 x = .criminal ↔ supported check_ca5b4197d59e_25 x :=
  supported_iff check_ca5b4197d59e_25 x
example : tests check_ca5b4197d59e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第二十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ca5b4197d59e_26 : Rule := ⟨"ca5b4197d59e_26", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ca5b4197d59e_26 (x : Evidence) :
    review check_ca5b4197d59e_26 x = .follow ↔ supported check_ca5b4197d59e_26 x :=
  supported_iff check_ca5b4197d59e_26 x
example : tests check_ca5b4197d59e_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a41118621cb2_40 : Rule := ⟨"a41118621cb2_40", .criminal, "构成犯罪的"⟩
theorem rule_a41118621cb2_40 (x : Evidence) :
    review check_a41118621cb2_40 x = .criminal ↔ supported check_a41118621cb2_40 x :=
  supported_iff check_a41118621cb2_40 x
example : tests check_a41118621cb2_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b57c8a14ed80_24 : Rule := ⟨"b57c8a14ed80_24", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b57c8a14ed80_24 (x : Evidence) :
    review check_b57c8a14ed80_24 x = .follow ↔ supported check_b57c8a14ed80_24 x :=
  supported_iff check_b57c8a14ed80_24 x
example : tests check_b57c8a14ed80_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b57c8a14ed80_30 : Rule := ⟨"b57c8a14ed80_30", .criminal, "构成犯罪的"⟩
theorem rule_b57c8a14ed80_30 (x : Evidence) :
    review check_b57c8a14ed80_30 x = .criminal ↔ supported check_b57c8a14ed80_30 x :=
  supported_iff check_b57c8a14ed80_30 x
example : tests check_b57c8a14ed80_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第二十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9360361b7127_20 : Rule := ⟨"9360361b7127_20", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9360361b7127_20 (x : Evidence) :
    review check_9360361b7127_20 x = .follow ↔ supported check_9360361b7127_20 x :=
  supported_iff check_9360361b7127_20 x
example : tests check_9360361b7127_20 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5b8ddd52f0e3_21 : Rule := ⟨"5b8ddd52f0e3_21", .criminal, "构成犯罪的"⟩
theorem rule_5b8ddd52f0e3_21 (x : Evidence) :
    review check_5b8ddd52f0e3_21 x = .criminal ↔ supported check_5b8ddd52f0e3_21 x :=
  supported_iff check_5b8ddd52f0e3_21 x
example : tests check_5b8ddd52f0e3_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1caf5587da9b_20 : Rule := ⟨"1caf5587da9b_20", .criminal, "构成犯罪的"⟩
theorem rule_1caf5587da9b_20 (x : Evidence) :
    review check_1caf5587da9b_20 x = .criminal ↔ supported check_1caf5587da9b_20 x :=
  supported_iff check_1caf5587da9b_20 x
example : tests check_1caf5587da9b_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_1caf5587da9b_21 : Rule := ⟨"1caf5587da9b_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_1caf5587da9b_21 (x : Evidence) :
    review check_1caf5587da9b_21 x = .follow ↔ supported check_1caf5587da9b_21 x :=
  supported_iff check_1caf5587da9b_21 x
example : tests check_1caf5587da9b_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
