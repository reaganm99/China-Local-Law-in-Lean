import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0262f14c67f1_40 : Rule := ⟨"0262f14c67f1_40", .criminal, "构成犯罪的"⟩
theorem rule_0262f14c67f1_40 (x : Evidence) :
    review check_0262f14c67f1_40 x = .criminal ↔ supported check_0262f14c67f1_40 x :=
  supported_iff check_0262f14c67f1_40 x
example : tests check_0262f14c67f1_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dc1ad2a1490_50 : Rule := ⟨"9dc1ad2a1490_50", .criminal, "构成犯罪的"⟩
theorem rule_9dc1ad2a1490_50 (x : Evidence) :
    review check_9dc1ad2a1490_50 x = .criminal ↔ supported check_9dc1ad2a1490_50 x :=
  supported_iff check_9dc1ad2a1490_50 x
example : tests check_9dc1ad2a1490_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a31c16b0e0b_59 : Rule := ⟨"2a31c16b0e0b_59", .criminal, "构成犯罪的"⟩
theorem rule_2a31c16b0e0b_59 (x : Evidence) :
    review check_2a31c16b0e0b_59 x = .criminal ↔ supported check_2a31c16b0e0b_59 x :=
  supported_iff check_2a31c16b0e0b_59 x
example : tests check_2a31c16b0e0b_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4a65dce4aa6_47 : Rule := ⟨"d4a65dce4aa6_47", .criminal, "构成犯罪的"⟩
theorem rule_d4a65dce4aa6_47 (x : Evidence) :
    review check_d4a65dce4aa6_47 x = .criminal ↔ supported check_d4a65dce4aa6_47 x :=
  supported_iff check_d4a65dce4aa6_47 x
example : tests check_d4a65dce4aa6_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4a65dce4aa6_48 : Rule := ⟨"d4a65dce4aa6_48", .criminal, "构成犯罪的"⟩
theorem rule_d4a65dce4aa6_48 (x : Evidence) :
    review check_d4a65dce4aa6_48 x = .criminal ↔ supported check_d4a65dce4aa6_48 x :=
  supported_iff check_d4a65dce4aa6_48 x
example : tests check_d4a65dce4aa6_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_44829883b391_66 : Rule := ⟨"44829883b391_66", .criminal, "构成犯罪的"⟩
theorem rule_44829883b391_66 (x : Evidence) :
    review check_44829883b391_66 x = .criminal ↔ supported check_44829883b391_66 x :=
  supported_iff check_44829883b391_66 x
example : tests check_44829883b391_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0ec535b201b_30 : Rule := ⟨"f0ec535b201b_30", .criminal, "构成犯罪的"⟩
theorem rule_f0ec535b201b_30 (x : Evidence) :
    review check_f0ec535b201b_30 x = .criminal ↔ supported check_f0ec535b201b_30 x :=
  supported_iff check_f0ec535b201b_30 x
example : tests check_f0ec535b201b_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4f8107887d8_50 : Rule := ⟨"c4f8107887d8_50", .criminal, "构成犯罪的"⟩
theorem rule_c4f8107887d8_50 (x : Evidence) :
    review check_c4f8107887d8_50 x = .criminal ↔ supported check_c4f8107887d8_50 x :=
  supported_iff check_c4f8107887d8_50 x
example : tests check_c4f8107887d8_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3ddab4cf500_47 : Rule := ⟨"f3ddab4cf500_47", .criminal, "构成犯罪的"⟩
theorem rule_f3ddab4cf500_47 (x : Evidence) :
    review check_f3ddab4cf500_47 x = .criminal ↔ supported check_f3ddab4cf500_47 x :=
  supported_iff check_f3ddab4cf500_47 x
example : tests check_f3ddab4cf500_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c8d1b7493e21_36 : Rule := ⟨"c8d1b7493e21_36", .criminal, "构成犯罪的"⟩
theorem rule_c8d1b7493e21_36 (x : Evidence) :
    review check_c8d1b7493e21_36 x = .criminal ↔ supported check_c8d1b7493e21_36 x :=
  supported_iff check_c8d1b7493e21_36 x
example : tests check_c8d1b7493e21_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8d1b7493e21_37 : Rule := ⟨"c8d1b7493e21_37", .criminal, "构成犯罪的"⟩
theorem rule_c8d1b7493e21_37 (x : Evidence) :
    review check_c8d1b7493e21_37 x = .criminal ↔ supported check_c8d1b7493e21_37 x :=
  supported_iff check_c8d1b7493e21_37 x
example : tests check_c8d1b7493e21_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_510a1c28f8af_43 : Rule := ⟨"510a1c28f8af_43", .criminal, "构成犯罪的"⟩
theorem rule_510a1c28f8af_43 (x : Evidence) :
    review check_510a1c28f8af_43 x = .criminal ↔ supported check_510a1c28f8af_43 x :=
  supported_iff check_510a1c28f8af_43 x
example : tests check_510a1c28f8af_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d76088cec0c_41 : Rule := ⟨"2d76088cec0c_41", .criminal, "构成犯罪的"⟩
theorem rule_2d76088cec0c_41 (x : Evidence) :
    review check_2d76088cec0c_41 x = .criminal ↔ supported check_2d76088cec0c_41 x :=
  supported_iff check_2d76088cec0c_41 x
example : tests check_2d76088cec0c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
