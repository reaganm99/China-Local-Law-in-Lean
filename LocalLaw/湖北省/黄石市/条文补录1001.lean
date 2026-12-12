import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第三条（节选）　法律另有规定的，从其规定。
法律转致
-/
def check_f063caa8ad81_3 : Rule := ⟨"f063caa8ad81_3", .statutes, "法律另有规定的"⟩
theorem rule_f063caa8ad81_3 (x : Evidence) :
    review check_f063caa8ad81_3 x = .follow ↔ supported check_f063caa8ad81_3 x :=
  supported_iff check_f063caa8ad81_3 x
example : tests check_f063caa8ad81_3 =
    [.outside, .follow, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_526414e6e088_35 : Rule := ⟨"526414e6e088_35", .criminal, "构成犯罪的"⟩
theorem rule_526414e6e088_35 (x : Evidence) :
    review check_526414e6e088_35 x = .criminal ↔ supported check_526414e6e088_35 x :=
  supported_iff check_526414e6e088_35 x
example : tests check_526414e6e088_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80299e21f8eb_42 : Rule := ⟨"80299e21f8eb_42", .criminal, "构成犯罪的"⟩
theorem rule_80299e21f8eb_42 (x : Evidence) :
    review check_80299e21f8eb_42 x = .criminal ↔ supported check_80299e21f8eb_42 x :=
  supported_iff check_80299e21f8eb_42 x
example : tests check_80299e21f8eb_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第三十条（节选）　对违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_10b47653f684_30 : Rule := ⟨"10b47653f684_30", .regulations, "对违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_10b47653f684_30 (x : Evidence) :
    review check_10b47653f684_30 x = .follow ↔ supported check_10b47653f684_30 x :=
  supported_iff check_10b47653f684_30 x
example : tests check_10b47653f684_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10b47653f684_37 : Rule := ⟨"10b47653f684_37", .criminal, "构成犯罪的"⟩
theorem rule_10b47653f684_37 (x : Evidence) :
    review check_10b47653f684_37 x = .criminal ↔ supported check_10b47653f684_37 x :=
  supported_iff check_10b47653f684_37 x
example : tests check_10b47653f684_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第二十六条（节选）　对违反本条例的行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_0b16ab7dc0c1_26 : Rule := ⟨"0b16ab7dc0c1_26", .regulations, "对违反本条例的行为，法律、法规有规定的"⟩
theorem rule_0b16ab7dc0c1_26 (x : Evidence) :
    review check_0b16ab7dc0c1_26 x = .follow ↔ supported check_0b16ab7dc0c1_26 x :=
  supported_iff check_0b16ab7dc0c1_26 x
example : tests check_0b16ab7dc0c1_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b16ab7dc0c1_30 : Rule := ⟨"0b16ab7dc0c1_30", .criminal, "构成犯罪的"⟩
theorem rule_0b16ab7dc0c1_30 (x : Evidence) :
    review check_0b16ab7dc0c1_30 x = .criminal ↔ supported check_0b16ab7dc0c1_30 x :=
  supported_iff check_0b16ab7dc0c1_30 x
example : tests check_0b16ab7dc0c1_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第四十条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_81ad4ce469b3_40 : Rule := ⟨"81ad4ce469b3_40", .regulations, "对违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_81ad4ce469b3_40 (x : Evidence) :
    review check_81ad4ce469b3_40 x = .follow ↔ supported check_81ad4ce469b3_40 x :=
  supported_iff check_81ad4ce469b3_40 x
example : tests check_81ad4ce469b3_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_81ad4ce469b3_45 : Rule := ⟨"81ad4ce469b3_45", .criminal, "构成犯罪的"⟩
theorem rule_81ad4ce469b3_45 (x : Evidence) :
    review check_81ad4ce469b3_45 x = .criminal ↔ supported check_81ad4ce469b3_45 x :=
  supported_iff check_81ad4ce469b3_45 x
example : tests check_81ad4ce469b3_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50efdab57984_37 : Rule := ⟨"50efdab57984_37", .criminal, "构成犯罪的"⟩
theorem rule_50efdab57984_37 (x : Evidence) :
    review check_50efdab57984_37 x = .criminal ↔ supported check_50efdab57984_37 x :=
  supported_iff check_50efdab57984_37 x
example : tests check_50efdab57984_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四十一条（节选）　对违反本条例的行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_87aa5a181f3a_41 : Rule := ⟨"87aa5a181f3a_41", .regulations, "对违反本条例的行为，法律、法规有规定的"⟩
theorem rule_87aa5a181f3a_41 (x : Evidence) :
    review check_87aa5a181f3a_41 x = .follow ↔ supported check_87aa5a181f3a_41 x :=
  supported_iff check_87aa5a181f3a_41 x
example : tests check_87aa5a181f3a_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87aa5a181f3a_44 : Rule := ⟨"87aa5a181f3a_44", .criminal, "构成犯罪的"⟩
theorem rule_87aa5a181f3a_44 (x : Evidence) :
    review check_87aa5a181f3a_44 x = .criminal ↔ supported check_87aa5a181f3a_44 x :=
  supported_iff check_87aa5a181f3a_44 x
example : tests check_87aa5a181f3a_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_87aa5a181f3a_45 : Rule := ⟨"87aa5a181f3a_45", .criminal, "构成犯罪的"⟩
theorem rule_87aa5a181f3a_45 (x : Evidence) :
    review check_87aa5a181f3a_45 x = .criminal ↔ supported check_87aa5a181f3a_45 x :=
  supported_iff check_87aa5a181f3a_45 x
example : tests check_87aa5a181f3a_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第四十一条（节选）　对违反本条例的行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_706422380809_41 : Rule := ⟨"706422380809_41", .regulations, "对违反本条例的行为，法律、法规有规定的"⟩
theorem rule_706422380809_41 (x : Evidence) :
    review check_706422380809_41 x = .follow ↔ supported check_706422380809_41 x :=
  supported_iff check_706422380809_41 x
example : tests check_706422380809_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_706422380809_50 : Rule := ⟨"706422380809_50", .criminal, "构成犯罪的"⟩
theorem rule_706422380809_50 (x : Evidence) :
    review check_706422380809_50 x = .criminal ↔ supported check_706422380809_50 x :=
  supported_iff check_706422380809_50 x
example : tests check_706422380809_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5c7a528b6c9_42 : Rule := ⟨"c5c7a528b6c9_42", .criminal, "构成犯罪的"⟩
theorem rule_c5c7a528b6c9_42 (x : Evidence) :
    review check_c5c7a528b6c9_42 x = .criminal ↔ supported check_c5c7a528b6c9_42 x :=
  supported_iff check_c5c7a528b6c9_42 x
example : tests check_c5c7a528b6c9_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f2d3d3fe0f5_33 : Rule := ⟨"5f2d3d3fe0f5_33", .criminal, "构成犯罪的"⟩
theorem rule_5f2d3d3fe0f5_33 (x : Evidence) :
    review check_5f2d3d3fe0f5_33 x = .criminal ↔ supported check_5f2d3d3fe0f5_33 x :=
  supported_iff check_5f2d3d3fe0f5_33 x
example : tests check_5f2d3d3fe0f5_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第三十四条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5f2d3d3fe0f5_34 : Rule := ⟨"5f2d3d3fe0f5_34", .regulations, "对违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_5f2d3d3fe0f5_34 (x : Evidence) :
    review check_5f2d3d3fe0f5_34 x = .follow ↔ supported check_5f2d3d3fe0f5_34 x :=
  supported_iff check_5f2d3d3fe0f5_34 x
example : tests check_5f2d3d3fe0f5_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第三十四条（节选）　对违反本条例的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1dc2b558c1ff_34 : Rule := ⟨"1dc2b558c1ff_34", .regulations, "对违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_1dc2b558c1ff_34 (x : Evidence) :
    review check_1dc2b558c1ff_34 x = .follow ↔ supported check_1dc2b558c1ff_34 x :=
  supported_iff check_1dc2b558c1ff_34 x
example : tests check_1dc2b558c1ff_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1dc2b558c1ff_37 : Rule := ⟨"1dc2b558c1ff_37", .criminal, "构成犯罪的"⟩
theorem rule_1dc2b558c1ff_37 (x : Evidence) :
    review check_1dc2b558c1ff_37 x = .criminal ↔ supported check_1dc2b558c1ff_37 x :=
  supported_iff check_1dc2b558c1ff_37 x
example : tests check_1dc2b558c1ff_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f57e5f208ac_38 : Rule := ⟨"0f57e5f208ac_38", .criminal, "构成犯罪的"⟩
theorem rule_0f57e5f208ac_38 (x : Evidence) :
    review check_0f57e5f208ac_38 x = .criminal ↔ supported check_0f57e5f208ac_38 x :=
  supported_iff check_0f57e5f208ac_38 x
example : tests check_0f57e5f208ac_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第二十八条（节选）　对违反本条例的行为，法律、法规有规定的，从其规定。
法律法规转致
-/
def check_8b5312fe23c7_28 : Rule := ⟨"8b5312fe23c7_28", .regulations, "对违反本条例的行为，法律、法规有规定的"⟩
theorem rule_8b5312fe23c7_28 (x : Evidence) :
    review check_8b5312fe23c7_28 x = .follow ↔ supported check_8b5312fe23c7_28 x :=
  supported_iff check_8b5312fe23c7_28 x
example : tests check_8b5312fe23c7_28 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b5312fe23c7_31 : Rule := ⟨"8b5312fe23c7_31", .criminal, "构成犯罪的"⟩
theorem rule_8b5312fe23c7_31 (x : Evidence) :
    review check_8b5312fe23c7_31 x = .criminal ↔ supported check_8b5312fe23c7_31 x :=
  supported_iff check_8b5312fe23c7_31 x
example : tests check_8b5312fe23c7_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_915e26d67ffc_36 : Rule := ⟨"915e26d67ffc_36", .criminal, "构成犯罪的"⟩
theorem rule_915e26d67ffc_36 (x : Evidence) :
    review check_915e26d67ffc_36 x = .criminal ↔ supported check_915e26d67ffc_36 x :=
  supported_iff check_915e26d67ffc_36 x
example : tests check_915e26d67ffc_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
