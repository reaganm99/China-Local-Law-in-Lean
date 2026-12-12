import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b2b686147cd_41 : Rule := ⟨"3b2b686147cd_41", .criminal, "构成犯罪的"⟩
theorem rule_3b2b686147cd_41 (x : Evidence) :
    review check_3b2b686147cd_41 x = .criminal ↔ supported check_3b2b686147cd_41 x :=
  supported_iff check_3b2b686147cd_41 x
example : tests check_3b2b686147cd_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9a97b3fe4cc8_60 : Rule := ⟨"9a97b3fe4cc8_60", .criminal, "构成犯罪的"⟩
theorem rule_9a97b3fe4cc8_60 (x : Evidence) :
    review check_9a97b3fe4cc8_60 x = .criminal ↔ supported check_9a97b3fe4cc8_60 x :=
  supported_iff check_9a97b3fe4cc8_60 x
example : tests check_9a97b3fe4cc8_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定；
法律行政法规转致
-/
def check_3795c534d58a_46 : Rule := ⟨"3795c534d58a_46", .administrative, "违反本条例规定的行为，法律、行政法规已有规定的"⟩
theorem rule_3795c534d58a_46 (x : Evidence) :
    review check_3795c534d58a_46 x = .follow ↔ supported check_3795c534d58a_46 x :=
  supported_iff check_3795c534d58a_46 x
example : tests check_3795c534d58a_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3795c534d58a_48 : Rule := ⟨"3795c534d58a_48", .criminal, "构成犯罪的"⟩
theorem rule_3795c534d58a_48 (x : Evidence) :
    review check_3795c534d58a_48 x = .criminal ↔ supported check_3795c534d58a_48 x :=
  supported_iff check_3795c534d58a_48 x
example : tests check_3795c534d58a_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc3d8a37042e_25 : Rule := ⟨"bc3d8a37042e_25", .criminal, "构成犯罪的"⟩
theorem rule_bc3d8a37042e_25 (x : Evidence) :
    review check_bc3d8a37042e_25 x = .criminal ↔ supported check_bc3d8a37042e_25 x :=
  supported_iff check_bc3d8a37042e_25 x
example : tests check_bc3d8a37042e_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc3d8a37042e_26 : Rule := ⟨"bc3d8a37042e_26", .criminal, "构成犯罪的"⟩
theorem rule_bc3d8a37042e_26 (x : Evidence) :
    review check_bc3d8a37042e_26 x = .criminal ↔ supported check_bc3d8a37042e_26 x :=
  supported_iff check_bc3d8a37042e_26 x
example : tests check_bc3d8a37042e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65e3201e740e_39 : Rule := ⟨"65e3201e740e_39", .criminal, "构成犯罪的"⟩
theorem rule_65e3201e740e_39 (x : Evidence) :
    review check_65e3201e740e_39 x = .criminal ↔ supported check_65e3201e740e_39 x :=
  supported_iff check_65e3201e740e_39 x
example : tests check_65e3201e740e_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0188ff8101d_52 : Rule := ⟨"a0188ff8101d_52", .criminal, "构成犯罪的"⟩
theorem rule_a0188ff8101d_52 (x : Evidence) :
    review check_a0188ff8101d_52 x = .criminal ↔ supported check_a0188ff8101d_52 x :=
  supported_iff check_a0188ff8101d_52 x
example : tests check_a0188ff8101d_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2306ce51d710_38 : Rule := ⟨"2306ce51d710_38", .criminal, "构成犯罪的"⟩
theorem rule_2306ce51d710_38 (x : Evidence) :
    review check_2306ce51d710_38 x = .criminal ↔ supported check_2306ce51d710_38 x :=
  supported_iff check_2306ce51d710_38 x
example : tests check_2306ce51d710_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3e5067337c17_43 : Rule := ⟨"3e5067337c17_43", .criminal, "构成犯罪的"⟩
theorem rule_3e5067337c17_43 (x : Evidence) :
    review check_3e5067337c17_43 x = .criminal ↔ supported check_3e5067337c17_43 x :=
  supported_iff check_3e5067337c17_43 x
example : tests check_3e5067337c17_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80cb2a349fed_55 : Rule := ⟨"80cb2a349fed_55", .criminal, "构成犯罪的"⟩
theorem rule_80cb2a349fed_55 (x : Evidence) :
    review check_80cb2a349fed_55 x = .criminal ↔ supported check_80cb2a349fed_55 x :=
  supported_iff check_80cb2a349fed_55 x
example : tests check_80cb2a349fed_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1a6e6038a7bd_40 : Rule := ⟨"1a6e6038a7bd_40", .criminal, "构成犯罪的"⟩
theorem rule_1a6e6038a7bd_40 (x : Evidence) :
    review check_1a6e6038a7bd_40 x = .criminal ↔ supported check_1a6e6038a7bd_40 x :=
  supported_iff check_1a6e6038a7bd_40 x
example : tests check_1a6e6038a7bd_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_6ce655c35f24_40 : Rule := ⟨"6ce655c35f24_40", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_6ce655c35f24_40 (x : Evidence) :
    review check_6ce655c35f24_40 x = .follow ↔ supported check_6ce655c35f24_40 x :=
  supported_iff check_6ce655c35f24_40 x
example : tests check_6ce655c35f24_40 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b77d9107148_38 : Rule := ⟨"1b77d9107148_38", .criminal, "构成犯罪的"⟩
theorem rule_1b77d9107148_38 (x : Evidence) :
    review check_1b77d9107148_38 x = .criminal ↔ supported check_1b77d9107148_38 x :=
  supported_iff check_1b77d9107148_38 x
example : tests check_1b77d9107148_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b22b1f1488f_63 : Rule := ⟨"9b22b1f1488f_63", .criminal, "构成犯罪的"⟩
theorem rule_9b22b1f1488f_63 (x : Evidence) :
    review check_9b22b1f1488f_63 x = .criminal ↔ supported check_9b22b1f1488f_63 x :=
  supported_iff check_9b22b1f1488f_63 x
example : tests check_9b22b1f1488f_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_861079669184_59 : Rule := ⟨"861079669184_59", .criminal, "构成犯罪的"⟩
theorem rule_861079669184_59 (x : Evidence) :
    review check_861079669184_59 x = .criminal ↔ supported check_861079669184_59 x :=
  supported_iff check_861079669184_59 x
example : tests check_861079669184_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第九十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aabc3adf7d85_90 : Rule := ⟨"aabc3adf7d85_90", .criminal, "构成犯罪的"⟩
theorem rule_aabc3adf7d85_90 (x : Evidence) :
    review check_aabc3adf7d85_90 x = .criminal ↔ supported check_aabc3adf7d85_90 x :=
  supported_iff check_aabc3adf7d85_90 x
example : tests check_aabc3adf7d85_90 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7cffcf441d6c_31 : Rule := ⟨"7cffcf441d6c_31", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7cffcf441d6c_31 (x : Evidence) :
    review check_7cffcf441d6c_31 x = .follow ↔ supported check_7cffcf441d6c_31 x :=
  supported_iff check_7cffcf441d6c_31 x
example : tests check_7cffcf441d6c_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《上海市鼓励引进技术的吸收与创新规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bad911afd
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7d5c65f8696_24 : Rule := ⟨"c7d5c65f8696_24", .criminal, "构成犯罪的"⟩
theorem rule_c7d5c65f8696_24 (x : Evidence) :
    review check_c7d5c65f8696_24 x = .criminal ↔ supported check_c7d5c65f8696_24 x :=
  supported_iff check_c7d5c65f8696_24 x
example : tests check_c7d5c65f8696_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
