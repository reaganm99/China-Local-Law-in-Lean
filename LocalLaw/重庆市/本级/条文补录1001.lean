import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c490ba76abd3_38 : Rule := ⟨"c490ba76abd3_38", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_c490ba76abd3_38 (x : Evidence) :
    review check_c490ba76abd3_38 x = .follow ↔ supported check_c490ba76abd3_38 x :=
  supported_iff check_c490ba76abd3_38 x
example : tests check_c490ba76abd3_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d986877e5f66
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c490ba76abd3_41 : Rule := ⟨"c490ba76abd3_41", .criminal, "构成犯罪的"⟩
theorem rule_c490ba76abd3_41 (x : Evidence) :
    review check_c490ba76abd3_41 x = .criminal ↔ supported check_c490ba76abd3_41 x :=
  supported_iff check_c490ba76abd3_41 x
example : tests check_c490ba76abd3_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d630eb2dfddc_60 : Rule := ⟨"d630eb2dfddc_60", .criminal, "构成犯罪的"⟩
theorem rule_d630eb2dfddc_60 (x : Evidence) :
    review check_d630eb2dfddc_60 x = .criminal ↔ supported check_d630eb2dfddc_60 x :=
  supported_iff check_d630eb2dfddc_60 x
example : tests check_d630eb2dfddc_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第六十一条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d630eb2dfddc_61 : Rule := ⟨"d630eb2dfddc_61", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_d630eb2dfddc_61 (x : Evidence) :
    review check_d630eb2dfddc_61 x = .follow ↔ supported check_d630eb2dfddc_61 x :=
  supported_iff check_d630eb2dfddc_61 x
example : tests check_d630eb2dfddc_61 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_50f12768379e_67 : Rule := ⟨"50f12768379e_67", .criminal, "构成犯罪的"⟩
theorem rule_50f12768379e_67 (x : Evidence) :
    review check_50f12768379e_67 x = .criminal ↔ supported check_50f12768379e_67 x :=
  supported_iff check_50f12768379e_67 x
example : tests check_50f12768379e_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0dd2d8b7571c_52 : Rule := ⟨"0dd2d8b7571c_52", .criminal, "构成犯罪的"⟩
theorem rule_0dd2d8b7571c_52 (x : Evidence) :
    review check_0dd2d8b7571c_52 x = .criminal ↔ supported check_0dd2d8b7571c_52 x :=
  supported_iff check_0dd2d8b7571c_52 x
example : tests check_0dd2d8b7571c_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_300e74380f35_41 : Rule := ⟨"300e74380f35_41", .criminal, "构成犯罪的"⟩
theorem rule_300e74380f35_41 (x : Evidence) :
    review check_300e74380f35_41 x = .criminal ↔ supported check_300e74380f35_41 x :=
  supported_iff check_300e74380f35_41 x
example : tests check_300e74380f35_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5bd3ef40f0e4_45 : Rule := ⟨"5bd3ef40f0e4_45", .criminal, "构成犯罪的"⟩
theorem rule_5bd3ef40f0e4_45 (x : Evidence) :
    review check_5bd3ef40f0e4_45 x = .criminal ↔ supported check_5bd3ef40f0e4_45 x :=
  supported_iff check_5bd3ef40f0e4_45 x
example : tests check_5bd3ef40f0e4_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b38fdc929af_52 : Rule := ⟨"9b38fdc929af_52", .criminal, "构成犯罪的"⟩
theorem rule_9b38fdc929af_52 (x : Evidence) :
    review check_9b38fdc929af_52 x = .criminal ↔ supported check_9b38fdc929af_52 x :=
  supported_iff check_9b38fdc929af_52 x
example : tests check_9b38fdc929af_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a891e7501187_21 : Rule := ⟨"a891e7501187_21", .criminal, "构成犯罪的"⟩
theorem rule_a891e7501187_21 (x : Evidence) :
    review check_a891e7501187_21 x = .criminal ↔ supported check_a891e7501187_21 x :=
  supported_iff check_a891e7501187_21 x
example : tests check_a891e7501187_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a891e7501187_23 : Rule := ⟨"a891e7501187_23", .criminal, "构成犯罪的"⟩
theorem rule_a891e7501187_23 (x : Evidence) :
    review check_a891e7501187_23 x = .criminal ↔ supported check_a891e7501187_23 x :=
  supported_iff check_a891e7501187_23 x
example : tests check_a891e7501187_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c2cf33144fc_59 : Rule := ⟨"1c2cf33144fc_59", .criminal, "构成犯罪的"⟩
theorem rule_1c2cf33144fc_59 (x : Evidence) :
    review check_1c2cf33144fc_59 x = .criminal ↔ supported check_1c2cf33144fc_59 x :=
  supported_iff check_1c2cf33144fc_59 x
example : tests check_1c2cf33144fc_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1c2cf33144fc_60 : Rule := ⟨"1c2cf33144fc_60", .criminal, "构成犯罪的"⟩
theorem rule_1c2cf33144fc_60 (x : Evidence) :
    review check_1c2cf33144fc_60 x = .criminal ↔ supported check_1c2cf33144fc_60 x :=
  supported_iff check_1c2cf33144fc_60 x
example : tests check_1c2cf33144fc_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6771ebc2688f_53 : Rule := ⟨"6771ebc2688f_53", .criminal, "构成犯罪的"⟩
theorem rule_6771ebc2688f_53 (x : Evidence) :
    review check_6771ebc2688f_53 x = .criminal ↔ supported check_6771ebc2688f_53 x :=
  supported_iff check_6771ebc2688f_53 x
example : tests check_6771ebc2688f_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_324ff434fc20_40 : Rule := ⟨"324ff434fc20_40", .criminal, "构成犯罪的"⟩
theorem rule_324ff434fc20_40 (x : Evidence) :
    review check_324ff434fc20_40 x = .criminal ↔ supported check_324ff434fc20_40 x :=
  supported_iff check_324ff434fc20_40 x
example : tests check_324ff434fc20_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c990bc963472
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_324ff434fc20_42 : Rule := ⟨"324ff434fc20_42", .criminal, "构成犯罪的"⟩
theorem rule_324ff434fc20_42 (x : Evidence) :
    review check_324ff434fc20_42 x = .criminal ↔ supported check_324ff434fc20_42 x :=
  supported_iff check_324ff434fc20_42 x
example : tests check_324ff434fc20_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f803890da3c_24 : Rule := ⟨"7f803890da3c_24", .criminal, "构成犯罪的"⟩
theorem rule_7f803890da3c_24 (x : Evidence) :
    review check_7f803890da3c_24 x = .criminal ↔ supported check_7f803890da3c_24 x :=
  supported_iff check_7f803890da3c_24 x
example : tests check_7f803890da3c_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e8bbcef12b25_62 : Rule := ⟨"e8bbcef12b25_62", .criminal, "构成犯罪的"⟩
theorem rule_e8bbcef12b25_62 (x : Evidence) :
    review check_e8bbcef12b25_62 x = .criminal ↔ supported check_e8bbcef12b25_62 x :=
  supported_iff check_e8bbcef12b25_62 x
example : tests check_e8bbcef12b25_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e8bbcef12b25_63 : Rule := ⟨"e8bbcef12b25_63", .criminal, "构成犯罪的"⟩
theorem rule_e8bbcef12b25_63 (x : Evidence) :
    review check_e8bbcef12b25_63 x = .criminal ↔ supported check_e8bbcef12b25_63 x :=
  supported_iff check_e8bbcef12b25_63 x
example : tests check_e8bbcef12b25_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bbf1aaed97cc_30 : Rule := ⟨"bbf1aaed97cc_30", .criminal, "构成犯罪的"⟩
theorem rule_bbf1aaed97cc_30 (x : Evidence) :
    review check_bbf1aaed97cc_30 x = .criminal ↔ supported check_bbf1aaed97cc_30 x :=
  supported_iff check_bbf1aaed97cc_30 x
example : tests check_bbf1aaed97cc_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bd6e978d743a_69 : Rule := ⟨"bd6e978d743a_69", .criminal, "构成犯罪的"⟩
theorem rule_bd6e978d743a_69 (x : Evidence) :
    review check_bd6e978d743a_69 x = .criminal ↔ supported check_bd6e978d743a_69 x :=
  supported_iff check_bd6e978d743a_69 x
example : tests check_bd6e978d743a_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6e6436cdffa_25 : Rule := ⟨"d6e6436cdffa_25", .criminal, "构成犯罪的"⟩
theorem rule_d6e6436cdffa_25 (x : Evidence) :
    review check_d6e6436cdffa_25 x = .criminal ↔ supported check_d6e6436cdffa_25 x :=
  supported_iff check_d6e6436cdffa_25 x
example : tests check_d6e6436cdffa_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d6e6436cdffa_26 : Rule := ⟨"d6e6436cdffa_26", .criminal, "构成犯罪的"⟩
theorem rule_d6e6436cdffa_26 (x : Evidence) :
    review check_d6e6436cdffa_26 x = .criminal ↔ supported check_d6e6436cdffa_26 x :=
  supported_iff check_d6e6436cdffa_26 x
example : tests check_d6e6436cdffa_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10fd189dace9_28 : Rule := ⟨"10fd189dace9_28", .criminal, "构成犯罪的"⟩
theorem rule_10fd189dace9_28 (x : Evidence) :
    review check_10fd189dace9_28 x = .criminal ↔ supported check_10fd189dace9_28 x :=
  supported_iff check_10fd189dace9_28 x
example : tests check_10fd189dace9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751a5f4d5a60
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_10fd189dace9_30 : Rule := ⟨"10fd189dace9_30", .criminal, "构成犯罪的"⟩
theorem rule_10fd189dace9_30 (x : Evidence) :
    review check_10fd189dace9_30 x = .criminal ↔ supported check_10fd189dace9_30 x :=
  supported_iff check_10fd189dace9_30 x
example : tests check_10fd189dace9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_4a656ddb1a62_45 : Rule := ⟨"4a656ddb1a62_45", .criminal, "构成犯罪的"⟩
theorem rule_4a656ddb1a62_45 (x : Evidence) :
    review check_4a656ddb1a62_45 x = .criminal ↔ supported check_4a656ddb1a62_45 x :=
  supported_iff check_4a656ddb1a62_45 x
example : tests check_4a656ddb1a62_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7f757487f8e1_69 : Rule := ⟨"7f757487f8e1_69", .criminal, "构成犯罪的"⟩
theorem rule_7f757487f8e1_69 (x : Evidence) :
    review check_7f757487f8e1_69 x = .criminal ↔ supported check_7f757487f8e1_69 x :=
  supported_iff check_7f757487f8e1_69 x
example : tests check_7f757487f8e1_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a84a58ef79c_16 : Rule := ⟨"3a84a58ef79c_16", .criminal, "构成犯罪的"⟩
theorem rule_3a84a58ef79c_16 (x : Evidence) :
    review check_3a84a58ef79c_16 x = .criminal ↔ supported check_3a84a58ef79c_16 x :=
  supported_iff check_3a84a58ef79c_16 x
example : tests check_3a84a58ef79c_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市单位内部治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd1e8d4d4d43
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a84a58ef79c_17 : Rule := ⟨"3a84a58ef79c_17", .criminal, "构成犯罪的"⟩
theorem rule_3a84a58ef79c_17 (x : Evidence) :
    review check_3a84a58ef79c_17 x = .criminal ↔ supported check_3a84a58ef79c_17 x :=
  supported_iff check_3a84a58ef79c_17 x
example : tests check_3a84a58ef79c_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181841cea5701841d7c62aa01c2
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1e0c451093a7_34 : Rule := ⟨"1e0c451093a7_34", .criminal, "构成犯罪的"⟩
theorem rule_1e0c451093a7_34 (x : Evidence) :
    review check_1e0c451093a7_34 x = .criminal ↔ supported check_1e0c451093a7_34 x :=
  supported_iff check_1e0c451093a7_34 x
example : tests check_1e0c451093a7_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d98dafb25fb8
原文节选
第二十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定；
法律行政法规转致
-/
def check_60242b3cbdaf_28 : Rule := ⟨"60242b3cbdaf_28", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_60242b3cbdaf_28 (x : Evidence) :
    review check_60242b3cbdaf_28 x = .follow ↔ supported check_60242b3cbdaf_28 x :=
  supported_iff check_60242b3cbdaf_28 x
example : tests check_60242b3cbdaf_28 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c7dc6621b01a_31 : Rule := ⟨"c7dc6621b01a_31", .criminal, "构成犯罪的"⟩
theorem rule_c7dc6621b01a_31 (x : Evidence) :
    review check_c7dc6621b01a_31 x = .criminal ↔ supported check_c7dc6621b01a_31 x :=
  supported_iff check_c7dc6621b01a_31 x
example : tests check_c7dc6621b01a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dcc49163d979_41 : Rule := ⟨"dcc49163d979_41", .criminal, "构成犯罪的"⟩
theorem rule_dcc49163d979_41 (x : Evidence) :
    review check_dcc49163d979_41 x = .criminal ↔ supported check_dcc49163d979_41 x :=
  supported_iff check_dcc49163d979_41 x
example : tests check_dcc49163d979_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5731f35a7
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2f111a027c4_48 : Rule := ⟨"b2f111a027c4_48", .criminal, "构成犯罪的"⟩
theorem rule_b2f111a027c4_48 (x : Evidence) :
    review check_b2f111a027c4_48 x = .criminal ↔ supported check_b2f111a027c4_48 x :=
  supported_iff check_b2f111a027c4_48 x
example : tests check_b2f111a027c4_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128091c424b06
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ea413b64fcc3_36 : Rule := ⟨"ea413b64fcc3_36", .criminal, "构成犯罪的"⟩
theorem rule_ea413b64fcc3_36 (x : Evidence) :
    review check_ea413b64fcc3_36 x = .criminal ↔ supported check_ea413b64fcc3_36 x :=
  supported_iff check_ea413b64fcc3_36 x
example : tests check_ea413b64fcc3_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_093e81c0475a_93 : Rule := ⟨"093e81c0475a_93", .criminal, "构成犯罪的"⟩
theorem rule_093e81c0475a_93 (x : Evidence) :
    review check_093e81c0475a_93 x = .criminal ↔ supported check_093e81c0475a_93 x :=
  supported_iff check_093e81c0475a_93 x
example : tests check_093e81c0475a_93 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第九十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_093e81c0475a_98 : Rule := ⟨"093e81c0475a_98", .criminal, "构成犯罪的"⟩
theorem rule_093e81c0475a_98 (x : Evidence) :
    review check_093e81c0475a_98 x = .criminal ↔ supported check_093e81c0475a_98 x :=
  supported_iff check_093e81c0475a_98 x
example : tests check_093e81c0475a_98 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b075860833a9f
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c676c9272f7e_42 : Rule := ⟨"c676c9272f7e_42", .criminal, "构成犯罪的"⟩
theorem rule_c676c9272f7e_42 (x : Evidence) :
    review check_c676c9272f7e_42 x = .criminal ↔ supported check_c676c9272f7e_42 x :=
  supported_iff check_c676c9272f7e_42 x
example : tests check_c676c9272f7e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d91112b9b8a_38 : Rule := ⟨"5d91112b9b8a_38", .criminal, "构成犯罪的"⟩
theorem rule_5d91112b9b8a_38 (x : Evidence) :
    review check_5d91112b9b8a_38 x = .criminal ↔ supported check_5d91112b9b8a_38 x :=
  supported_iff check_5d91112b9b8a_38 x
example : tests check_5d91112b9b8a_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be7bfb6ca5d0_80 : Rule := ⟨"be7bfb6ca5d0_80", .criminal, "构成犯罪的"⟩
theorem rule_be7bfb6ca5d0_80 (x : Evidence) :
    review check_be7bfb6ca5d0_80 x = .criminal ↔ supported check_be7bfb6ca5d0_80 x :=
  supported_iff check_be7bfb6ca5d0_80 x
example : tests check_be7bfb6ca5d0_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第九十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be7bfb6ca5d0_92 : Rule := ⟨"be7bfb6ca5d0_92", .criminal, "构成犯罪的"⟩
theorem rule_be7bfb6ca5d0_92 (x : Evidence) :
    review check_be7bfb6ca5d0_92 x = .criminal ↔ supported check_be7bfb6ca5d0_92 x :=
  supported_iff check_be7bfb6ca5d0_92 x
example : tests check_be7bfb6ca5d0_92 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f74a22250d8_43 : Rule := ⟨"3f74a22250d8_43", .criminal, "构成犯罪的"⟩
theorem rule_3f74a22250d8_43 (x : Evidence) :
    review check_3f74a22250d8_43 x = .criminal ↔ supported check_3f74a22250d8_43 x :=
  supported_iff check_3f74a22250d8_43 x
example : tests check_3f74a22250d8_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第七十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5ac1555f3637_70 : Rule := ⟨"5ac1555f3637_70", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_5ac1555f3637_70 (x : Evidence) :
    review check_5ac1555f3637_70 x = .criminal ↔ supported check_5ac1555f3637_70 x :=
  supported_iff check_5ac1555f3637_70 x
example : tests check_5ac1555f3637_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ddbca4bca15_49 : Rule := ⟨"6ddbca4bca15_49", .criminal, "构成犯罪的"⟩
theorem rule_6ddbca4bca15_49 (x : Evidence) :
    review check_6ddbca4bca15_49 x = .criminal ↔ supported check_6ddbca4bca15_49 x :=
  supported_iff check_6ddbca4bca15_49 x
example : tests check_6ddbca4bca15_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第八十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01c5111672d9_84 : Rule := ⟨"01c5111672d9_84", .criminal, "构成犯罪的"⟩
theorem rule_01c5111672d9_84 (x : Evidence) :
    review check_01c5111672d9_84 x = .criminal ↔ supported check_01c5111672d9_84 x :=
  supported_iff check_01c5111672d9_84 x
example : tests check_01c5111672d9_84 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第八十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_01c5111672d9_85 : Rule := ⟨"01c5111672d9_85", .criminal, "构成犯罪的"⟩
theorem rule_01c5111672d9_85 (x : Evidence) :
    review check_01c5111672d9_85 x = .criminal ↔ supported check_01c5111672d9_85 x :=
  supported_iff check_01c5111672d9_85 x
example : tests check_01c5111672d9_85 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b84bd87824c1_36 : Rule := ⟨"b84bd87824c1_36", .criminal, "构成犯罪的"⟩
theorem rule_b84bd87824c1_36 (x : Evidence) :
    review check_b84bd87824c1_36 x = .criminal ↔ supported check_b84bd87824c1_36 x :=
  supported_iff check_b84bd87824c1_36 x
example : tests check_b84bd87824c1_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb459f0b56b4_63 : Rule := ⟨"bb459f0b56b4_63", .criminal, "构成犯罪的"⟩
theorem rule_bb459f0b56b4_63 (x : Evidence) :
    review check_bb459f0b56b4_63 x = .criminal ↔ supported check_bb459f0b56b4_63 x :=
  supported_iff check_bb459f0b56b4_63 x
example : tests check_bb459f0b56b4_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e06597f54209_37 : Rule := ⟨"e06597f54209_37", .criminal, "构成犯罪的"⟩
theorem rule_e06597f54209_37 (x : Evidence) :
    review check_e06597f54209_37 x = .criminal ↔ supported check_e06597f54209_37 x :=
  supported_iff check_e06597f54209_37 x
example : tests check_e06597f54209_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e06597f54209_39 : Rule := ⟨"e06597f54209_39", .criminal, "构成犯罪的"⟩
theorem rule_e06597f54209_39 (x : Evidence) :
    review check_e06597f54209_39 x = .criminal ↔ supported check_e06597f54209_39 x :=
  supported_iff check_e06597f54209_39 x
example : tests check_e06597f54209_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128652db72412
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d665c54bbbc_57 : Rule := ⟨"9d665c54bbbc_57", .criminal, "构成犯罪的"⟩
theorem rule_9d665c54bbbc_57 (x : Evidence) :
    review check_9d665c54bbbc_57 x = .criminal ↔ supported check_9d665c54bbbc_57 x :=
  supported_iff check_9d665c54bbbc_57 x
example : tests check_9d665c54bbbc_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a76a38920ba6_65 : Rule := ⟨"a76a38920ba6_65", .criminal, "构成犯罪的"⟩
theorem rule_a76a38920ba6_65 (x : Evidence) :
    review check_a76a38920ba6_65 x = .criminal ↔ supported check_a76a38920ba6_65 x :=
  supported_iff check_a76a38920ba6_65 x
example : tests check_a76a38920ba6_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e5e70d0fa486_50 : Rule := ⟨"e5e70d0fa486_50", .criminal, "构成犯罪的"⟩
theorem rule_e5e70d0fa486_50 (x : Evidence) :
    review check_e5e70d0fa486_50 x = .criminal ↔ supported check_e5e70d0fa486_50 x :=
  supported_iff check_e5e70d0fa486_50 x
example : tests check_e5e70d0fa486_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7d876fb22de_33 : Rule := ⟨"e7d876fb22de_33", .criminal, "构成犯罪的"⟩
theorem rule_e7d876fb22de_33 (x : Evidence) :
    review check_e7d876fb22de_33 x = .criminal ↔ supported check_e7d876fb22de_33 x :=
  supported_iff check_e7d876fb22de_33 x
example : tests check_e7d876fb22de_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc0456dfb0b0_40 : Rule := ⟨"dc0456dfb0b0_40", .criminal, "构成犯罪的"⟩
theorem rule_dc0456dfb0b0_40 (x : Evidence) :
    review check_dc0456dfb0b0_40 x = .criminal ↔ supported check_dc0456dfb0b0_40 x :=
  supported_iff check_dc0456dfb0b0_40 x
example : tests check_dc0456dfb0b0_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019172d314cb6ba0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc0456dfb0b0_42 : Rule := ⟨"dc0456dfb0b0_42", .criminal, "构成犯罪的"⟩
theorem rule_dc0456dfb0b0_42 (x : Evidence) :
    review check_dc0456dfb0b0_42 x = .criminal ↔ supported check_dc0456dfb0b0_42 x :=
  supported_iff check_dc0456dfb0b0_42 x
example : tests check_dc0456dfb0b0_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24fccb016346_22 : Rule := ⟨"24fccb016346_22", .criminal, "构成犯罪的"⟩
theorem rule_24fccb016346_22 (x : Evidence) :
    review check_24fccb016346_22 x = .criminal ↔ supported check_24fccb016346_22 x :=
  supported_iff check_24fccb016346_22 x
example : tests check_24fccb016346_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819dea05ac9
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_24fccb016346_23 : Rule := ⟨"24fccb016346_23", .criminal, "构成犯罪的"⟩
theorem rule_24fccb016346_23 (x : Evidence) :
    review check_24fccb016346_23 x = .criminal ↔ supported check_24fccb016346_23 x :=
  supported_iff check_24fccb016346_23 x
example : tests check_24fccb016346_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_03ddb6e88d9a_29 : Rule := ⟨"03ddb6e88d9a_29", .criminal, "构成犯罪的"⟩
theorem rule_03ddb6e88d9a_29 (x : Evidence) :
    review check_03ddb6e88d9a_29 x = .criminal ↔ supported check_03ddb6e88d9a_29 x :=
  supported_iff check_03ddb6e88d9a_29 x
example : tests check_03ddb6e88d9a_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e957d3c4857e_44 : Rule := ⟨"e957d3c4857e_44", .criminal, "构成犯罪的"⟩
theorem rule_e957d3c4857e_44 (x : Evidence) :
    review check_e957d3c4857e_44 x = .criminal ↔ supported check_e957d3c4857e_44 x :=
  supported_iff check_e957d3c4857e_44 x
example : tests check_e957d3c4857e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_637354c87c7d_40 : Rule := ⟨"637354c87c7d_40", .criminal, "构成犯罪的"⟩
theorem rule_637354c87c7d_40 (x : Evidence) :
    review check_637354c87c7d_40 x = .criminal ↔ supported check_637354c87c7d_40 x :=
  supported_iff check_637354c87c7d_40 x
example : tests check_637354c87c7d_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第四十二条（节选）　违反本办法规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d8770e9b5b00_42 : Rule := ⟨"d8770e9b5b00_42", .criminal, "违反本办法规定，构成犯罪的"⟩
theorem rule_d8770e9b5b00_42 (x : Evidence) :
    review check_d8770e9b5b00_42 x = .criminal ↔ supported check_d8770e9b5b00_42 x :=
  supported_iff check_d8770e9b5b00_42 x
example : tests check_d8770e9b5b00_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdcd4dad9c90_23 : Rule := ⟨"bdcd4dad9c90_23", .criminal, "构成犯罪的"⟩
theorem rule_bdcd4dad9c90_23 (x : Evidence) :
    review check_bdcd4dad9c90_23 x = .criminal ↔ supported check_bdcd4dad9c90_23 x :=
  supported_iff check_bdcd4dad9c90_23 x
example : tests check_bdcd4dad9c90_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第六十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_540e00300e52_67 : Rule := ⟨"540e00300e52_67", .criminal, "构成犯罪的"⟩
theorem rule_540e00300e52_67 (x : Evidence) :
    review check_540e00300e52_67 x = .criminal ↔ supported check_540e00300e52_67 x :=
  supported_iff check_540e00300e52_67 x
example : tests check_540e00300e52_67 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_540e00300e52_70 : Rule := ⟨"540e00300e52_70", .criminal, "构成犯罪的"⟩
theorem rule_540e00300e52_70 (x : Evidence) :
    review check_540e00300e52_70 x = .criminal ↔ supported check_540e00300e52_70 x :=
  supported_iff check_540e00300e52_70 x
example : tests check_540e00300e52_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9235339d2
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c88e19429304_41 : Rule := ⟨"c88e19429304_41", .criminal, "构成犯罪的"⟩
theorem rule_c88e19429304_41 (x : Evidence) :
    review check_c88e19429304_41 x = .criminal ↔ supported check_c88e19429304_41 x :=
  supported_iff check_c88e19429304_41 x
example : tests check_c88e19429304_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5dc78122069b_52 : Rule := ⟨"5dc78122069b_52", .criminal, "构成犯罪的"⟩
theorem rule_5dc78122069b_52 (x : Evidence) :
    review check_5dc78122069b_52 x = .criminal ↔ supported check_5dc78122069b_52 x :=
  supported_iff check_5dc78122069b_52 x
example : tests check_5dc78122069b_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0efdf1de99bd_51 : Rule := ⟨"0efdf1de99bd_51", .criminal, "构成犯罪的"⟩
theorem rule_0efdf1de99bd_51 (x : Evidence) :
    review check_0efdf1de99bd_51 x = .criminal ↔ supported check_0efdf1de99bd_51 x :=
  supported_iff check_0efdf1de99bd_51 x
example : tests check_0efdf1de99bd_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十九条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_9502480e74c6_59 : Rule := ⟨"9502480e74c6_59", .regulations, "法律、法规另有规定的"⟩
theorem rule_9502480e74c6_59 (x : Evidence) :
    review check_9502480e74c6_59 x = .follow ↔ supported check_9502480e74c6_59 x :=
  supported_iff check_9502480e74c6_59 x
example : tests check_9502480e74c6_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9502480e74c6_63 : Rule := ⟨"9502480e74c6_63", .criminal, "构成犯罪的"⟩
theorem rule_9502480e74c6_63 (x : Evidence) :
    review check_9502480e74c6_63 x = .criminal ↔ supported check_9502480e74c6_63 x :=
  supported_iff check_9502480e74c6_63 x
example : tests check_9502480e74c6_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_16d9b2888cc0_34 : Rule := ⟨"16d9b2888cc0_34", .criminal, "构成犯罪的"⟩
theorem rule_16d9b2888cc0_34 (x : Evidence) :
    review check_16d9b2888cc0_34 x = .criminal ↔ supported check_16d9b2888cc0_34 x :=
  supported_iff check_16d9b2888cc0_34 x
example : tests check_16d9b2888cc0_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第四十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_16d9b2888cc0_40 : Rule := ⟨"16d9b2888cc0_40", .regulations, "法律、法规另有规定的"⟩
theorem rule_16d9b2888cc0_40 (x : Evidence) :
    review check_16d9b2888cc0_40 x = .follow ↔ supported check_16d9b2888cc0_40 x :=
  supported_iff check_16d9b2888cc0_40 x
example : tests check_16d9b2888cc0_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第四十一条（节选）　违反本条例的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_5bd4a108cdc1_41 : Rule := ⟨"5bd4a108cdc1_41", .regulations, "违反本条例的行为，法律、法规已有处罚规定的"⟩
theorem rule_5bd4a108cdc1_41 (x : Evidence) :
    review check_5bd4a108cdc1_41 x = .follow ↔ supported check_5bd4a108cdc1_41 x :=
  supported_iff check_5bd4a108cdc1_41 x
example : tests check_5bd4a108cdc1_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_319d75fe0530_54 : Rule := ⟨"319d75fe0530_54", .criminal, "构成犯罪的"⟩
theorem rule_319d75fe0530_54 (x : Evidence) :
    review check_319d75fe0530_54 x = .criminal ↔ supported check_319d75fe0530_54 x :=
  supported_iff check_319d75fe0530_54 x
example : tests check_319d75fe0530_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ebebb7db639a_31 : Rule := ⟨"ebebb7db639a_31", .criminal, "构成犯罪的"⟩
theorem rule_ebebb7db639a_31 (x : Evidence) :
    review check_ebebb7db639a_31 x = .criminal ↔ supported check_ebebb7db639a_31 x :=
  supported_iff check_ebebb7db639a_31 x
example : tests check_ebebb7db639a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48c03fe9e630_34 : Rule := ⟨"48c03fe9e630_34", .criminal, "构成犯罪的"⟩
theorem rule_48c03fe9e630_34 (x : Evidence) :
    review check_48c03fe9e630_34 x = .criminal ↔ supported check_48c03fe9e630_34 x :=
  supported_iff check_48c03fe9e630_34 x
example : tests check_48c03fe9e630_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3e27370ee86_28 : Rule := ⟨"a3e27370ee86_28", .criminal, "构成犯罪的"⟩
theorem rule_a3e27370ee86_28 (x : Evidence) :
    review check_a3e27370ee86_28 x = .criminal ↔ supported check_a3e27370ee86_28 x :=
  supported_iff check_a3e27370ee86_28 x
example : tests check_a3e27370ee86_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3e27370ee86_30 : Rule := ⟨"a3e27370ee86_30", .criminal, "构成犯罪的"⟩
theorem rule_a3e27370ee86_30 (x : Evidence) :
    review check_a3e27370ee86_30 x = .criminal ↔ supported check_a3e27370ee86_30 x :=
  supported_iff check_a3e27370ee86_30 x
example : tests check_a3e27370ee86_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f11611e42
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_a3e27370ee86_32 : Rule := ⟨"a3e27370ee86_32", .criminal, "构成犯罪的"⟩
theorem rule_a3e27370ee86_32 (x : Evidence) :
    review check_a3e27370ee86_32 x = .criminal ↔ supported check_a3e27370ee86_32 x :=
  supported_iff check_a3e27370ee86_32 x
example : tests check_a3e27370ee86_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第七十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52e643524797_75 : Rule := ⟨"52e643524797_75", .criminal, "构成犯罪的"⟩
theorem rule_52e643524797_75 (x : Evidence) :
    review check_52e643524797_75 x = .criminal ↔ supported check_52e643524797_75 x :=
  supported_iff check_52e643524797_75 x
example : tests check_52e643524797_75 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第七十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52e643524797_79 : Rule := ⟨"52e643524797_79", .criminal, "构成犯罪的"⟩
theorem rule_52e643524797_79 (x : Evidence) :
    review check_52e643524797_79 x = .criminal ↔ supported check_52e643524797_79 x :=
  supported_iff check_52e643524797_79 x
example : tests check_52e643524797_79 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2f43f6bf354_36 : Rule := ⟨"c2f43f6bf354_36", .criminal, "构成犯罪的"⟩
theorem rule_c2f43f6bf354_36 (x : Evidence) :
    review check_c2f43f6bf354_36 x = .criminal ↔ supported check_c2f43f6bf354_36 x :=
  supported_iff check_c2f43f6bf354_36 x
example : tests check_c2f43f6bf354_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e64bb3ae9cd4_37 : Rule := ⟨"e64bb3ae9cd4_37", .criminal, "构成犯罪的"⟩
theorem rule_e64bb3ae9cd4_37 (x : Evidence) :
    review check_e64bb3ae9cd4_37 x = .criminal ↔ supported check_e64bb3ae9cd4_37 x :=
  supported_iff check_e64bb3ae9cd4_37 x
example : tests check_e64bb3ae9cd4_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99ba332f51f2_52 : Rule := ⟨"99ba332f51f2_52", .criminal, "构成犯罪的"⟩
theorem rule_99ba332f51f2_52 (x : Evidence) :
    review check_99ba332f51f2_52 x = .criminal ↔ supported check_99ba332f51f2_52 x :=
  supported_iff check_99ba332f51f2_52 x
example : tests check_99ba332f51f2_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6bd4072b5580_42 : Rule := ⟨"6bd4072b5580_42", .criminal, "构成犯罪的"⟩
theorem rule_6bd4072b5580_42 (x : Evidence) :
    review check_6bd4072b5580_42 x = .criminal ↔ supported check_6bd4072b5580_42 x :=
  supported_iff check_6bd4072b5580_42 x
example : tests check_6bd4072b5580_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b47cd5a9146_38 : Rule := ⟨"9b47cd5a9146_38", .criminal, "构成犯罪的"⟩
theorem rule_9b47cd5a9146_38 (x : Evidence) :
    review check_9b47cd5a9146_38 x = .criminal ↔ supported check_9b47cd5a9146_38 x :=
  supported_iff check_9b47cd5a9146_38 x
example : tests check_9b47cd5a9146_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3319b6f498f7_52 : Rule := ⟨"3319b6f498f7_52", .criminal, "构成犯罪的"⟩
theorem rule_3319b6f498f7_52 (x : Evidence) :
    review check_3319b6f498f7_52 x = .criminal ↔ supported check_3319b6f498f7_52 x :=
  supported_iff check_3319b6f498f7_52 x
example : tests check_3319b6f498f7_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3319b6f498f7_53 : Rule := ⟨"3319b6f498f7_53", .criminal, "构成犯罪的"⟩
theorem rule_3319b6f498f7_53 (x : Evidence) :
    review check_3319b6f498f7_53 x = .criminal ↔ supported check_3319b6f498f7_53 x :=
  supported_iff check_3319b6f498f7_53 x
example : tests check_3319b6f498f7_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3319b6f498f7_59 : Rule := ⟨"3319b6f498f7_59", .criminal, "构成犯罪的"⟩
theorem rule_3319b6f498f7_59 (x : Evidence) :
    review check_3319b6f498f7_59 x = .criminal ↔ supported check_3319b6f498f7_59 x :=
  supported_iff check_3319b6f498f7_59 x
example : tests check_3319b6f498f7_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3319b6f498f7_60 : Rule := ⟨"3319b6f498f7_60", .criminal, "构成犯罪的"⟩
theorem rule_3319b6f498f7_60 (x : Evidence) :
    review check_3319b6f498f7_60 x = .criminal ↔ supported check_3319b6f498f7_60 x :=
  supported_iff check_3319b6f498f7_60 x
example : tests check_3319b6f498f7_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3319b6f498f7_63 : Rule := ⟨"3319b6f498f7_63", .criminal, "构成犯罪的"⟩
theorem rule_3319b6f498f7_63 (x : Evidence) :
    review check_3319b6f498f7_63 x = .criminal ↔ supported check_3319b6f498f7_63 x :=
  supported_iff check_3319b6f498f7_63 x
example : tests check_3319b6f498f7_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11c7aec901ce
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8932e57a0540_54 : Rule := ⟨"8932e57a0540_54", .criminal, "构成犯罪的"⟩
theorem rule_8932e57a0540_54 (x : Evidence) :
    review check_8932e57a0540_54 x = .criminal ↔ supported check_8932e57a0540_54 x :=
  supported_iff check_8932e57a0540_54 x
example : tests check_8932e57a0540_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e75967f0f818_13 : Rule := ⟨"e75967f0f818_13", .criminal, "构成犯罪的"⟩
theorem rule_e75967f0f818_13 (x : Evidence) :
    review check_e75967f0f818_13 x = .criminal ↔ supported check_e75967f0f818_13 x :=
  supported_iff check_e75967f0f818_13 x
example : tests check_e75967f0f818_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市查禁赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ed6821e09
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e75967f0f818_18 : Rule := ⟨"e75967f0f818_18", .criminal, "构成犯罪的"⟩
theorem rule_e75967f0f818_18 (x : Evidence) :
    review check_e75967f0f818_18 x = .criminal ↔ supported check_e75967f0f818_18 x :=
  supported_iff check_e75967f0f818_18 x
example : tests check_e75967f0f818_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_3439c55e06f6_38 : Rule := ⟨"3439c55e06f6_38", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_3439c55e06f6_38 (x : Evidence) :
    review check_3439c55e06f6_38 x = .follow ↔ supported check_3439c55e06f6_38 x :=
  supported_iff check_3439c55e06f6_38 x
example : tests check_3439c55e06f6_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3439c55e06f6_42 : Rule := ⟨"3439c55e06f6_42", .criminal, "构成犯罪的"⟩
theorem rule_3439c55e06f6_42 (x : Evidence) :
    review check_3439c55e06f6_42 x = .criminal ↔ supported check_3439c55e06f6_42 x :=
  supported_iff check_3439c55e06f6_42 x
example : tests check_3439c55e06f6_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197435eace90ee9
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2fc4ef72123_49 : Rule := ⟨"c2fc4ef72123_49", .criminal, "构成犯罪的"⟩
theorem rule_c2fc4ef72123_49 (x : Evidence) :
    review check_c2fc4ef72123_49 x = .criminal ↔ supported check_c2fc4ef72123_49 x :=
  supported_iff check_c2fc4ef72123_49 x
example : tests check_c2fc4ef72123_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d4537728a74d_47 : Rule := ⟨"d4537728a74d_47", .criminal, "构成犯罪的"⟩
theorem rule_d4537728a74d_47 (x : Evidence) :
    review check_d4537728a74d_47 x = .criminal ↔ supported check_d4537728a74d_47 x :=
  supported_iff check_d4537728a74d_47 x
example : tests check_d4537728a74d_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30103694f75a_31 : Rule := ⟨"30103694f75a_31", .criminal, "构成犯罪的"⟩
theorem rule_30103694f75a_31 (x : Evidence) :
    review check_30103694f75a_31 x = .criminal ↔ supported check_30103694f75a_31 x :=
  supported_iff check_30103694f75a_31 x
example : tests check_30103694f75a_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_30103694f75a_32 : Rule := ⟨"30103694f75a_32", .criminal, "构成犯罪的"⟩
theorem rule_30103694f75a_32 (x : Evidence) :
    review check_30103694f75a_32 x = .criminal ↔ supported check_30103694f75a_32 x :=
  supported_iff check_30103694f75a_32 x
example : tests check_30103694f75a_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd5608711513_34 : Rule := ⟨"dd5608711513_34", .criminal, "构成犯罪的"⟩
theorem rule_dd5608711513_34 (x : Evidence) :
    review check_dd5608711513_34 x = .criminal ↔ supported check_dd5608711513_34 x :=
  supported_iff check_dd5608711513_34 x
example : tests check_dd5608711513_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd5608711513_36 : Rule := ⟨"dd5608711513_36", .criminal, "构成犯罪的"⟩
theorem rule_dd5608711513_36 (x : Evidence) :
    review check_dd5608711513_36 x = .criminal ↔ supported check_dd5608711513_36 x :=
  supported_iff check_dd5608711513_36 x
example : tests check_dd5608711513_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民用航空条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aeaff8dfa986_58 : Rule := ⟨"aeaff8dfa986_58", .criminal, "构成犯罪的"⟩
theorem rule_aeaff8dfa986_58 (x : Evidence) :
    review check_aeaff8dfa986_58 x = .criminal ↔ supported check_aeaff8dfa986_58 x :=
  supported_iff check_aeaff8dfa986_58 x
example : tests check_aeaff8dfa986_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b9136bcbbbc2_60 : Rule := ⟨"b9136bcbbbc2_60", .criminal, "构成犯罪的"⟩
theorem rule_b9136bcbbbc2_60 (x : Evidence) :
    review check_b9136bcbbbc2_60 x = .criminal ↔ supported check_b9136bcbbbc2_60 x :=
  supported_iff check_b9136bcbbbc2_60 x
example : tests check_b9136bcbbbc2_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bedca01ab4e9_21 : Rule := ⟨"bedca01ab4e9_21", .criminal, "构成犯罪的"⟩
theorem rule_bedca01ab4e9_21 (x : Evidence) :
    review check_bedca01ab4e9_21 x = .criminal ↔ supported check_bedca01ab4e9_21 x :=
  supported_iff check_bedca01ab4e9_21 x
example : tests check_bedca01ab4e9_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bedca01ab4e9_22 : Rule := ⟨"bedca01ab4e9_22", .criminal, "构成犯罪的"⟩
theorem rule_bedca01ab4e9_22 (x : Evidence) :
    review check_bedca01ab4e9_22 x = .criminal ↔ supported check_bedca01ab4e9_22 x :=
  supported_iff check_bedca01ab4e9_22 x
example : tests check_bedca01ab4e9_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_655ed2704514_42 : Rule := ⟨"655ed2704514_42", .criminal, "构成犯罪的"⟩
theorem rule_655ed2704514_42 (x : Evidence) :
    review check_655ed2704514_42 x = .criminal ↔ supported check_655ed2704514_42 x :=
  supported_iff check_655ed2704514_42 x
example : tests check_655ed2704514_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ab1719119f5_45 : Rule := ⟨"9ab1719119f5_45", .criminal, "构成犯罪的"⟩
theorem rule_9ab1719119f5_45 (x : Evidence) :
    review check_9ab1719119f5_45 x = .criminal ↔ supported check_9ab1719119f5_45 x :=
  supported_iff check_9ab1719119f5_45 x
example : tests check_9ab1719119f5_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9ab1719119f5_46 : Rule := ⟨"9ab1719119f5_46", .criminal, "构成犯罪的"⟩
theorem rule_9ab1719119f5_46 (x : Evidence) :
    review check_9ab1719119f5_46 x = .criminal ↔ supported check_9ab1719119f5_46 x :=
  supported_iff check_9ab1719119f5_46 x
example : tests check_9ab1719119f5_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52985f94780a_34 : Rule := ⟨"52985f94780a_34", .criminal, "构成犯罪的"⟩
theorem rule_52985f94780a_34 (x : Evidence) :
    review check_52985f94780a_34 x = .criminal ↔ supported check_52985f94780a_34 x :=
  supported_iff check_52985f94780a_34 x
example : tests check_52985f94780a_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52985f94780a_40 : Rule := ⟨"52985f94780a_40", .criminal, "构成犯罪的"⟩
theorem rule_52985f94780a_40 (x : Evidence) :
    review check_52985f94780a_40 x = .criminal ↔ supported check_52985f94780a_40 x :=
  supported_iff check_52985f94780a_40 x
example : tests check_52985f94780a_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52985f94780a_41 : Rule := ⟨"52985f94780a_41", .criminal, "构成犯罪的"⟩
theorem rule_52985f94780a_41 (x : Evidence) :
    review check_52985f94780a_41 x = .criminal ↔ supported check_52985f94780a_41 x :=
  supported_iff check_52985f94780a_41 x
example : tests check_52985f94780a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d67616795869_40 : Rule := ⟨"d67616795869_40", .criminal, "构成犯罪的"⟩
theorem rule_d67616795869_40 (x : Evidence) :
    review check_d67616795869_40 x = .criminal ↔ supported check_d67616795869_40 x :=
  supported_iff check_d67616795869_40 x
example : tests check_d67616795869_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04601ef9c3f2_58 : Rule := ⟨"04601ef9c3f2_58", .criminal, "构成犯罪的"⟩
theorem rule_04601ef9c3f2_58 (x : Evidence) :
    review check_04601ef9c3f2_58 x = .criminal ↔ supported check_04601ef9c3f2_58 x :=
  supported_iff check_04601ef9c3f2_58 x
example : tests check_04601ef9c3f2_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04601ef9c3f2_59 : Rule := ⟨"04601ef9c3f2_59", .criminal, "构成犯罪的"⟩
theorem rule_04601ef9c3f2_59 (x : Evidence) :
    review check_04601ef9c3f2_59 x = .criminal ↔ supported check_04601ef9c3f2_59 x :=
  supported_iff check_04601ef9c3f2_59 x
example : tests check_04601ef9c3f2_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04601ef9c3f2_60 : Rule := ⟨"04601ef9c3f2_60", .criminal, "构成犯罪的"⟩
theorem rule_04601ef9c3f2_60 (x : Evidence) :
    review check_04601ef9c3f2_60 x = .criminal ↔ supported check_04601ef9c3f2_60 x :=
  supported_iff check_04601ef9c3f2_60 x
example : tests check_04601ef9c3f2_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第七十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e044c29a15fc_77 : Rule := ⟨"e044c29a15fc_77", .criminal, "构成犯罪的"⟩
theorem rule_e044c29a15fc_77 (x : Evidence) :
    review check_e044c29a15fc_77 x = .criminal ↔ supported check_e044c29a15fc_77 x :=
  supported_iff check_e044c29a15fc_77 x
example : tests check_e044c29a15fc_77 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2c1d54f24
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bf2674a0b5d_32 : Rule := ⟨"8bf2674a0b5d_32", .criminal, "构成犯罪的"⟩
theorem rule_8bf2674a0b5d_32 (x : Evidence) :
    review check_8bf2674a0b5d_32 x = .criminal ↔ supported check_8bf2674a0b5d_32 x :=
  supported_iff check_8bf2674a0b5d_32 x
example : tests check_8bf2674a0b5d_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3ff074f40
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9640681e89ec_30 : Rule := ⟨"9640681e89ec_30", .criminal, "构成犯罪的"⟩
theorem rule_9640681e89ec_30 (x : Evidence) :
    review check_9640681e89ec_30 x = .criminal ↔ supported check_9640681e89ec_30 x :=
  supported_iff check_9640681e89ec_30 x
example : tests check_9640681e89ec_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a833291cc530_37 : Rule := ⟨"a833291cc530_37", .criminal, "构成犯罪的"⟩
theorem rule_a833291cc530_37 (x : Evidence) :
    review check_a833291cc530_37 x = .criminal ↔ supported check_a833291cc530_37 x :=
  supported_iff check_a833291cc530_37 x
example : tests check_a833291cc530_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_a833291cc530_39 : Rule := ⟨"a833291cc530_39", .criminal, "构成犯罪的"⟩
theorem rule_a833291cc530_39 (x : Evidence) :
    review check_a833291cc530_39 x = .criminal ↔ supported check_a833291cc530_39 x :=
  supported_iff check_a833291cc530_39 x
example : tests check_a833291cc530_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad1f12f4f01
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ec2ddb23cfc_19 : Rule := ⟨"2ec2ddb23cfc_19", .criminal, "构成犯罪的"⟩
theorem rule_2ec2ddb23cfc_19 (x : Evidence) :
    review check_2ec2ddb23cfc_19 x = .criminal ↔ supported check_2ec2ddb23cfc_19 x :=
  supported_iff check_2ec2ddb23cfc_19 x
example : tests check_2ec2ddb23cfc_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百零二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53b44a05d5c7_102 : Rule := ⟨"53b44a05d5c7_102", .criminal, "构成犯罪的"⟩
theorem rule_53b44a05d5c7_102 (x : Evidence) :
    review check_53b44a05d5c7_102 x = .criminal ↔ supported check_53b44a05d5c7_102 x :=
  supported_iff check_53b44a05d5c7_102 x
example : tests check_53b44a05d5c7_102 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百零四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53b44a05d5c7_104 : Rule := ⟨"53b44a05d5c7_104", .criminal, "构成犯罪的"⟩
theorem rule_53b44a05d5c7_104 (x : Evidence) :
    review check_53b44a05d5c7_104 x = .criminal ↔ supported check_53b44a05d5c7_104 x :=
  supported_iff check_53b44a05d5c7_104 x
example : tests check_53b44a05d5c7_104 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第一百零六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53b44a05d5c7_106 : Rule := ⟨"53b44a05d5c7_106", .criminal, "构成犯罪的"⟩
theorem rule_53b44a05d5c7_106 (x : Evidence) :
    review check_53b44a05d5c7_106 x = .criminal ↔ supported check_53b44a05d5c7_106 x :=
  supported_iff check_53b44a05d5c7_106 x
example : tests check_53b44a05d5c7_106 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第六十八条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_27101f8a98b3_68 : Rule := ⟨"27101f8a98b3_68", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_27101f8a98b3_68 (x : Evidence) :
    review check_27101f8a98b3_68 x = .follow ↔ supported check_27101f8a98b3_68 x :=
  supported_iff check_27101f8a98b3_68 x
example : tests check_27101f8a98b3_68 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb96d22bf72a_42 : Rule := ⟨"fb96d22bf72a_42", .criminal, "构成犯罪的"⟩
theorem rule_fb96d22bf72a_42 (x : Evidence) :
    review check_fb96d22bf72a_42 x = .criminal ↔ supported check_fb96d22bf72a_42 x :=
  supported_iff check_fb96d22bf72a_42 x
example : tests check_fb96d22bf72a_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f728c9b64678_18 : Rule := ⟨"f728c9b64678_18", .criminal, "构成犯罪的"⟩
theorem rule_f728c9b64678_18 (x : Evidence) :
    review check_f728c9b64678_18 x = .criminal ↔ supported check_f728c9b64678_18 x :=
  supported_iff check_f728c9b64678_18 x
example : tests check_f728c9b64678_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019938a83e260c51
原文节选
第四十条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_cadb0a146849_40 : Rule := ⟨"cadb0a146849_40", .regulations, "法律、法规另有规定的"⟩
theorem rule_cadb0a146849_40 (x : Evidence) :
    review check_cadb0a146849_40 x = .follow ↔ supported check_cadb0a146849_40 x :=
  supported_iff check_cadb0a146849_40 x
example : tests check_cadb0a146849_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c0ee4c4494de_22 : Rule := ⟨"c0ee4c4494de_22", .criminal, "构成犯罪的"⟩
theorem rule_c0ee4c4494de_22 (x : Evidence) :
    review check_c0ee4c4494de_22 x = .criminal ↔ supported check_c0ee4c4494de_22 x :=
  supported_iff check_c0ee4c4494de_22 x
example : tests check_c0ee4c4494de_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_380fb232551f_52 : Rule := ⟨"380fb232551f_52", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_380fb232551f_52 (x : Evidence) :
    review check_380fb232551f_52 x = .follow ↔ supported check_380fb232551f_52 x :=
  supported_iff check_380fb232551f_52 x
example : tests check_380fb232551f_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_380fb232551f_53 : Rule := ⟨"380fb232551f_53", .criminal, "构成犯罪的"⟩
theorem rule_380fb232551f_53 (x : Evidence) :
    review check_380fb232551f_53 x = .criminal ↔ supported check_380fb232551f_53 x :=
  supported_iff check_380fb232551f_53 x
example : tests check_380fb232551f_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2af3ded93f5_32 : Rule := ⟨"e2af3ded93f5_32", .criminal, "构成犯罪的"⟩
theorem rule_e2af3ded93f5_32 (x : Evidence) :
    review check_e2af3ded93f5_32 x = .criminal ↔ supported check_e2af3ded93f5_32 x :=
  supported_iff check_e2af3ded93f5_32 x
example : tests check_e2af3ded93f5_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2af3ded93f5_33 : Rule := ⟨"e2af3ded93f5_33", .criminal, "构成犯罪的"⟩
theorem rule_e2af3ded93f5_33 (x : Evidence) :
    review check_e2af3ded93f5_33 x = .criminal ↔ supported check_e2af3ded93f5_33 x :=
  supported_iff check_e2af3ded93f5_33 x
example : tests check_e2af3ded93f5_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2af3ded93f5_34 : Rule := ⟨"e2af3ded93f5_34", .criminal, "构成犯罪的"⟩
theorem rule_e2af3ded93f5_34 (x : Evidence) :
    review check_e2af3ded93f5_34 x = .criminal ↔ supported check_e2af3ded93f5_34 x :=
  supported_iff check_e2af3ded93f5_34 x
example : tests check_e2af3ded93f5_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a6e075c21a58_31 : Rule := ⟨"a6e075c21a58_31", .criminal, "构成犯罪的"⟩
theorem rule_a6e075c21a58_31 (x : Evidence) :
    review check_a6e075c21a58_31 x = .criminal ↔ supported check_a6e075c21a58_31 x :=
  supported_iff check_a6e075c21a58_31 x
example : tests check_a6e075c21a58_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b22c729a5
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f5af2aa51fa_22 : Rule := ⟨"0f5af2aa51fa_22", .criminal, "构成犯罪的"⟩
theorem rule_0f5af2aa51fa_22 (x : Evidence) :
    review check_0f5af2aa51fa_22 x = .criminal ↔ supported check_0f5af2aa51fa_22 x :=
  supported_iff check_0f5af2aa51fa_22 x
example : tests check_0f5af2aa51fa_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d5068a3b091_30 : Rule := ⟨"2d5068a3b091_30", .criminal, "构成犯罪的"⟩
theorem rule_2d5068a3b091_30 (x : Evidence) :
    review check_2d5068a3b091_30 x = .criminal ↔ supported check_2d5068a3b091_30 x :=
  supported_iff check_2d5068a3b091_30 x
example : tests check_2d5068a3b091_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2d5068a3b091_31 : Rule := ⟨"2d5068a3b091_31", .criminal, "构成犯罪的"⟩
theorem rule_2d5068a3b091_31 (x : Evidence) :
    review check_2d5068a3b091_31 x = .criminal ↔ supported check_2d5068a3b091_31 x :=
  supported_iff check_2d5068a3b091_31 x
example : tests check_2d5068a3b091_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《重庆市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818093af5c0180ca682da12299
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5d8cb914bc4c_70 : Rule := ⟨"5d8cb914bc4c_70", .criminal, "构成犯罪的"⟩
theorem rule_5d8cb914bc4c_70 (x : Evidence) :
    review check_5d8cb914bc4c_70 x = .criminal ↔ supported check_5d8cb914bc4c_70 x :=
  supported_iff check_5d8cb914bc4c_70 x
example : tests check_5d8cb914bc4c_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
