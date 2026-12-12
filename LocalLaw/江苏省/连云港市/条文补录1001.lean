import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_8bf48785989b_49 : Rule := ⟨"8bf48785989b_49", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_8bf48785989b_49 (x : Evidence) :
    review check_8bf48785989b_49 x = .follow ↔ supported check_8bf48785989b_49 x :=
  supported_iff check_8bf48785989b_49 x
example : tests check_8bf48785989b_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bf48785989b_50 : Rule := ⟨"8bf48785989b_50", .criminal, "构成犯罪的"⟩
theorem rule_8bf48785989b_50 (x : Evidence) :
    review check_8bf48785989b_50 x = .criminal ↔ supported check_8bf48785989b_50 x :=
  supported_iff check_8bf48785989b_50 x
example : tests check_8bf48785989b_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bf48785989b_53 : Rule := ⟨"8bf48785989b_53", .criminal, "构成犯罪的"⟩
theorem rule_8bf48785989b_53 (x : Evidence) :
    review check_8bf48785989b_53 x = .criminal ↔ supported check_8bf48785989b_53 x :=
  supported_iff check_8bf48785989b_53 x
example : tests check_8bf48785989b_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee3cb8939a94_56 : Rule := ⟨"ee3cb8939a94_56", .criminal, "构成犯罪的"⟩
theorem rule_ee3cb8939a94_56 (x : Evidence) :
    review check_ee3cb8939a94_56 x = .criminal ↔ supported check_ee3cb8939a94_56 x :=
  supported_iff check_ee3cb8939a94_56 x
example : tests check_ee3cb8939a94_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_16c8fa65eeb1_34 : Rule := ⟨"16c8fa65eeb1_34", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_16c8fa65eeb1_34 (x : Evidence) :
    review check_16c8fa65eeb1_34 x = .follow ↔ supported check_16c8fa65eeb1_34 x :=
  supported_iff check_16c8fa65eeb1_34 x
example : tests check_16c8fa65eeb1_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16c8fa65eeb1_45 : Rule := ⟨"16c8fa65eeb1_45", .criminal, "构成犯罪的"⟩
theorem rule_16c8fa65eeb1_45 (x : Evidence) :
    review check_16c8fa65eeb1_45 x = .criminal ↔ supported check_16c8fa65eeb1_45 x :=
  supported_iff check_16c8fa65eeb1_45 x
example : tests check_16c8fa65eeb1_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa42ff21b7f9_60 : Rule := ⟨"fa42ff21b7f9_60", .criminal, "构成犯罪的"⟩
theorem rule_fa42ff21b7f9_60 (x : Evidence) :
    review check_fa42ff21b7f9_60 x = .criminal ↔ supported check_fa42ff21b7f9_60 x :=
  supported_iff check_fa42ff21b7f9_60 x
example : tests check_fa42ff21b7f9_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第二十六条（节选）　对违反本条例规定的行为，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_066b49700ce5_26 : Rule := ⟨"066b49700ce5_26", .regulations, "对违反本条例规定的行为，法律、法规另有处罚规定的"⟩
theorem rule_066b49700ce5_26 (x : Evidence) :
    review check_066b49700ce5_26 x = .follow ↔ supported check_066b49700ce5_26 x :=
  supported_iff check_066b49700ce5_26 x
example : tests check_066b49700ce5_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_066b49700ce5_29 : Rule := ⟨"066b49700ce5_29", .criminal, "构成犯罪的"⟩
theorem rule_066b49700ce5_29 (x : Evidence) :
    review check_066b49700ce5_29 x = .criminal ↔ supported check_066b49700ce5_29 x :=
  supported_iff check_066b49700ce5_29 x
example : tests check_066b49700ce5_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0159163edfa0_45 : Rule := ⟨"0159163edfa0_45", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0159163edfa0_45 (x : Evidence) :
    review check_0159163edfa0_45 x = .follow ↔ supported check_0159163edfa0_45 x :=
  supported_iff check_0159163edfa0_45 x
example : tests check_0159163edfa0_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0159163edfa0_49 : Rule := ⟨"0159163edfa0_49", .criminal, "构成犯罪的"⟩
theorem rule_0159163edfa0_49 (x : Evidence) :
    review check_0159163edfa0_49 x = .criminal ↔ supported check_0159163edfa0_49 x :=
  supported_iff check_0159163edfa0_49 x
example : tests check_0159163edfa0_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0159163edfa0_50 : Rule := ⟨"0159163edfa0_50", .criminal, "构成犯罪的"⟩
theorem rule_0159163edfa0_50 (x : Evidence) :
    review check_0159163edfa0_50 x = .criminal ↔ supported check_0159163edfa0_50 x :=
  supported_iff check_0159163edfa0_50 x
example : tests check_0159163edfa0_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f27d0c44ca15_40 : Rule := ⟨"f27d0c44ca15_40", .criminal, "构成犯罪的"⟩
theorem rule_f27d0c44ca15_40 (x : Evidence) :
    review check_f27d0c44ca15_40 x = .criminal ↔ supported check_f27d0c44ca15_40 x :=
  supported_iff check_f27d0c44ca15_40 x
example : tests check_f27d0c44ca15_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f27d0c44ca15_41 : Rule := ⟨"f27d0c44ca15_41", .criminal, "构成犯罪的"⟩
theorem rule_f27d0c44ca15_41 (x : Evidence) :
    review check_f27d0c44ca15_41 x = .criminal ↔ supported check_f27d0c44ca15_41 x :=
  supported_iff check_f27d0c44ca15_41 x
example : tests check_f27d0c44ca15_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1f5b34e1be37_50 : Rule := ⟨"1f5b34e1be37_50", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1f5b34e1be37_50 (x : Evidence) :
    review check_1f5b34e1be37_50 x = .follow ↔ supported check_1f5b34e1be37_50 x :=
  supported_iff check_1f5b34e1be37_50 x
example : tests check_1f5b34e1be37_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7040f54ed273_42 : Rule := ⟨"7040f54ed273_42", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7040f54ed273_42 (x : Evidence) :
    review check_7040f54ed273_42 x = .follow ↔ supported check_7040f54ed273_42 x :=
  supported_iff check_7040f54ed273_42 x
example : tests check_7040f54ed273_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7040f54ed273_45 : Rule := ⟨"7040f54ed273_45", .criminal, "构成犯罪的"⟩
theorem rule_7040f54ed273_45 (x : Evidence) :
    review check_7040f54ed273_45 x = .criminal ↔ supported check_7040f54ed273_45 x :=
  supported_iff check_7040f54ed273_45 x
example : tests check_7040f54ed273_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市海岛保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6cff3ba4926c_29 : Rule := ⟨"6cff3ba4926c_29", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6cff3ba4926c_29 (x : Evidence) :
    review check_6cff3ba4926c_29 x = .follow ↔ supported check_6cff3ba4926c_29 x :=
  supported_iff check_6cff3ba4926c_29 x
example : tests check_6cff3ba4926c_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6b684cc7f61_34 : Rule := ⟨"a6b684cc7f61_34", .criminal, "构成犯罪的"⟩
theorem rule_a6b684cc7f61_34 (x : Evidence) :
    review check_a6b684cc7f61_34 x = .criminal ↔ supported check_a6b684cc7f61_34 x :=
  supported_iff check_a6b684cc7f61_34 x
example : tests check_a6b684cc7f61_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e341f0e8bb79_42 : Rule := ⟨"e341f0e8bb79_42", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e341f0e8bb79_42 (x : Evidence) :
    review check_e341f0e8bb79_42 x = .follow ↔ supported check_e341f0e8bb79_42 x :=
  supported_iff check_e341f0e8bb79_42 x
example : tests check_e341f0e8bb79_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e341f0e8bb79_45 : Rule := ⟨"e341f0e8bb79_45", .criminal, "构成犯罪的"⟩
theorem rule_e341f0e8bb79_45 (x : Evidence) :
    review check_e341f0e8bb79_45 x = .criminal ↔ supported check_e341f0e8bb79_45 x :=
  supported_iff check_e341f0e8bb79_45 x
example : tests check_e341f0e8bb79_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d34e704fd617_43 : Rule := ⟨"d34e704fd617_43", .criminal, "构成犯罪的"⟩
theorem rule_d34e704fd617_43 (x : Evidence) :
    review check_d34e704fd617_43 x = .criminal ↔ supported check_d34e704fd617_43 x :=
  supported_iff check_d34e704fd617_43 x
example : tests check_d34e704fd617_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第三十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2a7c3c549887_34 : Rule := ⟨"2a7c3c549887_34", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2a7c3c549887_34 (x : Evidence) :
    review check_2a7c3c549887_34 x = .follow ↔ supported check_2a7c3c549887_34 x :=
  supported_iff check_2a7c3c549887_34 x
example : tests check_2a7c3c549887_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2a7c3c549887_38 : Rule := ⟨"2a7c3c549887_38", .criminal, "构成犯罪的"⟩
theorem rule_2a7c3c549887_38 (x : Evidence) :
    review check_2a7c3c549887_38 x = .criminal ↔ supported check_2a7c3c549887_38 x :=
  supported_iff check_2a7c3c549887_38 x
example : tests check_2a7c3c549887_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_27144837d422_39 : Rule := ⟨"27144837d422_39", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_27144837d422_39 (x : Evidence) :
    review check_27144837d422_39 x = .follow ↔ supported check_27144837d422_39 x :=
  supported_iff check_27144837d422_39 x
example : tests check_27144837d422_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27144837d422_42 : Rule := ⟨"27144837d422_42", .criminal, "构成犯罪的"⟩
theorem rule_27144837d422_42 (x : Evidence) :
    review check_27144837d422_42 x = .criminal ↔ supported check_27144837d422_42 x :=
  supported_iff check_27144837d422_42 x
example : tests check_27144837d422_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_27f5de6fba15_35 : Rule := ⟨"27f5de6fba15_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_27f5de6fba15_35 (x : Evidence) :
    review check_27f5de6fba15_35 x = .follow ↔ supported check_27f5de6fba15_35 x :=
  supported_iff check_27f5de6fba15_35 x
example : tests check_27f5de6fba15_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27f5de6fba15_42 : Rule := ⟨"27f5de6fba15_42", .criminal, "构成犯罪的"⟩
theorem rule_27f5de6fba15_42 (x : Evidence) :
    review check_27f5de6fba15_42 x = .criminal ↔ supported check_27f5de6fba15_42 x :=
  supported_iff check_27f5de6fba15_42 x
example : tests check_27f5de6fba15_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6a915530506b_45 : Rule := ⟨"6a915530506b_45", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6a915530506b_45 (x : Evidence) :
    review check_6a915530506b_45 x = .follow ↔ supported check_6a915530506b_45 x :=
  supported_iff check_6a915530506b_45 x
example : tests check_6a915530506b_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a915530506b_46 : Rule := ⟨"6a915530506b_46", .criminal, "构成犯罪的"⟩
theorem rule_6a915530506b_46 (x : Evidence) :
    review check_6a915530506b_46 x = .criminal ↔ supported check_6a915530506b_46 x :=
  supported_iff check_6a915530506b_46 x
example : tests check_6a915530506b_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d82ef973d90_24 : Rule := ⟨"8d82ef973d90_24", .criminal, "构成犯罪的"⟩
theorem rule_8d82ef973d90_24 (x : Evidence) :
    review check_8d82ef973d90_24 x = .criminal ↔ supported check_8d82ef973d90_24 x :=
  supported_iff check_8d82ef973d90_24 x
example : tests check_8d82ef973d90_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第四十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_52b7c05a78a8_44 : Rule := ⟨"52b7c05a78a8_44", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_52b7c05a78a8_44 (x : Evidence) :
    review check_52b7c05a78a8_44 x = .follow ↔ supported check_52b7c05a78a8_44 x :=
  supported_iff check_52b7c05a78a8_44 x
example : tests check_52b7c05a78a8_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52b7c05a78a8_52 : Rule := ⟨"52b7c05a78a8_52", .criminal, "构成犯罪的"⟩
theorem rule_52b7c05a78a8_52 (x : Evidence) :
    review check_52b7c05a78a8_52 x = .criminal ↔ supported check_52b7c05a78a8_52 x :=
  supported_iff check_52b7c05a78a8_52 x
example : tests check_52b7c05a78a8_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
