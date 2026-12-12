import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39923fbda589_49 : Rule := ⟨"39923fbda589_49", .criminal, "构成犯罪的"⟩
theorem rule_39923fbda589_49 (x : Evidence) :
    review check_39923fbda589_49 x = .criminal ↔ supported check_39923fbda589_49 x :=
  supported_iff check_39923fbda589_49 x
example : tests check_39923fbda589_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39923fbda589_50 : Rule := ⟨"39923fbda589_50", .criminal, "构成犯罪的"⟩
theorem rule_39923fbda589_50 (x : Evidence) :
    review check_39923fbda589_50 x = .criminal ↔ supported check_39923fbda589_50 x :=
  supported_iff check_39923fbda589_50 x
example : tests check_39923fbda589_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b966712276a8_38 : Rule := ⟨"b966712276a8_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_b966712276a8_38 (x : Evidence) :
    review check_b966712276a8_38 x = .follow ↔ supported check_b966712276a8_38 x :=
  supported_iff check_b966712276a8_38 x
example : tests check_b966712276a8_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b966712276a8_40 : Rule := ⟨"b966712276a8_40", .criminal, "构成犯罪的"⟩
theorem rule_b966712276a8_40 (x : Evidence) :
    review check_b966712276a8_40 x = .criminal ↔ supported check_b966712276a8_40 x :=
  supported_iff check_b966712276a8_40 x
example : tests check_b966712276a8_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_538ab0144956_42 : Rule := ⟨"538ab0144956_42", .criminal, "构成犯罪的"⟩
theorem rule_538ab0144956_42 (x : Evidence) :
    review check_538ab0144956_42 x = .criminal ↔ supported check_538ab0144956_42 x :=
  supported_iff check_538ab0144956_42 x
example : tests check_538ab0144956_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_538ab0144956_43 : Rule := ⟨"538ab0144956_43", .criminal, "构成犯罪的"⟩
theorem rule_538ab0144956_43 (x : Evidence) :
    review check_538ab0144956_43 x = .criminal ↔ supported check_538ab0144956_43 x :=
  supported_iff check_538ab0144956_43 x
example : tests check_538ab0144956_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_538ab0144956_45 : Rule := ⟨"538ab0144956_45", .criminal, "构成犯罪的"⟩
theorem rule_538ab0144956_45 (x : Evidence) :
    review check_538ab0144956_45 x = .criminal ↔ supported check_538ab0144956_45 x :=
  supported_iff check_538ab0144956_45 x
example : tests check_538ab0144956_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f301806908545c0f31
原文节选
第四十六条（节选）　违反本条例规定的其他行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_538ab0144956_46 : Rule := ⟨"538ab0144956_46", .administrative, "违反本条例规定的其他行为，法律、行政法规已有处罚规定的"⟩
theorem rule_538ab0144956_46 (x : Evidence) :
    review check_538ab0144956_46 x = .follow ↔ supported check_538ab0144956_46 x :=
  supported_iff check_538ab0144956_46 x
example : tests check_538ab0144956_46 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市公共场所禁止吸烟的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c2e313801
原文节选
第十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_454495fa6375_10 : Rule := ⟨"454495fa6375_10", .criminal, "构成犯罪的"⟩
theorem rule_454495fa6375_10 (x : Evidence) :
    review check_454495fa6375_10 x = .criminal ↔ supported check_454495fa6375_10 x :=
  supported_iff check_454495fa6375_10 x
example : tests check_454495fa6375_10 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c660a187536d_27 : Rule := ⟨"c660a187536d_27", .criminal, "构成犯罪的"⟩
theorem rule_c660a187536d_27 (x : Evidence) :
    review check_c660a187536d_27 x = .criminal ↔ supported check_c660a187536d_27 x :=
  supported_iff check_c660a187536d_27 x
example : tests check_c660a187536d_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89b2e074d9b3_42 : Rule := ⟨"89b2e074d9b3_42", .criminal, "构成犯罪的"⟩
theorem rule_89b2e074d9b3_42 (x : Evidence) :
    review check_89b2e074d9b3_42 x = .criminal ↔ supported check_89b2e074d9b3_42 x :=
  supported_iff check_89b2e074d9b3_42 x
example : tests check_89b2e074d9b3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_89b2e074d9b3_44 : Rule := ⟨"89b2e074d9b3_44", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_89b2e074d9b3_44 (x : Evidence) :
    review check_89b2e074d9b3_44 x = .follow ↔ supported check_89b2e074d9b3_44 x :=
  supported_iff check_89b2e074d9b3_44 x
example : tests check_89b2e074d9b3_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ec3a1caf3f7f_27 : Rule := ⟨"ec3a1caf3f7f_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ec3a1caf3f7f_27 (x : Evidence) :
    review check_ec3a1caf3f7f_27 x = .follow ↔ supported check_ec3a1caf3f7f_27 x :=
  supported_iff check_ec3a1caf3f7f_27 x
example : tests check_ec3a1caf3f7f_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ec3a1caf3f7f_28 : Rule := ⟨"ec3a1caf3f7f_28", .criminal, "构成犯罪的"⟩
theorem rule_ec3a1caf3f7f_28 (x : Evidence) :
    review check_ec3a1caf3f7f_28 x = .criminal ↔ supported check_ec3a1caf3f7f_28 x :=
  supported_iff check_ec3a1caf3f7f_28 x
example : tests check_ec3a1caf3f7f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f130a964b2d_56 : Rule := ⟨"4f130a964b2d_56", .criminal, "构成犯罪的"⟩
theorem rule_4f130a964b2d_56 (x : Evidence) :
    review check_4f130a964b2d_56 x = .criminal ↔ supported check_4f130a964b2d_56 x :=
  supported_iff check_4f130a964b2d_56 x
example : tests check_4f130a964b2d_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f130a964b2d_57 : Rule := ⟨"4f130a964b2d_57", .criminal, "构成犯罪的"⟩
theorem rule_4f130a964b2d_57 (x : Evidence) :
    review check_4f130a964b2d_57 x = .criminal ↔ supported check_4f130a964b2d_57 x :=
  supported_iff check_4f130a964b2d_57 x
example : tests check_4f130a964b2d_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4f130a964b2d_58 : Rule := ⟨"4f130a964b2d_58", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4f130a964b2d_58 (x : Evidence) :
    review check_4f130a964b2d_58 x = .follow ↔ supported check_4f130a964b2d_58 x :=
  supported_iff check_4f130a964b2d_58 x
example : tests check_4f130a964b2d_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8dcbb980fafe_21 : Rule := ⟨"8dcbb980fafe_21", .criminal, "构成犯罪的"⟩
theorem rule_8dcbb980fafe_21 (x : Evidence) :
    review check_8dcbb980fafe_21 x = .criminal ↔ supported check_8dcbb980fafe_21 x :=
  supported_iff check_8dcbb980fafe_21 x
example : tests check_8dcbb980fafe_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961473062b5293
原文节选
第二十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_8dcbb980fafe_22 : Rule := ⟨"8dcbb980fafe_22", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_8dcbb980fafe_22 (x : Evidence) :
    review check_8dcbb980fafe_22 x = .follow ↔ supported check_8dcbb980fafe_22 x :=
  supported_iff check_8dcbb980fafe_22 x
example : tests check_8dcbb980fafe_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b8c23510926_55 : Rule := ⟨"6b8c23510926_55", .criminal, "构成犯罪的"⟩
theorem rule_6b8c23510926_55 (x : Evidence) :
    review check_6b8c23510926_55 x = .criminal ↔ supported check_6b8c23510926_55 x :=
  supported_iff check_6b8c23510926_55 x
example : tests check_6b8c23510926_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0e413a032353_58 : Rule := ⟨"0e413a032353_58", .criminal, "构成犯罪的"⟩
theorem rule_0e413a032353_58 (x : Evidence) :
    review check_0e413a032353_58 x = .criminal ↔ supported check_0e413a032353_58 x :=
  supported_iff check_0e413a032353_58 x
example : tests check_0e413a032353_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0e413a032353_62 : Rule := ⟨"0e413a032353_62", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0e413a032353_62 (x : Evidence) :
    review check_0e413a032353_62 x = .follow ↔ supported check_0e413a032353_62 x :=
  supported_iff check_0e413a032353_62 x
example : tests check_0e413a032353_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_58a254635a00_42 : Rule := ⟨"58a254635a00_42", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_58a254635a00_42 (x : Evidence) :
    review check_58a254635a00_42 x = .follow ↔ supported check_58a254635a00_42 x :=
  supported_iff check_58a254635a00_42 x
example : tests check_58a254635a00_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8af34adee6d2_41 : Rule := ⟨"8af34adee6d2_41", .criminal, "构成犯罪的"⟩
theorem rule_8af34adee6d2_41 (x : Evidence) :
    review check_8af34adee6d2_41 x = .criminal ↔ supported check_8af34adee6d2_41 x :=
  supported_iff check_8af34adee6d2_41 x
example : tests check_8af34adee6d2_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f15c3b689913_41 : Rule := ⟨"f15c3b689913_41", .criminal, "构成犯罪的"⟩
theorem rule_f15c3b689913_41 (x : Evidence) :
    review check_f15c3b689913_41 x = .criminal ↔ supported check_f15c3b689913_41 x :=
  supported_iff check_f15c3b689913_41 x
example : tests check_f15c3b689913_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十九条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定；
法律法规转致
-/
def check_43637c5b48e4_39 : Rule := ⟨"43637c5b48e4_39", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_43637c5b48e4_39 (x : Evidence) :
    review check_43637c5b48e4_39 x = .follow ↔ supported check_43637c5b48e4_39 x :=
  supported_iff check_43637c5b48e4_39 x
example : tests check_43637c5b48e4_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43637c5b48e4_40 : Rule := ⟨"43637c5b48e4_40", .criminal, "构成犯罪的"⟩
theorem rule_43637c5b48e4_40 (x : Evidence) :
    review check_43637c5b48e4_40 x = .criminal ↔ supported check_43637c5b48e4_40 x :=
  supported_iff check_43637c5b48e4_40 x
example : tests check_43637c5b48e4_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第二十八条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_4af2a121340d_28 : Rule := ⟨"4af2a121340d_28", .judicial, "构成犯罪的"⟩
theorem rule_4af2a121340d_28 (x : Evidence) :
    review check_4af2a121340d_28 x = .judicial ↔ supported check_4af2a121340d_28 x :=
  supported_iff check_4af2a121340d_28 x
example : tests check_4af2a121340d_28 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第十五条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c1e68a807069_15 : Rule := ⟨"c1e68a807069_15", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c1e68a807069_15 (x : Evidence) :
    review check_c1e68a807069_15 x = .follow ↔ supported check_c1e68a807069_15 x :=
  supported_iff check_c1e68a807069_15 x
example : tests check_c1e68a807069_15 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf6832bcf45d_32 : Rule := ⟨"cf6832bcf45d_32", .criminal, "构成犯罪的"⟩
theorem rule_cf6832bcf45d_32 (x : Evidence) :
    review check_cf6832bcf45d_32 x = .criminal ↔ supported check_cf6832bcf45d_32 x :=
  supported_iff check_cf6832bcf45d_32 x
example : tests check_cf6832bcf45d_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbef5b6597a
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cf6832bcf45d_34 : Rule := ⟨"cf6832bcf45d_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_cf6832bcf45d_34 (x : Evidence) :
    review check_cf6832bcf45d_34 x = .follow ↔ supported check_cf6832bcf45d_34 x :=
  supported_iff check_cf6832bcf45d_34 x
example : tests check_cf6832bcf45d_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5186be26b32
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fc1a52ed38b8_60 : Rule := ⟨"fc1a52ed38b8_60", .criminal, "构成犯罪的"⟩
theorem rule_fc1a52ed38b8_60 (x : Evidence) :
    review check_fc1a52ed38b8_60 x = .criminal ↔ supported check_fc1a52ed38b8_60 x :=
  supported_iff check_fc1a52ed38b8_60 x
example : tests check_fc1a52ed38b8_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_705e708effef_41 : Rule := ⟨"705e708effef_41", .regulations, "违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_705e708effef_41 (x : Evidence) :
    review check_705e708effef_41 x = .follow ↔ supported check_705e708effef_41 x :=
  supported_iff check_705e708effef_41 x
example : tests check_705e708effef_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_705e708effef_42 : Rule := ⟨"705e708effef_42", .criminal, "构成犯罪的"⟩
theorem rule_705e708effef_42 (x : Evidence) :
    review check_705e708effef_42 x = .criminal ↔ supported check_705e708effef_42 x :=
  supported_iff check_705e708effef_42 x
example : tests check_705e708effef_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dca72305f2b7_32 : Rule := ⟨"dca72305f2b7_32", .criminal, "构成犯罪的"⟩
theorem rule_dca72305f2b7_32 (x : Evidence) :
    review check_dca72305f2b7_32 x = .criminal ↔ supported check_dca72305f2b7_32 x :=
  supported_iff check_dca72305f2b7_32 x
example : tests check_dca72305f2b7_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c434f227a4e4_45 : Rule := ⟨"c434f227a4e4_45", .criminal, "构成犯罪的"⟩
theorem rule_c434f227a4e4_45 (x : Evidence) :
    review check_c434f227a4e4_45 x = .criminal ↔ supported check_c434f227a4e4_45 x :=
  supported_iff check_c434f227a4e4_45 x
example : tests check_c434f227a4e4_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c434f227a4e4_46 : Rule := ⟨"c434f227a4e4_46", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c434f227a4e4_46 (x : Evidence) :
    review check_c434f227a4e4_46 x = .follow ↔ supported check_c434f227a4e4_46 x :=
  supported_iff check_c434f227a4e4_46 x
example : tests check_c434f227a4e4_46 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ac87460874
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f9076951686_50 : Rule := ⟨"9f9076951686_50", .criminal, "构成犯罪的"⟩
theorem rule_9f9076951686_50 (x : Evidence) :
    review check_9f9076951686_50 x = .criminal ↔ supported check_9f9076951686_50 x :=
  supported_iff check_9f9076951686_50 x
example : tests check_9f9076951686_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_63307f983d56_45 : Rule := ⟨"63307f983d56_45", .criminal, "构成犯罪的"⟩
theorem rule_63307f983d56_45 (x : Evidence) :
    review check_63307f983d56_45 x = .criminal ↔ supported check_63307f983d56_45 x :=
  supported_iff check_63307f983d56_45 x
example : tests check_63307f983d56_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第五十六条（节选）　违反本条例规定，法律、行政法规已有规定的，从其规定。
法律行政法规转致
-/
def check_675c1008128c_56 : Rule := ⟨"675c1008128c_56", .administrative, "违反本条例规定，法律、行政法规已有规定的"⟩
theorem rule_675c1008128c_56 (x : Evidence) :
    review check_675c1008128c_56 x = .follow ↔ supported check_675c1008128c_56 x :=
  supported_iff check_675c1008128c_56 x
example : tests check_675c1008128c_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ebe4c897f91_16 : Rule := ⟨"3ebe4c897f91_16", .criminal, "构成犯罪的"⟩
theorem rule_3ebe4c897f91_16 (x : Evidence) :
    review check_3ebe4c897f91_16 x = .criminal ↔ supported check_3ebe4c897f91_16 x :=
  supported_iff check_3ebe4c897f91_16 x
example : tests check_3ebe4c897f91_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市窨井盖安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d034380e59
原文节选
第十七条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_3ebe4c897f91_17 : Rule := ⟨"3ebe4c897f91_17", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_3ebe4c897f91_17 (x : Evidence) :
    review check_3ebe4c897f91_17 x = .follow ↔ supported check_3ebe4c897f91_17 x :=
  supported_iff check_3ebe4c897f91_17 x
example : tests check_3ebe4c897f91_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_28825b784aff_33 : Rule := ⟨"28825b784aff_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_28825b784aff_33 (x : Evidence) :
    review check_28825b784aff_33 x = .follow ↔ supported check_28825b784aff_33 x :=
  supported_iff check_28825b784aff_33 x
example : tests check_28825b784aff_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_05399d7e0318_34 : Rule := ⟨"05399d7e0318_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_05399d7e0318_34 (x : Evidence) :
    review check_05399d7e0318_34 x = .follow ↔ supported check_05399d7e0318_34 x :=
  supported_iff check_05399d7e0318_34 x
example : tests check_05399d7e0318_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第五十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_a4c2352d23d0_57 : Rule := ⟨"a4c2352d23d0_57", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_a4c2352d23d0_57 (x : Evidence) :
    review check_a4c2352d23d0_57 x = .follow ↔ supported check_a4c2352d23d0_57 x :=
  supported_iff check_a4c2352d23d0_57 x
example : tests check_a4c2352d23d0_57 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《石家庄高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cddf7c614ada_18 : Rule := ⟨"cddf7c614ada_18", .criminal, "构成犯罪的"⟩
theorem rule_cddf7c614ada_18 (x : Evidence) :
    review check_cddf7c614ada_18 x = .criminal ↔ supported check_cddf7c614ada_18 x :=
  supported_iff check_cddf7c614ada_18 x
example : tests check_cddf7c614ada_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
