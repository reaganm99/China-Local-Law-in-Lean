import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc288d5eb02b_40 : Rule := ⟨"dc288d5eb02b_40", .criminal, "构成犯罪的"⟩
theorem rule_dc288d5eb02b_40 (x : Evidence) :
    review check_dc288d5eb02b_40 x = .criminal ↔ supported check_dc288d5eb02b_40 x :=
  supported_iff check_dc288d5eb02b_40 x
example : tests check_dc288d5eb02b_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第五十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2af68e9d832a_54 : Rule := ⟨"2af68e9d832a_54", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2af68e9d832a_54 (x : Evidence) :
    review check_2af68e9d832a_54 x = .follow ↔ supported check_2af68e9d832a_54 x :=
  supported_iff check_2af68e9d832a_54 x
example : tests check_2af68e9d832a_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第五十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b5ae21e98051_52 : Rule := ⟨"b5ae21e98051_52", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b5ae21e98051_52 (x : Evidence) :
    review check_b5ae21e98051_52 x = .follow ↔ supported check_b5ae21e98051_52 x :=
  supported_iff check_b5ae21e98051_52 x
example : tests check_b5ae21e98051_52 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b5ae21e98051_54 : Rule := ⟨"b5ae21e98051_54", .criminal, "构成犯罪的"⟩
theorem rule_b5ae21e98051_54 (x : Evidence) :
    review check_b5ae21e98051_54 x = .criminal ↔ supported check_b5ae21e98051_54 x :=
  supported_iff check_b5ae21e98051_54 x
example : tests check_b5ae21e98051_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0b0128ef2a8e_51 : Rule := ⟨"0b0128ef2a8e_51", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0b0128ef2a8e_51 (x : Evidence) :
    review check_0b0128ef2a8e_51 x = .follow ↔ supported check_0b0128ef2a8e_51 x :=
  supported_iff check_0b0128ef2a8e_51 x
example : tests check_0b0128ef2a8e_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b0128ef2a8e_52 : Rule := ⟨"0b0128ef2a8e_52", .criminal, "构成犯罪的"⟩
theorem rule_0b0128ef2a8e_52 (x : Evidence) :
    review check_0b0128ef2a8e_52 x = .criminal ↔ supported check_0b0128ef2a8e_52 x :=
  supported_iff check_0b0128ef2a8e_52 x
example : tests check_0b0128ef2a8e_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b0128ef2a8e_53 : Rule := ⟨"0b0128ef2a8e_53", .criminal, "构成犯罪的"⟩
theorem rule_0b0128ef2a8e_53 (x : Evidence) :
    review check_0b0128ef2a8e_53 x = .criminal ↔ supported check_0b0128ef2a8e_53 x :=
  supported_iff check_0b0128ef2a8e_53 x
example : tests check_0b0128ef2a8e_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第四十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3024b1473153_44 : Rule := ⟨"3024b1473153_44", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3024b1473153_44 (x : Evidence) :
    review check_3024b1473153_44 x = .follow ↔ supported check_3024b1473153_44 x :=
  supported_iff check_3024b1473153_44 x
example : tests check_3024b1473153_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3024b1473153_45 : Rule := ⟨"3024b1473153_45", .criminal, "构成犯罪的"⟩
theorem rule_3024b1473153_45 (x : Evidence) :
    review check_3024b1473153_45 x = .criminal ↔ supported check_3024b1473153_45 x :=
  supported_iff check_3024b1473153_45 x
example : tests check_3024b1473153_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1aff33edb91e_37 : Rule := ⟨"1aff33edb91e_37", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_1aff33edb91e_37 (x : Evidence) :
    review check_1aff33edb91e_37 x = .follow ↔ supported check_1aff33edb91e_37 x :=
  supported_iff check_1aff33edb91e_37 x
example : tests check_1aff33edb91e_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ce0b4a0c23b1_55 : Rule := ⟨"ce0b4a0c23b1_55", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_ce0b4a0c23b1_55 (x : Evidence) :
    review check_ce0b4a0c23b1_55 x = .follow ↔ supported check_ce0b4a0c23b1_55 x :=
  supported_iff check_ce0b4a0c23b1_55 x
example : tests check_ce0b4a0c23b1_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ce0b4a0c23b1_67 : Rule := ⟨"ce0b4a0c23b1_67", .criminal, "构成犯罪的"⟩
theorem rule_ce0b4a0c23b1_67 (x : Evidence) :
    review check_ce0b4a0c23b1_67 x = .criminal ↔ supported check_ce0b4a0c23b1_67 x :=
  supported_iff check_ce0b4a0c23b1_67 x
example : tests check_ce0b4a0c23b1_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39f3af7ad3ce_34 : Rule := ⟨"39f3af7ad3ce_34", .criminal, "构成犯罪的"⟩
theorem rule_39f3af7ad3ce_34 (x : Evidence) :
    review check_39f3af7ad3ce_34 x = .criminal ↔ supported check_39f3af7ad3ce_34 x :=
  supported_iff check_39f3af7ad3ce_34 x
example : tests check_39f3af7ad3ce_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第三十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_499aab650e6e_35 : Rule := ⟨"499aab650e6e_35", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_499aab650e6e_35 (x : Evidence) :
    review check_499aab650e6e_35 x = .follow ↔ supported check_499aab650e6e_35 x :=
  supported_iff check_499aab650e6e_35 x
example : tests check_499aab650e6e_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3db6795d574_47 : Rule := ⟨"a3db6795d574_47", .criminal, "构成犯罪的"⟩
theorem rule_a3db6795d574_47 (x : Evidence) :
    review check_a3db6795d574_47 x = .criminal ↔ supported check_a3db6795d574_47 x :=
  supported_iff check_a3db6795d574_47 x
example : tests check_a3db6795d574_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4bf616964bd_18 : Rule := ⟨"c4bf616964bd_18", .criminal, "构成犯罪的"⟩
theorem rule_c4bf616964bd_18 (x : Evidence) :
    review check_c4bf616964bd_18 x = .criminal ↔ supported check_c4bf616964bd_18 x :=
  supported_iff check_c4bf616964bd_18 x
example : tests check_c4bf616964bd_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08410f08905bc
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c4bf616964bd_19 : Rule := ⟨"c4bf616964bd_19", .criminal, "构成犯罪的"⟩
theorem rule_c4bf616964bd_19 (x : Evidence) :
    review check_c4bf616964bd_19 x = .criminal ↔ supported check_c4bf616964bd_19 x :=
  supported_iff check_c4bf616964bd_19 x
example : tests check_c4bf616964bd_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e4888f7058ec_14 : Rule := ⟨"e4888f7058ec_14", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e4888f7058ec_14 (x : Evidence) :
    review check_e4888f7058ec_14 x = .follow ↔ supported check_e4888f7058ec_14 x :=
  supported_iff check_e4888f7058ec_14 x
example : tests check_e4888f7058ec_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第四十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6d630212b1b1_49 : Rule := ⟨"6d630212b1b1_49", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_6d630212b1b1_49 (x : Evidence) :
    review check_6d630212b1b1_49 x = .follow ↔ supported check_6d630212b1b1_49 x :=
  supported_iff check_6d630212b1b1_49 x
example : tests check_6d630212b1b1_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d630212b1b1_51 : Rule := ⟨"6d630212b1b1_51", .criminal, "构成犯罪的"⟩
theorem rule_6d630212b1b1_51 (x : Evidence) :
    review check_6d630212b1b1_51 x = .criminal ↔ supported check_6d630212b1b1_51 x :=
  supported_iff check_6d630212b1b1_51 x
example : tests check_6d630212b1b1_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84f95c50e780_57 : Rule := ⟨"84f95c50e780_57", .criminal, "构成犯罪的"⟩
theorem rule_84f95c50e780_57 (x : Evidence) :
    review check_84f95c50e780_57 x = .criminal ↔ supported check_84f95c50e780_57 x :=
  supported_iff check_84f95c50e780_57 x
example : tests check_84f95c50e780_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c4a38278fade_14 : Rule := ⟨"c4a38278fade_14", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c4a38278fade_14 (x : Evidence) :
    review check_c4a38278fade_14 x = .follow ↔ supported check_c4a38278fade_14 x :=
  supported_iff check_c4a38278fade_14 x
example : tests check_c4a38278fade_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第五十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_512384e65fdf_50 : Rule := ⟨"512384e65fdf_50", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_512384e65fdf_50 (x : Evidence) :
    review check_512384e65fdf_50 x = .follow ↔ supported check_512384e65fdf_50 x :=
  supported_iff check_512384e65fdf_50 x
example : tests check_512384e65fdf_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_512384e65fdf_58 : Rule := ⟨"512384e65fdf_58", .criminal, "构成犯罪的"⟩
theorem rule_512384e65fdf_58 (x : Evidence) :
    review check_512384e65fdf_58 x = .criminal ↔ supported check_512384e65fdf_58 x :=
  supported_iff check_512384e65fdf_58 x
example : tests check_512384e65fdf_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_512384e65fdf_59 : Rule := ⟨"512384e65fdf_59", .criminal, "构成犯罪的"⟩
theorem rule_512384e65fdf_59 (x : Evidence) :
    review check_512384e65fdf_59 x = .criminal ↔ supported check_512384e65fdf_59 x :=
  supported_iff check_512384e65fdf_59 x
example : tests check_512384e65fdf_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
