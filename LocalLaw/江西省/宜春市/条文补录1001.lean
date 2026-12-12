import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a7d2d527fada_56 : Rule := ⟨"a7d2d527fada_56", .criminal, "构成犯罪的"⟩
theorem rule_a7d2d527fada_56 (x : Evidence) :
    review check_a7d2d527fada_56 x = .criminal ↔ supported check_a7d2d527fada_56 x :=
  supported_iff check_a7d2d527fada_56 x
example : tests check_a7d2d527fada_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
原文节选
第六十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a7d2d527fada_60 : Rule := ⟨"a7d2d527fada_60", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_a7d2d527fada_60 (x : Evidence) :
    review check_a7d2d527fada_60 x = .follow ↔ supported check_a7d2d527fada_60 x :=
  supported_iff check_a7d2d527fada_60 x
example : tests check_a7d2d527fada_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8c1344660cc4_23 : Rule := ⟨"8c1344660cc4_23", .criminal, "构成犯罪的"⟩
theorem rule_8c1344660cc4_23 (x : Evidence) :
    review check_8c1344660cc4_23 x = .criminal ↔ supported check_8c1344660cc4_23 x :=
  supported_iff check_8c1344660cc4_23 x
example : tests check_8c1344660cc4_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3ff1089132b_31 : Rule := ⟨"b3ff1089132b_31", .criminal, "构成犯罪的"⟩
theorem rule_b3ff1089132b_31 (x : Evidence) :
    review check_b3ff1089132b_31 x = .criminal ↔ supported check_b3ff1089132b_31 x :=
  supported_iff check_b3ff1089132b_31 x
example : tests check_b3ff1089132b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b3ff1089132b_32 : Rule := ⟨"b3ff1089132b_32", .criminal, "构成犯罪的"⟩
theorem rule_b3ff1089132b_32 (x : Evidence) :
    review check_b3ff1089132b_32 x = .criminal ↔ supported check_b3ff1089132b_32 x :=
  supported_iff check_b3ff1089132b_32 x
example : tests check_b3ff1089132b_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_55eb2ab81a46_46 : Rule := ⟨"55eb2ab81a46_46", .criminal, "构成犯罪的"⟩
theorem rule_55eb2ab81a46_46 (x : Evidence) :
    review check_55eb2ab81a46_46 x = .criminal ↔ supported check_55eb2ab81a46_46 x :=
  supported_iff check_55eb2ab81a46_46 x
example : tests check_55eb2ab81a46_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55eb2ab81a46_47 : Rule := ⟨"55eb2ab81a46_47", .criminal, "构成犯罪的"⟩
theorem rule_55eb2ab81a46_47 (x : Evidence) :
    review check_55eb2ab81a46_47 x = .criminal ↔ supported check_55eb2ab81a46_47 x :=
  supported_iff check_55eb2ab81a46_47 x
example : tests check_55eb2ab81a46_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
原文节选
第十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_480bd6c2e2fc_12 : Rule := ⟨"480bd6c2e2fc_12", .criminal, "构成犯罪的"⟩
theorem rule_480bd6c2e2fc_12 (x : Evidence) :
    review check_480bd6c2e2fc_12 x = .criminal ↔ supported check_480bd6c2e2fc_12 x :=
  supported_iff check_480bd6c2e2fc_12 x
example : tests check_480bd6c2e2fc_12 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d64c4002b64_33 : Rule := ⟨"5d64c4002b64_33", .criminal, "构成犯罪的"⟩
theorem rule_5d64c4002b64_33 (x : Evidence) :
    review check_5d64c4002b64_33 x = .criminal ↔ supported check_5d64c4002b64_33 x :=
  supported_iff check_5d64c4002b64_33 x
example : tests check_5d64c4002b64_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1657d9fc1d42_30 : Rule := ⟨"1657d9fc1d42_30", .criminal, "构成犯罪的"⟩
theorem rule_1657d9fc1d42_30 (x : Evidence) :
    review check_1657d9fc1d42_30 x = .criminal ↔ supported check_1657d9fc1d42_30 x :=
  supported_iff check_1657d9fc1d42_30 x
example : tests check_1657d9fc1d42_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f6cc3eec192_41 : Rule := ⟨"7f6cc3eec192_41", .criminal, "构成犯罪的"⟩
theorem rule_7f6cc3eec192_41 (x : Evidence) :
    review check_7f6cc3eec192_41 x = .criminal ↔ supported check_7f6cc3eec192_41 x :=
  supported_iff check_7f6cc3eec192_41 x
example : tests check_7f6cc3eec192_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7f6cc3eec192_46 : Rule := ⟨"7f6cc3eec192_46", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7f6cc3eec192_46 (x : Evidence) :
    review check_7f6cc3eec192_46 x = .follow ↔ supported check_7f6cc3eec192_46 x :=
  supported_iff check_7f6cc3eec192_46 x
example : tests check_7f6cc3eec192_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
