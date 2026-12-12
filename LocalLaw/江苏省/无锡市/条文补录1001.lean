import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adf5ac18c003_68 : Rule := ⟨"adf5ac18c003_68", .criminal, "构成犯罪的"⟩
theorem rule_adf5ac18c003_68 (x : Evidence) :
    review check_adf5ac18c003_68 x = .criminal ↔ supported check_adf5ac18c003_68 x :=
  supported_iff check_adf5ac18c003_68 x
example : tests check_adf5ac18c003_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c211ec5f449d_2 : Rule := ⟨"c211ec5f449d_2", .regulations, "法律、法规另有规定的"⟩
theorem rule_c211ec5f449d_2 (x : Evidence) :
    review check_c211ec5f449d_2 x = .follow ↔ supported check_c211ec5f449d_2 x :=
  supported_iff check_c211ec5f449d_2 x
example : tests check_c211ec5f449d_2 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c211ec5f449d_39 : Rule := ⟨"c211ec5f449d_39", .criminal, "构成犯罪的"⟩
theorem rule_c211ec5f449d_39 (x : Evidence) :
    review check_c211ec5f449d_39 x = .criminal ↔ supported check_c211ec5f449d_39 x :=
  supported_iff check_c211ec5f449d_39 x
example : tests check_c211ec5f449d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6678eb062d16_47 : Rule := ⟨"6678eb062d16_47", .criminal, "构成犯罪的"⟩
theorem rule_6678eb062d16_47 (x : Evidence) :
    review check_6678eb062d16_47 x = .criminal ↔ supported check_6678eb062d16_47 x :=
  supported_iff check_6678eb062d16_47 x
example : tests check_6678eb062d16_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第八十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_fdb5285a6d90_84 : Rule := ⟨"fdb5285a6d90_84", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_fdb5285a6d90_84 (x : Evidence) :
    review check_fdb5285a6d90_84 x = .follow ↔ supported check_fdb5285a6d90_84 x :=
  supported_iff check_fdb5285a6d90_84 x
example : tests check_fdb5285a6d90_84 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_87fabaf35add_53 : Rule := ⟨"87fabaf35add_53", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_87fabaf35add_53 (x : Evidence) :
    review check_87fabaf35add_53 x = .follow ↔ supported check_87fabaf35add_53 x :=
  supported_iff check_87fabaf35add_53 x
example : tests check_87fabaf35add_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第五十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_6c0c2b241c1d_55 : Rule := ⟨"6c0c2b241c1d_55", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_6c0c2b241c1d_55 (x : Evidence) :
    review check_6c0c2b241c1d_55 x = .follow ↔ supported check_6c0c2b241c1d_55 x :=
  supported_iff check_6c0c2b241c1d_55 x
example : tests check_6c0c2b241c1d_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6c0c2b241c1d_63 : Rule := ⟨"6c0c2b241c1d_63", .criminal, "构成犯罪的"⟩
theorem rule_6c0c2b241c1d_63 (x : Evidence) :
    review check_6c0c2b241c1d_63 x = .criminal ↔ supported check_6c0c2b241c1d_63 x :=
  supported_iff check_6c0c2b241c1d_63 x
example : tests check_6c0c2b241c1d_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3e718aa6b43_49 : Rule := ⟨"f3e718aa6b43_49", .criminal, "构成犯罪的"⟩
theorem rule_f3e718aa6b43_49 (x : Evidence) :
    review check_f3e718aa6b43_49 x = .criminal ↔ supported check_f3e718aa6b43_49 x :=
  supported_iff check_f3e718aa6b43_49 x
example : tests check_f3e718aa6b43_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d1b19d5a5cd_62 : Rule := ⟨"2d1b19d5a5cd_62", .criminal, "构成犯罪的"⟩
theorem rule_2d1b19d5a5cd_62 (x : Evidence) :
    review check_2d1b19d5a5cd_62 x = .criminal ↔ supported check_2d1b19d5a5cd_62 x :=
  supported_iff check_2d1b19d5a5cd_62 x
example : tests check_2d1b19d5a5cd_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第六十一条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_583625fa1c80_61 : Rule := ⟨"583625fa1c80_61", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_583625fa1c80_61 (x : Evidence) :
    review check_583625fa1c80_61 x = .follow ↔ supported check_583625fa1c80_61 x :=
  supported_iff check_583625fa1c80_61 x
example : tests check_583625fa1c80_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_583625fa1c80_65 : Rule := ⟨"583625fa1c80_65", .criminal, "构成犯罪的"⟩
theorem rule_583625fa1c80_65 (x : Evidence) :
    review check_583625fa1c80_65 x = .criminal ↔ supported check_583625fa1c80_65 x :=
  supported_iff check_583625fa1c80_65 x
example : tests check_583625fa1c80_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_75b813b18933_45 : Rule := ⟨"75b813b18933_45", .criminal, "构成犯罪的"⟩
theorem rule_75b813b18933_45 (x : Evidence) :
    review check_75b813b18933_45 x = .criminal ↔ supported check_75b813b18933_45 x :=
  supported_iff check_75b813b18933_45 x
example : tests check_75b813b18933_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f20523b276f8_37 : Rule := ⟨"f20523b276f8_37", .criminal, "构成犯罪的"⟩
theorem rule_f20523b276f8_37 (x : Evidence) :
    review check_f20523b276f8_37 x = .criminal ↔ supported check_f20523b276f8_37 x :=
  supported_iff check_f20523b276f8_37 x
example : tests check_f20523b276f8_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第二十三条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_1a3fe46da0c2_23 : Rule := ⟨"1a3fe46da0c2_23", .judicial, "构成犯罪的"⟩
theorem rule_1a3fe46da0c2_23 (x : Evidence) :
    review check_1a3fe46da0c2_23 x = .judicial ↔ supported check_1a3fe46da0c2_23 x :=
  supported_iff check_1a3fe46da0c2_23 x
example : tests check_1a3fe46da0c2_23 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第六十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_11cef00b7965_65 : Rule := ⟨"11cef00b7965_65", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_11cef00b7965_65 (x : Evidence) :
    review check_11cef00b7965_65 x = .follow ↔ supported check_11cef00b7965_65 x :=
  supported_iff check_11cef00b7965_65 x
example : tests check_11cef00b7965_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11cef00b7965_66 : Rule := ⟨"11cef00b7965_66", .criminal, "构成犯罪的"⟩
theorem rule_11cef00b7965_66 (x : Evidence) :
    review check_11cef00b7965_66 x = .criminal ↔ supported check_11cef00b7965_66 x :=
  supported_iff check_11cef00b7965_66 x
example : tests check_11cef00b7965_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_38bfce2b8504_53 : Rule := ⟨"38bfce2b8504_53", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_38bfce2b8504_53 (x : Evidence) :
    review check_38bfce2b8504_53 x = .follow ↔ supported check_38bfce2b8504_53 x :=
  supported_iff check_38bfce2b8504_53 x
example : tests check_38bfce2b8504_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_40e31bcb6950_49 : Rule := ⟨"40e31bcb6950_49", .criminal, "构成犯罪的"⟩
theorem rule_40e31bcb6950_49 (x : Evidence) :
    review check_40e31bcb6950_49 x = .criminal ↔ supported check_40e31bcb6950_49 x :=
  supported_iff check_40e31bcb6950_49 x
example : tests check_40e31bcb6950_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de93a6ce8d7a_38 : Rule := ⟨"de93a6ce8d7a_38", .criminal, "构成犯罪的"⟩
theorem rule_de93a6ce8d7a_38 (x : Evidence) :
    review check_de93a6ce8d7a_38 x = .criminal ↔ supported check_de93a6ce8d7a_38 x :=
  supported_iff check_de93a6ce8d7a_38 x
example : tests check_de93a6ce8d7a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_de93a6ce8d7a_39 : Rule := ⟨"de93a6ce8d7a_39", .criminal, "构成犯罪的"⟩
theorem rule_de93a6ce8d7a_39 (x : Evidence) :
    review check_de93a6ce8d7a_39 x = .criminal ↔ supported check_de93a6ce8d7a_39 x :=
  supported_iff check_de93a6ce8d7a_39 x
example : tests check_de93a6ce8d7a_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c208b48f7dc5_42 : Rule := ⟨"c208b48f7dc5_42", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c208b48f7dc5_42 (x : Evidence) :
    review check_c208b48f7dc5_42 x = .follow ↔ supported check_c208b48f7dc5_42 x :=
  supported_iff check_c208b48f7dc5_42 x
example : tests check_c208b48f7dc5_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c208b48f7dc5_43 : Rule := ⟨"c208b48f7dc5_43", .criminal, "构成犯罪的"⟩
theorem rule_c208b48f7dc5_43 (x : Evidence) :
    review check_c208b48f7dc5_43 x = .criminal ↔ supported check_c208b48f7dc5_43 x :=
  supported_iff check_c208b48f7dc5_43 x
example : tests check_c208b48f7dc5_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_411d801f030f_43 : Rule := ⟨"411d801f030f_43", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_411d801f030f_43 (x : Evidence) :
    review check_411d801f030f_43 x = .follow ↔ supported check_411d801f030f_43 x :=
  supported_iff check_411d801f030f_43 x
example : tests check_411d801f030f_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_411d801f030f_49 : Rule := ⟨"411d801f030f_49", .criminal, "构成犯罪的"⟩
theorem rule_411d801f030f_49 (x : Evidence) :
    review check_411d801f030f_49 x = .criminal ↔ supported check_411d801f030f_49 x :=
  supported_iff check_411d801f030f_49 x
example : tests check_411d801f030f_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58f8394d5e5b_56 : Rule := ⟨"58f8394d5e5b_56", .criminal, "构成犯罪的"⟩
theorem rule_58f8394d5e5b_56 (x : Evidence) :
    review check_58f8394d5e5b_56 x = .criminal ↔ supported check_58f8394d5e5b_56 x :=
  supported_iff check_58f8394d5e5b_56 x
example : tests check_58f8394d5e5b_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58f8394d5e5b_57 : Rule := ⟨"58f8394d5e5b_57", .criminal, "构成犯罪的"⟩
theorem rule_58f8394d5e5b_57 (x : Evidence) :
    review check_58f8394d5e5b_57 x = .criminal ↔ supported check_58f8394d5e5b_57 x :=
  supported_iff check_58f8394d5e5b_57 x
example : tests check_58f8394d5e5b_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58f8394d5e5b_58 : Rule := ⟨"58f8394d5e5b_58", .criminal, "构成犯罪的"⟩
theorem rule_58f8394d5e5b_58 (x : Evidence) :
    review check_58f8394d5e5b_58 x = .criminal ↔ supported check_58f8394d5e5b_58 x :=
  supported_iff check_58f8394d5e5b_58 x
example : tests check_58f8394d5e5b_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第七十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3f1138a69e6d_77 : Rule := ⟨"3f1138a69e6d_77", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3f1138a69e6d_77 (x : Evidence) :
    review check_3f1138a69e6d_77 x = .follow ↔ supported check_3f1138a69e6d_77 x :=
  supported_iff check_3f1138a69e6d_77 x
example : tests check_3f1138a69e6d_77 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f1138a69e6d_82 : Rule := ⟨"3f1138a69e6d_82", .criminal, "构成犯罪的"⟩
theorem rule_3f1138a69e6d_82 (x : Evidence) :
    review check_3f1138a69e6d_82 x = .criminal ↔ supported check_3f1138a69e6d_82 x :=
  supported_iff check_3f1138a69e6d_82 x
example : tests check_3f1138a69e6d_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第八十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_3f1138a69e6d_83 : Rule := ⟨"3f1138a69e6d_83", .regulations, "法律、法规另有规定的"⟩
theorem rule_3f1138a69e6d_83 (x : Evidence) :
    review check_3f1138a69e6d_83 x = .follow ↔ supported check_3f1138a69e6d_83 x :=
  supported_iff check_3f1138a69e6d_83 x
example : tests check_3f1138a69e6d_83 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_922c826c40d6_27 : Rule := ⟨"922c826c40d6_27", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_922c826c40d6_27 (x : Evidence) :
    review check_922c826c40d6_27 x = .follow ↔ supported check_922c826c40d6_27 x :=
  supported_iff check_922c826c40d6_27 x
example : tests check_922c826c40d6_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_922c826c40d6_28 : Rule := ⟨"922c826c40d6_28", .criminal, "构成犯罪的"⟩
theorem rule_922c826c40d6_28 (x : Evidence) :
    review check_922c826c40d6_28 x = .criminal ↔ supported check_922c826c40d6_28 x :=
  supported_iff check_922c826c40d6_28 x
example : tests check_922c826c40d6_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_61d4f2868fa2_53 : Rule := ⟨"61d4f2868fa2_53", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_61d4f2868fa2_53 (x : Evidence) :
    review check_61d4f2868fa2_53 x = .follow ↔ supported check_61d4f2868fa2_53 x :=
  supported_iff check_61d4f2868fa2_53 x
example : tests check_61d4f2868fa2_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61d4f2868fa2_56 : Rule := ⟨"61d4f2868fa2_56", .criminal, "构成犯罪的"⟩
theorem rule_61d4f2868fa2_56 (x : Evidence) :
    review check_61d4f2868fa2_56 x = .criminal ↔ supported check_61d4f2868fa2_56 x :=
  supported_iff check_61d4f2868fa2_56 x
example : tests check_61d4f2868fa2_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第四十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c19bf90261c5_47 : Rule := ⟨"c19bf90261c5_47", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c19bf90261c5_47 (x : Evidence) :
    review check_c19bf90261c5_47 x = .follow ↔ supported check_c19bf90261c5_47 x :=
  supported_iff check_c19bf90261c5_47 x
example : tests check_c19bf90261c5_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c19bf90261c5_52 : Rule := ⟨"c19bf90261c5_52", .criminal, "构成犯罪的"⟩
theorem rule_c19bf90261c5_52 (x : Evidence) :
    review check_c19bf90261c5_52 x = .criminal ↔ supported check_c19bf90261c5_52 x :=
  supported_iff check_c19bf90261c5_52 x
example : tests check_c19bf90261c5_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_48608b8dc31b_39 : Rule := ⟨"48608b8dc31b_39", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_48608b8dc31b_39 (x : Evidence) :
    review check_48608b8dc31b_39 x = .follow ↔ supported check_48608b8dc31b_39 x :=
  supported_iff check_48608b8dc31b_39 x
example : tests check_48608b8dc31b_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba9e1a2068c9_53 : Rule := ⟨"ba9e1a2068c9_53", .criminal, "构成犯罪的"⟩
theorem rule_ba9e1a2068c9_53 (x : Evidence) :
    review check_ba9e1a2068c9_53 x = .criminal ↔ supported check_ba9e1a2068c9_53 x :=
  supported_iff check_ba9e1a2068c9_53 x
example : tests check_ba9e1a2068c9_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第六十五条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_baea46f1855e_65 : Rule := ⟨"baea46f1855e_65", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_baea46f1855e_65 (x : Evidence) :
    review check_baea46f1855e_65 x = .follow ↔ supported check_baea46f1855e_65 x :=
  supported_iff check_baea46f1855e_65 x
example : tests check_baea46f1855e_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第七十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_baea46f1855e_71 : Rule := ⟨"baea46f1855e_71", .criminal, "构成犯罪的"⟩
theorem rule_baea46f1855e_71 (x : Evidence) :
    review check_baea46f1855e_71 x = .criminal ↔ supported check_baea46f1855e_71 x :=
  supported_iff check_baea46f1855e_71 x
example : tests check_baea46f1855e_71 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第四十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_f073d67d341c_43 : Rule := ⟨"f073d67d341c_43", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_f073d67d341c_43 (x : Evidence) :
    review check_f073d67d341c_43 x = .follow ↔ supported check_f073d67d341c_43 x :=
  supported_iff check_f073d67d341c_43 x
example : tests check_f073d67d341c_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f073d67d341c_51 : Rule := ⟨"f073d67d341c_51", .criminal, "构成犯罪的"⟩
theorem rule_f073d67d341c_51 (x : Evidence) :
    review check_f073d67d341c_51 x = .criminal ↔ supported check_f073d67d341c_51 x :=
  supported_iff check_f073d67d341c_51 x
example : tests check_f073d67d341c_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第四十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_949201351e5f_44 : Rule := ⟨"949201351e5f_44", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_949201351e5f_44 (x : Evidence) :
    review check_949201351e5f_44 x = .follow ↔ supported check_949201351e5f_44 x :=
  supported_iff check_949201351e5f_44 x
example : tests check_949201351e5f_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a851c0dc8868_29 : Rule := ⟨"a851c0dc8868_29", .criminal, "构成犯罪的"⟩
theorem rule_a851c0dc8868_29 (x : Evidence) :
    review check_a851c0dc8868_29 x = .criminal ↔ supported check_a851c0dc8868_29 x :=
  supported_iff check_a851c0dc8868_29 x
example : tests check_a851c0dc8868_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第五十三条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0274cc242b2c_53 : Rule := ⟨"0274cc242b2c_53", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0274cc242b2c_53 (x : Evidence) :
    review check_0274cc242b2c_53 x = .follow ↔ supported check_0274cc242b2c_53 x :=
  supported_iff check_0274cc242b2c_53 x
example : tests check_0274cc242b2c_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0274cc242b2c_54 : Rule := ⟨"0274cc242b2c_54", .criminal, "构成犯罪的"⟩
theorem rule_0274cc242b2c_54 (x : Evidence) :
    review check_0274cc242b2c_54 x = .criminal ↔ supported check_0274cc242b2c_54 x :=
  supported_iff check_0274cc242b2c_54 x
example : tests check_0274cc242b2c_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2b87a45285a_47 : Rule := ⟨"e2b87a45285a_47", .criminal, "构成犯罪的"⟩
theorem rule_e2b87a45285a_47 (x : Evidence) :
    review check_e2b87a45285a_47 x = .criminal ↔ supported check_e2b87a45285a_47 x :=
  supported_iff check_e2b87a45285a_47 x
example : tests check_e2b87a45285a_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f83dc4fde213_47 : Rule := ⟨"f83dc4fde213_47", .criminal, "构成犯罪的"⟩
theorem rule_f83dc4fde213_47 (x : Evidence) :
    review check_f83dc4fde213_47 x = .criminal ↔ supported check_f83dc4fde213_47 x :=
  supported_iff check_f83dc4fde213_47 x
example : tests check_f83dc4fde213_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十七条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_59f5b49100cd_37 : Rule := ⟨"59f5b49100cd_37", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_59f5b49100cd_37 (x : Evidence) :
    review check_59f5b49100cd_37 x = .follow ↔ supported check_59f5b49100cd_37 x :=
  supported_iff check_59f5b49100cd_37 x
example : tests check_59f5b49100cd_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59f5b49100cd_40 : Rule := ⟨"59f5b49100cd_40", .criminal, "构成犯罪的"⟩
theorem rule_59f5b49100cd_40 (x : Evidence) :
    review check_59f5b49100cd_40 x = .criminal ↔ supported check_59f5b49100cd_40 x :=
  supported_iff check_59f5b49100cd_40 x
example : tests check_59f5b49100cd_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第三十八条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_494774c1e335_38 : Rule := ⟨"494774c1e335_38", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_494774c1e335_38 (x : Evidence) :
    review check_494774c1e335_38 x = .follow ↔ supported check_494774c1e335_38 x :=
  supported_iff check_494774c1e335_38 x
example : tests check_494774c1e335_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_494774c1e335_39 : Rule := ⟨"494774c1e335_39", .criminal, "构成犯罪的"⟩
theorem rule_494774c1e335_39 (x : Evidence) :
    review check_494774c1e335_39 x = .criminal ↔ supported check_494774c1e335_39 x :=
  supported_iff check_494774c1e335_39 x
example : tests check_494774c1e335_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第六十二条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_163d6b0a7b41_62 : Rule := ⟨"163d6b0a7b41_62", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_163d6b0a7b41_62 (x : Evidence) :
    review check_163d6b0a7b41_62 x = .follow ↔ supported check_163d6b0a7b41_62 x :=
  supported_iff check_163d6b0a7b41_62 x
example : tests check_163d6b0a7b41_62 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_163d6b0a7b41_63 : Rule := ⟨"163d6b0a7b41_63", .criminal, "构成犯罪的"⟩
theorem rule_163d6b0a7b41_63 (x : Evidence) :
    review check_163d6b0a7b41_63 x = .criminal ↔ supported check_163d6b0a7b41_63 x :=
  supported_iff check_163d6b0a7b41_63 x
example : tests check_163d6b0a7b41_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第三十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_27c77244cd8b_35 : Rule := ⟨"27c77244cd8b_35", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_27c77244cd8b_35 (x : Evidence) :
    review check_27c77244cd8b_35 x = .follow ↔ supported check_27c77244cd8b_35 x :=
  supported_iff check_27c77244cd8b_35 x
example : tests check_27c77244cd8b_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_27c77244cd8b_37 : Rule := ⟨"27c77244cd8b_37", .criminal, "构成犯罪的"⟩
theorem rule_27c77244cd8b_37 (x : Evidence) :
    review check_27c77244cd8b_37 x = .criminal ↔ supported check_27c77244cd8b_37 x :=
  supported_iff check_27c77244cd8b_37 x
example : tests check_27c77244cd8b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5aba2b9d4b26_49 : Rule := ⟨"5aba2b9d4b26_49", .criminal, "构成犯罪的"⟩
theorem rule_5aba2b9d4b26_49 (x : Evidence) :
    review check_5aba2b9d4b26_49 x = .criminal ↔ supported check_5aba2b9d4b26_49 x :=
  supported_iff check_5aba2b9d4b26_49 x
example : tests check_5aba2b9d4b26_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第三十八条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e4502911af3b_38 : Rule := ⟨"e4502911af3b_38", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e4502911af3b_38 (x : Evidence) :
    review check_e4502911af3b_38 x = .follow ↔ supported check_e4502911af3b_38 x :=
  supported_iff check_e4502911af3b_38 x
example : tests check_e4502911af3b_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4502911af3b_42 : Rule := ⟨"e4502911af3b_42", .criminal, "构成犯罪的"⟩
theorem rule_e4502911af3b_42 (x : Evidence) :
    review check_e4502911af3b_42 x = .criminal ↔ supported check_e4502911af3b_42 x :=
  supported_iff check_e4502911af3b_42 x
example : tests check_e4502911af3b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十九条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7af869af640b_39 : Rule := ⟨"7af869af640b_39", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7af869af640b_39 (x : Evidence) :
    review check_7af869af640b_39 x = .follow ↔ supported check_7af869af640b_39 x :=
  supported_iff check_7af869af640b_39 x
example : tests check_7af869af640b_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7af869af640b_42 : Rule := ⟨"7af869af640b_42", .criminal, "构成犯罪的"⟩
theorem rule_7af869af640b_42 (x : Evidence) :
    review check_7af869af640b_42 x = .criminal ↔ supported check_7af869af640b_42 x :=
  supported_iff check_7af869af640b_42 x
example : tests check_7af869af640b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第五十四条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_93335003cc38_54 : Rule := ⟨"93335003cc38_54", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_93335003cc38_54 (x : Evidence) :
    review check_93335003cc38_54 x = .follow ↔ supported check_93335003cc38_54 x :=
  supported_iff check_93335003cc38_54 x
example : tests check_93335003cc38_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93335003cc38_58 : Rule := ⟨"93335003cc38_58", .criminal, "构成犯罪的"⟩
theorem rule_93335003cc38_58 (x : Evidence) :
    review check_93335003cc38_58 x = .criminal ↔ supported check_93335003cc38_58 x :=
  supported_iff check_93335003cc38_58 x
example : tests check_93335003cc38_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第四十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_11af47361a40_49 : Rule := ⟨"11af47361a40_49", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_11af47361a40_49 (x : Evidence) :
    review check_11af47361a40_49 x = .follow ↔ supported check_11af47361a40_49 x :=
  supported_iff check_11af47361a40_49 x
example : tests check_11af47361a40_49 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11af47361a40_55 : Rule := ⟨"11af47361a40_55", .criminal, "构成犯罪的"⟩
theorem rule_11af47361a40_55 (x : Evidence) :
    review check_11af47361a40_55 x = .criminal ↔ supported check_11af47361a40_55 x :=
  supported_iff check_11af47361a40_55 x
example : tests check_11af47361a40_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第六十条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_4034f05c8b82_60 : Rule := ⟨"4034f05c8b82_60", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_4034f05c8b82_60 (x : Evidence) :
    review check_4034f05c8b82_60 x = .follow ↔ supported check_4034f05c8b82_60 x :=
  supported_iff check_4034f05c8b82_60 x
example : tests check_4034f05c8b82_60 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ff0fc08b1af_70 : Rule := ⟨"0ff0fc08b1af_70", .criminal, "构成犯罪的"⟩
theorem rule_0ff0fc08b1af_70 (x : Evidence) :
    review check_0ff0fc08b1af_70 x = .criminal ↔ supported check_0ff0fc08b1af_70 x :=
  supported_iff check_0ff0fc08b1af_70 x
example : tests check_0ff0fc08b1af_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9dd445fd9ce9_39 : Rule := ⟨"9dd445fd9ce9_39", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_9dd445fd9ce9_39 (x : Evidence) :
    review check_9dd445fd9ce9_39 x = .follow ↔ supported check_9dd445fd9ce9_39 x :=
  supported_iff check_9dd445fd9ce9_39 x
example : tests check_9dd445fd9ce9_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9dd445fd9ce9_43 : Rule := ⟨"9dd445fd9ce9_43", .criminal, "构成犯罪的"⟩
theorem rule_9dd445fd9ce9_43 (x : Evidence) :
    review check_9dd445fd9ce9_43 x = .criminal ↔ supported check_9dd445fd9ce9_43 x :=
  supported_iff check_9dd445fd9ce9_43 x
example : tests check_9dd445fd9ce9_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1699a8a9a1bc_24 : Rule := ⟨"1699a8a9a1bc_24", .criminal, "构成犯罪的"⟩
theorem rule_1699a8a9a1bc_24 (x : Evidence) :
    review check_1699a8a9a1bc_24 x = .criminal ↔ supported check_1699a8a9a1bc_24 x :=
  supported_iff check_1699a8a9a1bc_24 x
example : tests check_1699a8a9a1bc_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1699a8a9a1bc_25 : Rule := ⟨"1699a8a9a1bc_25", .criminal, "构成犯罪的"⟩
theorem rule_1699a8a9a1bc_25 (x : Evidence) :
    review check_1699a8a9a1bc_25 x = .criminal ↔ supported check_1699a8a9a1bc_25 x :=
  supported_iff check_1699a8a9a1bc_25 x
example : tests check_1699a8a9a1bc_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第五十五条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9e42d22ba14c_55 : Rule := ⟨"9e42d22ba14c_55", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9e42d22ba14c_55 (x : Evidence) :
    review check_9e42d22ba14c_55 x = .follow ↔ supported check_9e42d22ba14c_55 x :=
  supported_iff check_9e42d22ba14c_55 x
example : tests check_9e42d22ba14c_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e42d22ba14c_61 : Rule := ⟨"9e42d22ba14c_61", .criminal, "构成犯罪的"⟩
theorem rule_9e42d22ba14c_61 (x : Evidence) :
    review check_9e42d22ba14c_61 x = .criminal ↔ supported check_9e42d22ba14c_61 x :=
  supported_iff check_9e42d22ba14c_61 x
example : tests check_9e42d22ba14c_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第五十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_899c1a097606_54 : Rule := ⟨"899c1a097606_54", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_899c1a097606_54 (x : Evidence) :
    review check_899c1a097606_54 x = .follow ↔ supported check_899c1a097606_54 x :=
  supported_iff check_899c1a097606_54 x
example : tests check_899c1a097606_54 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_899c1a097606_64 : Rule := ⟨"899c1a097606_64", .criminal, "构成犯罪的"⟩
theorem rule_899c1a097606_64 (x : Evidence) :
    review check_899c1a097606_64 x = .criminal ↔ supported check_899c1a097606_64 x :=
  supported_iff check_899c1a097606_64 x
example : tests check_899c1a097606_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第二十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_ae5cdf40cfd9_29 : Rule := ⟨"ae5cdf40cfd9_29", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_ae5cdf40cfd9_29 (x : Evidence) :
    review check_ae5cdf40cfd9_29 x = .follow ↔ supported check_ae5cdf40cfd9_29 x :=
  supported_iff check_ae5cdf40cfd9_29 x
example : tests check_ae5cdf40cfd9_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae5cdf40cfd9_36 : Rule := ⟨"ae5cdf40cfd9_36", .criminal, "构成犯罪的"⟩
theorem rule_ae5cdf40cfd9_36 (x : Evidence) :
    review check_ae5cdf40cfd9_36 x = .criminal ↔ supported check_ae5cdf40cfd9_36 x :=
  supported_iff check_ae5cdf40cfd9_36 x
example : tests check_ae5cdf40cfd9_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db966d46a0bc_74 : Rule := ⟨"db966d46a0bc_74", .criminal, "构成犯罪的"⟩
theorem rule_db966d46a0bc_74 (x : Evidence) :
    review check_db966d46a0bc_74 x = .criminal ↔ supported check_db966d46a0bc_74 x :=
  supported_iff check_db966d46a0bc_74 x
example : tests check_db966d46a0bc_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第十一条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9ef4363a3ad0_11 : Rule := ⟨"9ef4363a3ad0_11", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_9ef4363a3ad0_11 (x : Evidence) :
    review check_9ef4363a3ad0_11 x = .follow ↔ supported check_9ef4363a3ad0_11 x :=
  supported_iff check_9ef4363a3ad0_11 x
example : tests check_9ef4363a3ad0_11 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ef4363a3ad0_15 : Rule := ⟨"9ef4363a3ad0_15", .criminal, "构成犯罪的"⟩
theorem rule_9ef4363a3ad0_15 (x : Evidence) :
    review check_9ef4363a3ad0_15 x = .criminal ↔ supported check_9ef4363a3ad0_15 x :=
  supported_iff check_9ef4363a3ad0_15 x
example : tests check_9ef4363a3ad0_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第四十二条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_e19c0cc1029a_42 : Rule := ⟨"e19c0cc1029a_42", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_e19c0cc1029a_42 (x : Evidence) :
    review check_e19c0cc1029a_42 x = .follow ↔ supported check_e19c0cc1029a_42 x :=
  supported_iff check_e19c0cc1029a_42 x
example : tests check_e19c0cc1029a_42 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e19c0cc1029a_43 : Rule := ⟨"e19c0cc1029a_43", .criminal, "构成犯罪的"⟩
theorem rule_e19c0cc1029a_43 (x : Evidence) :
    review check_e19c0cc1029a_43 x = .criminal ↔ supported check_e19c0cc1029a_43 x :=
  supported_iff check_e19c0cc1029a_43 x
example : tests check_e19c0cc1029a_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e19c0cc1029a_44 : Rule := ⟨"e19c0cc1029a_44", .criminal, "构成犯罪的"⟩
theorem rule_e19c0cc1029a_44 (x : Evidence) :
    review check_e19c0cc1029a_44 x = .criminal ↔ supported check_e19c0cc1029a_44 x :=
  supported_iff check_e19c0cc1029a_44 x
example : tests check_e19c0cc1029a_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b9d89d6a25f_47 : Rule := ⟨"1b9d89d6a25f_47", .criminal, "构成犯罪的"⟩
theorem rule_1b9d89d6a25f_47 (x : Evidence) :
    review check_1b9d89d6a25f_47 x = .criminal ↔ supported check_1b9d89d6a25f_47 x :=
  supported_iff check_1b9d89d6a25f_47 x
example : tests check_1b9d89d6a25f_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第三十五条（节选）　违反本条例规定，法律、法规另有处罚规定的，从其规定。
法律法规转致
-/
def check_94962c93f18d_35 : Rule := ⟨"94962c93f18d_35", .regulations, "违反本条例规定，法律、法规另有处罚规定的"⟩
theorem rule_94962c93f18d_35 (x : Evidence) :
    review check_94962c93f18d_35 x = .follow ↔ supported check_94962c93f18d_35 x :=
  supported_iff check_94962c93f18d_35 x
example : tests check_94962c93f18d_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94962c93f18d_36 : Rule := ⟨"94962c93f18d_36", .criminal, "构成犯罪的"⟩
theorem rule_94962c93f18d_36 (x : Evidence) :
    review check_94962c93f18d_36 x = .criminal ↔ supported check_94962c93f18d_36 x :=
  supported_iff check_94962c93f18d_36 x
example : tests check_94962c93f18d_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第三十四条（节选）　违反本条例的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_1c39d13e45bf_34 : Rule := ⟨"1c39d13e45bf_34", .regulations, "违反本条例的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_1c39d13e45bf_34 (x : Evidence) :
    review check_1c39d13e45bf_34 x = .follow ↔ supported check_1c39d13e45bf_34 x :=
  supported_iff check_1c39d13e45bf_34 x
example : tests check_1c39d13e45bf_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第三十五条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_1c39d13e45bf_35 : Rule := ⟨"1c39d13e45bf_35", .criminal, "构成犯罪的"⟩
theorem rule_1c39d13e45bf_35 (x : Evidence) :
    review check_1c39d13e45bf_35 x = .criminal ↔ supported check_1c39d13e45bf_35 x :=
  supported_iff check_1c39d13e45bf_35 x
example : tests check_1c39d13e45bf_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
