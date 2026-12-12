import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_13fe8609b061_27 : Rule := ⟨"13fe8609b061_27", .criminal, "构成犯罪的"⟩
theorem rule_13fe8609b061_27 (x : Evidence) :
    review check_13fe8609b061_27 x = .criminal ↔ supported check_13fe8609b061_27 x :=
  supported_iff check_13fe8609b061_27 x
example : tests check_13fe8609b061_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94c101192deb_25 : Rule := ⟨"94c101192deb_25", .criminal, "构成犯罪的"⟩
theorem rule_94c101192deb_25 (x : Evidence) :
    review check_94c101192deb_25 x = .criminal ↔ supported check_94c101192deb_25 x :=
  supported_iff check_94c101192deb_25 x
example : tests check_94c101192deb_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b221d147d5a_20 : Rule := ⟨"2b221d147d5a_20", .criminal, "构成犯罪的"⟩
theorem rule_2b221d147d5a_20 (x : Evidence) :
    review check_2b221d147d5a_20 x = .criminal ↔ supported check_2b221d147d5a_20 x :=
  supported_iff check_2b221d147d5a_20 x
example : tests check_2b221d147d5a_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b221d147d5a_24 : Rule := ⟨"2b221d147d5a_24", .criminal, "构成犯罪的"⟩
theorem rule_2b221d147d5a_24 (x : Evidence) :
    review check_2b221d147d5a_24 x = .criminal ↔ supported check_2b221d147d5a_24 x :=
  supported_iff check_2b221d147d5a_24 x
example : tests check_2b221d147d5a_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f52d7f10f5c5_30 : Rule := ⟨"f52d7f10f5c5_30", .criminal, "构成犯罪的"⟩
theorem rule_f52d7f10f5c5_30 (x : Evidence) :
    review check_f52d7f10f5c5_30 x = .criminal ↔ supported check_f52d7f10f5c5_30 x :=
  supported_iff check_f52d7f10f5c5_30 x
example : tests check_f52d7f10f5c5_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba7d9dd75abb_34 : Rule := ⟨"ba7d9dd75abb_34", .criminal, "构成犯罪的"⟩
theorem rule_ba7d9dd75abb_34 (x : Evidence) :
    review check_ba7d9dd75abb_34 x = .criminal ↔ supported check_ba7d9dd75abb_34 x :=
  supported_iff check_ba7d9dd75abb_34 x
example : tests check_ba7d9dd75abb_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fbce7f0e6a3a_15 : Rule := ⟨"fbce7f0e6a3a_15", .criminal, "构成犯罪的"⟩
theorem rule_fbce7f0e6a3a_15 (x : Evidence) :
    review check_fbce7f0e6a3a_15 x = .criminal ↔ supported check_fbce7f0e6a3a_15 x :=
  supported_iff check_fbce7f0e6a3a_15 x
example : tests check_fbce7f0e6a3a_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_fbce7f0e6a3a_16 : Rule := ⟨"fbce7f0e6a3a_16", .judicial, "构成犯罪的"⟩
theorem rule_fbce7f0e6a3a_16 (x : Evidence) :
    review check_fbce7f0e6a3a_16 x = .judicial ↔ supported check_fbce7f0e6a3a_16 x :=
  supported_iff check_fbce7f0e6a3a_16 x
example : tests check_fbce7f0e6a3a_16 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十六条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ab2ca66d99b5_56 : Rule := ⟨"ab2ca66d99b5_56", .judicial, "构成犯罪的"⟩
theorem rule_ab2ca66d99b5_56 (x : Evidence) :
    review check_ab2ca66d99b5_56 x = .judicial ↔ supported check_ab2ca66d99b5_56 x :=
  supported_iff check_ab2ca66d99b5_56 x
example : tests check_ab2ca66d99b5_56 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ab2ca66d99b5_57 : Rule := ⟨"ab2ca66d99b5_57", .judicial, "构成犯罪的"⟩
theorem rule_ab2ca66d99b5_57 (x : Evidence) :
    review check_ab2ca66d99b5_57 x = .judicial ↔ supported check_ab2ca66d99b5_57 x :=
  supported_iff check_ab2ca66d99b5_57 x
example : tests check_ab2ca66d99b5_57 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48e1b85af5a7_52 : Rule := ⟨"48e1b85af5a7_52", .criminal, "构成犯罪的"⟩
theorem rule_48e1b85af5a7_52 (x : Evidence) :
    review check_48e1b85af5a7_52 x = .criminal ↔ supported check_48e1b85af5a7_52 x :=
  supported_iff check_48e1b85af5a7_52 x
example : tests check_48e1b85af5a7_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5f04f24adbbb_40 : Rule := ⟨"5f04f24adbbb_40", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5f04f24adbbb_40 (x : Evidence) :
    review check_5f04f24adbbb_40 x = .follow ↔ supported check_5f04f24adbbb_40 x :=
  supported_iff check_5f04f24adbbb_40 x
example : tests check_5f04f24adbbb_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第五十八条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_a35407d43299_58 : Rule := ⟨"a35407d43299_58", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_a35407d43299_58 (x : Evidence) :
    review check_a35407d43299_58 x = .follow ↔ supported check_a35407d43299_58 x :=
  supported_iff check_a35407d43299_58 x
example : tests check_a35407d43299_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_968474dd1085_47 : Rule := ⟨"968474dd1085_47", .criminal, "构成犯罪的"⟩
theorem rule_968474dd1085_47 (x : Evidence) :
    review check_968474dd1085_47 x = .criminal ↔ supported check_968474dd1085_47 x :=
  supported_iff check_968474dd1085_47 x
example : tests check_968474dd1085_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f432d589e71f_18 : Rule := ⟨"f432d589e71f_18", .judicial, "构成犯罪的"⟩
theorem rule_f432d589e71f_18 (x : Evidence) :
    review check_f432d589e71f_18 x = .judicial ↔ supported check_f432d589e71f_18 x :=
  supported_iff check_f432d589e71f_18 x
example : tests check_f432d589e71f_18 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第二十五条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_24e467591258_25 : Rule := ⟨"24e467591258_25", .judicial, "构成犯罪的"⟩
theorem rule_24e467591258_25 (x : Evidence) :
    review check_24e467591258_25 x = .judicial ↔ supported check_24e467591258_25 x :=
  supported_iff check_24e467591258_25 x
example : tests check_24e467591258_25 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_32261f92ae51_38 : Rule := ⟨"32261f92ae51_38", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_32261f92ae51_38 (x : Evidence) :
    review check_32261f92ae51_38 x = .follow ↔ supported check_32261f92ae51_38 x :=
  supported_iff check_32261f92ae51_38 x
example : tests check_32261f92ae51_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2dbbb55ca39_44 : Rule := ⟨"e2dbbb55ca39_44", .criminal, "构成犯罪的"⟩
theorem rule_e2dbbb55ca39_44 (x : Evidence) :
    review check_e2dbbb55ca39_44 x = .criminal ↔ supported check_e2dbbb55ca39_44 x :=
  supported_iff check_e2dbbb55ca39_44 x
example : tests check_e2dbbb55ca39_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0e48293ea89e_35 : Rule := ⟨"0e48293ea89e_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0e48293ea89e_35 (x : Evidence) :
    review check_0e48293ea89e_35 x = .follow ↔ supported check_0e48293ea89e_35 x :=
  supported_iff check_0e48293ea89e_35 x
example : tests check_0e48293ea89e_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0d9c219fc9c_35 : Rule := ⟨"b0d9c219fc9c_35", .criminal, "构成犯罪的"⟩
theorem rule_b0d9c219fc9c_35 (x : Evidence) :
    review check_b0d9c219fc9c_35 x = .criminal ↔ supported check_b0d9c219fc9c_35 x :=
  supported_iff check_b0d9c219fc9c_35 x
example : tests check_b0d9c219fc9c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_5dad91f0e2d5_57 : Rule := ⟨"5dad91f0e2d5_57", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_5dad91f0e2d5_57 (x : Evidence) :
    review check_5dad91f0e2d5_57 x = .follow ↔ supported check_5dad91f0e2d5_57 x :=
  supported_iff check_5dad91f0e2d5_57 x
example : tests check_5dad91f0e2d5_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第七十四条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_588eaf6617b7_74 : Rule := ⟨"588eaf6617b7_74", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_588eaf6617b7_74 (x : Evidence) :
    review check_588eaf6617b7_74 x = .follow ↔ supported check_588eaf6617b7_74 x :=
  supported_iff check_588eaf6617b7_74 x
example : tests check_588eaf6617b7_74 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd30426d3c99_24 : Rule := ⟨"dd30426d3c99_24", .criminal, "构成犯罪的"⟩
theorem rule_dd30426d3c99_24 (x : Evidence) :
    review check_dd30426d3c99_24 x = .criminal ↔ supported check_dd30426d3c99_24 x :=
  supported_iff check_dd30426d3c99_24 x
example : tests check_dd30426d3c99_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd30426d3c99_25 : Rule := ⟨"dd30426d3c99_25", .criminal, "构成犯罪的"⟩
theorem rule_dd30426d3c99_25 (x : Evidence) :
    review check_dd30426d3c99_25 x = .criminal ↔ supported check_dd30426d3c99_25 x :=
  supported_iff check_dd30426d3c99_25 x
example : tests check_dd30426d3c99_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_2ee7efad73e6_35 : Rule := ⟨"2ee7efad73e6_35", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_2ee7efad73e6_35 (x : Evidence) :
    review check_2ee7efad73e6_35 x = .follow ↔ supported check_2ee7efad73e6_35 x :=
  supported_iff check_2ee7efad73e6_35 x
example : tests check_2ee7efad73e6_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第二十七条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_11720c215635_27 : Rule := ⟨"11720c215635_27", .judicial, "构成犯罪的"⟩
theorem rule_11720c215635_27 (x : Evidence) :
    review check_11720c215635_27 x = .judicial ↔ supported check_11720c215635_27 x :=
  supported_iff check_11720c215635_27 x
example : tests check_11720c215635_27 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_146540e08c10_58 : Rule := ⟨"146540e08c10_58", .criminal, "构成犯罪的"⟩
theorem rule_146540e08c10_58 (x : Evidence) :
    review check_146540e08c10_58 x = .criminal ↔ supported check_146540e08c10_58 x :=
  supported_iff check_146540e08c10_58 x
example : tests check_146540e08c10_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_146540e08c10_62 : Rule := ⟨"146540e08c10_62", .criminal, "构成犯罪的"⟩
theorem rule_146540e08c10_62 (x : Evidence) :
    review check_146540e08c10_62 x = .criminal ↔ supported check_146540e08c10_62 x :=
  supported_iff check_146540e08c10_62 x
example : tests check_146540e08c10_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_5dda7c4c56ac_28 : Rule := ⟨"5dda7c4c56ac_28", .judicial, "构成犯罪的"⟩
theorem rule_5dda7c4c56ac_28 (x : Evidence) :
    review check_5dda7c4c56ac_28 x = .judicial ↔ supported check_5dda7c4c56ac_28 x :=
  supported_iff check_5dda7c4c56ac_28 x
example : tests check_5dda7c4c56ac_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6a15cea3ea74_29 : Rule := ⟨"6a15cea3ea74_29", .criminal, "构成犯罪的"⟩
theorem rule_6a15cea3ea74_29 (x : Evidence) :
    review check_6a15cea3ea74_29 x = .criminal ↔ supported check_6a15cea3ea74_29 x :=
  supported_iff check_6a15cea3ea74_29 x
example : tests check_6a15cea3ea74_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
