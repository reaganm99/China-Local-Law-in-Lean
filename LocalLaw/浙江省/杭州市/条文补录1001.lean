import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第二十四条（节选）　违反本条例规定的行为，法律、法规有法律责任规定的，从其规定。
法律法规转致
-/
def check_83e7f351f0e9_24 : Rule := ⟨"83e7f351f0e9_24", .regulations, "违反本条例规定的行为，法律、法规有法律责任规定的"⟩
theorem rule_83e7f351f0e9_24 (x : Evidence) :
    review check_83e7f351f0e9_24 x = .follow ↔ supported check_83e7f351f0e9_24 x :=
  supported_iff check_83e7f351f0e9_24 x
example : tests check_83e7f351f0e9_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第二十五条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_83e7f351f0e9_25 : Rule := ⟨"83e7f351f0e9_25", .regulations, "法律、法规另有规定的"⟩
theorem rule_83e7f351f0e9_25 (x : Evidence) :
    review check_83e7f351f0e9_25 x = .follow ↔ supported check_83e7f351f0e9_25 x :=
  supported_iff check_83e7f351f0e9_25 x
example : tests check_83e7f351f0e9_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第三十条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7fbaf7880c02_30 : Rule := ⟨"7fbaf7880c02_30", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7fbaf7880c02_30 (x : Evidence) :
    review check_7fbaf7880c02_30 x = .follow ↔ supported check_7fbaf7880c02_30 x :=
  supported_iff check_7fbaf7880c02_30 x
example : tests check_7fbaf7880c02_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第三十一条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_7fbaf7880c02_31 : Rule := ⟨"7fbaf7880c02_31", .criminal, "构成犯罪的"⟩
theorem rule_7fbaf7880c02_31 (x : Evidence) :
    review check_7fbaf7880c02_31 x = .criminal ↔ supported check_7fbaf7880c02_31 x :=
  supported_iff check_7fbaf7880c02_31 x
example : tests check_7fbaf7880c02_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_f8c0ebd8656b_22 : Rule := ⟨"f8c0ebd8656b_22", .regulations, "法律、法规另有规定的"⟩
theorem rule_f8c0ebd8656b_22 (x : Evidence) :
    review check_f8c0ebd8656b_22 x = .follow ↔ supported check_f8c0ebd8656b_22 x :=
  supported_iff check_f8c0ebd8656b_22 x
example : tests check_f8c0ebd8656b_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8c0ebd8656b_37 : Rule := ⟨"f8c0ebd8656b_37", .criminal, "构成犯罪的"⟩
theorem rule_f8c0ebd8656b_37 (x : Evidence) :
    review check_f8c0ebd8656b_37 x = .criminal ↔ supported check_f8c0ebd8656b_37 x :=
  supported_iff check_f8c0ebd8656b_37 x
example : tests check_f8c0ebd8656b_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_05bb26118c4f_43 : Rule := ⟨"05bb26118c4f_43", .criminal, "构成犯罪的"⟩
theorem rule_05bb26118c4f_43 (x : Evidence) :
    review check_05bb26118c4f_43 x = .criminal ↔ supported check_05bb26118c4f_43 x :=
  supported_iff check_05bb26118c4f_43 x
example : tests check_05bb26118c4f_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第五十七条（节选）　违反本条例规定，构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_0d59ff57251f_57 : Rule := ⟨"0d59ff57251f_57", .judicial, "违反本条例规定，构成犯罪的"⟩
theorem rule_0d59ff57251f_57 (x : Evidence) :
    review check_0d59ff57251f_57 x = .judicial ↔ supported check_0d59ff57251f_57 x :=
  supported_iff check_0d59ff57251f_57 x
example : tests check_0d59ff57251f_57 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b4dd39acc1e_42 : Rule := ⟨"1b4dd39acc1e_42", .criminal, "构成犯罪的"⟩
theorem rule_1b4dd39acc1e_42 (x : Evidence) :
    review check_1b4dd39acc1e_42 x = .criminal ↔ supported check_1b4dd39acc1e_42 x :=
  supported_iff check_1b4dd39acc1e_42 x
example : tests check_1b4dd39acc1e_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_51c721a75d5f_34 : Rule := ⟨"51c721a75d5f_34", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_51c721a75d5f_34 (x : Evidence) :
    review check_51c721a75d5f_34 x = .follow ↔ supported check_51c721a75d5f_34 x :=
  supported_iff check_51c721a75d5f_34 x
example : tests check_51c721a75d5f_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_818fff0eb814_54 : Rule := ⟨"818fff0eb814_54", .criminal, "构成犯罪的"⟩
theorem rule_818fff0eb814_54 (x : Evidence) :
    review check_818fff0eb814_54 x = .criminal ↔ supported check_818fff0eb814_54 x :=
  supported_iff check_818fff0eb814_54 x
example : tests check_818fff0eb814_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4aceeae286f2_45 : Rule := ⟨"4aceeae286f2_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4aceeae286f2_45 (x : Evidence) :
    review check_4aceeae286f2_45 x = .follow ↔ supported check_4aceeae286f2_45 x :=
  supported_iff check_4aceeae286f2_45 x
example : tests check_4aceeae286f2_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_c8036594617d_45 : Rule := ⟨"c8036594617d_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_c8036594617d_45 (x : Evidence) :
    review check_c8036594617d_45 x = .follow ↔ supported check_c8036594617d_45 x :=
  supported_iff check_c8036594617d_45 x
example : tests check_c8036594617d_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7856c8760e3_37 : Rule := ⟨"e7856c8760e3_37", .criminal, "构成犯罪的"⟩
theorem rule_e7856c8760e3_37 (x : Evidence) :
    review check_e7856c8760e3_37 x = .criminal ↔ supported check_e7856c8760e3_37 x :=
  supported_iff check_e7856c8760e3_37 x
example : tests check_e7856c8760e3_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7856c8760e3_42 : Rule := ⟨"e7856c8760e3_42", .criminal, "构成犯罪的"⟩
theorem rule_e7856c8760e3_42 (x : Evidence) :
    review check_e7856c8760e3_42 x = .criminal ↔ supported check_e7856c8760e3_42 x :=
  supported_iff check_e7856c8760e3_42 x
example : tests check_e7856c8760e3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_9068ab1e158f_37 : Rule := ⟨"9068ab1e158f_37", .regulations, "对违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_9068ab1e158f_37 (x : Evidence) :
    review check_9068ab1e158f_37 x = .follow ↔ supported check_9068ab1e158f_37 x :=
  supported_iff check_9068ab1e158f_37 x
example : tests check_9068ab1e158f_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9068ab1e158f_50 : Rule := ⟨"9068ab1e158f_50", .criminal, "构成犯罪的"⟩
theorem rule_9068ab1e158f_50 (x : Evidence) :
    review check_9068ab1e158f_50 x = .criminal ↔ supported check_9068ab1e158f_50 x :=
  supported_iff check_9068ab1e158f_50 x
example : tests check_9068ab1e158f_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第二十九条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_ba0a3112b7a6_29 : Rule := ⟨"ba0a3112b7a6_29", .judicial, "构成犯罪的"⟩
theorem rule_ba0a3112b7a6_29 (x : Evidence) :
    review check_ba0a3112b7a6_29 x = .judicial ↔ supported check_ba0a3112b7a6_29 x :=
  supported_iff check_ba0a3112b7a6_29 x
example : tests check_ba0a3112b7a6_29 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_03816d55ea45_59 : Rule := ⟨"03816d55ea45_59", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_03816d55ea45_59 (x : Evidence) :
    review check_03816d55ea45_59 x = .follow ↔ supported check_03816d55ea45_59 x :=
  supported_iff check_03816d55ea45_59 x
example : tests check_03816d55ea45_59 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十八条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_c16ee67cd9bd_18 : Rule := ⟨"c16ee67cd9bd_18", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_c16ee67cd9bd_18 (x : Evidence) :
    review check_c16ee67cd9bd_18 x = .follow ↔ supported check_c16ee67cd9bd_18 x :=
  supported_iff check_c16ee67cd9bd_18 x
example : tests check_c16ee67cd9bd_18 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第二十一条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_d8f27f9cc890_21 : Rule := ⟨"d8f27f9cc890_21", .regulations, "法律、法规另有规定的"⟩
theorem rule_d8f27f9cc890_21 (x : Evidence) :
    review check_d8f27f9cc890_21 x = .follow ↔ supported check_d8f27f9cc890_21 x :=
  supported_iff check_d8f27f9cc890_21 x
example : tests check_d8f27f9cc890_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第二十六条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d2bfdacd0b66_26 : Rule := ⟨"d2bfdacd0b66_26", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d2bfdacd0b66_26 (x : Evidence) :
    review check_d2bfdacd0b66_26 x = .follow ↔ supported check_d2bfdacd0b66_26 x :=
  supported_iff check_d2bfdacd0b66_26 x
example : tests check_d2bfdacd0b66_26 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7f66d2f8b24_30 : Rule := ⟨"e7f66d2f8b24_30", .criminal, "构成犯罪的"⟩
theorem rule_e7f66d2f8b24_30 (x : Evidence) :
    review check_e7f66d2f8b24_30 x = .criminal ↔ supported check_e7f66d2f8b24_30 x :=
  supported_iff check_e7f66d2f8b24_30 x
example : tests check_e7f66d2f8b24_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128531d3912bf
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e7f66d2f8b24_31 : Rule := ⟨"e7f66d2f8b24_31", .criminal, "构成犯罪的"⟩
theorem rule_e7f66d2f8b24_31 (x : Evidence) :
    review check_e7f66d2f8b24_31 x = .criminal ↔ supported check_e7f66d2f8b24_31 x :=
  supported_iff check_e7f66d2f8b24_31 x
example : tests check_e7f66d2f8b24_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_def53be66664_38 : Rule := ⟨"def53be66664_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_def53be66664_38 (x : Evidence) :
    review check_def53be66664_38 x = .follow ↔ supported check_def53be66664_38 x :=
  supported_iff check_def53be66664_38 x
example : tests check_def53be66664_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_75bf4d77c42c_45 : Rule := ⟨"75bf4d77c42c_45", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_75bf4d77c42c_45 (x : Evidence) :
    review check_75bf4d77c42c_45 x = .follow ↔ supported check_75bf4d77c42c_45 x :=
  supported_iff check_75bf4d77c42c_45 x
example : tests check_75bf4d77c42c_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e397102dc86f_39 : Rule := ⟨"e397102dc86f_39", .criminal, "构成犯罪的"⟩
theorem rule_e397102dc86f_39 (x : Evidence) :
    review check_e397102dc86f_39 x = .criminal ↔ supported check_e397102dc86f_39 x :=
  supported_iff check_e397102dc86f_39 x
example : tests check_e397102dc86f_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_151e28daca59_32 : Rule := ⟨"151e28daca59_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_151e28daca59_32 (x : Evidence) :
    review check_151e28daca59_32 x = .follow ↔ supported check_151e28daca59_32 x :=
  supported_iff check_151e28daca59_32 x
example : tests check_151e28daca59_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第二十条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f08faaa45063_20 : Rule := ⟨"f08faaa45063_20", .judicial, "构成犯罪的"⟩
theorem rule_f08faaa45063_20 (x : Evidence) :
    review check_f08faaa45063_20 x = .judicial ↔ supported check_f08faaa45063_20 x :=
  supported_iff check_f08faaa45063_20 x
example : tests check_f08faaa45063_20 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第二十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_f08faaa45063_22 : Rule := ⟨"f08faaa45063_22", .judicial, "构成犯罪的"⟩
theorem rule_f08faaa45063_22 (x : Evidence) :
    review check_f08faaa45063_22 x = .judicial ↔ supported check_f08faaa45063_22 x :=
  supported_iff check_f08faaa45063_22 x
example : tests check_f08faaa45063_22 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2b9df8162897_29 : Rule := ⟨"2b9df8162897_29", .criminal, "构成犯罪的"⟩
theorem rule_2b9df8162897_29 (x : Evidence) :
    review check_2b9df8162897_29 x = .criminal ↔ supported check_2b9df8162897_29 x :=
  supported_iff check_2b9df8162897_29 x
example : tests check_2b9df8162897_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第二十四条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_e0a9b96423fb_24 : Rule := ⟨"e0a9b96423fb_24", .criminal, "构成犯罪的"⟩
theorem rule_e0a9b96423fb_24 (x : Evidence) :
    review check_e0a9b96423fb_24 x = .criminal ↔ supported check_e0a9b96423fb_24 x :=
  supported_iff check_e0a9b96423fb_24 x
example : tests check_e0a9b96423fb_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六十二条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c7039608f55f_62 : Rule := ⟨"c7039608f55f_62", .criminal, "构成犯罪的"⟩
theorem rule_c7039608f55f_62 (x : Evidence) :
    review check_c7039608f55f_62 x = .criminal ↔ supported check_c7039608f55f_62 x :=
  supported_iff check_c7039608f55f_62 x
example : tests check_c7039608f55f_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六十五条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_c7039608f55f_65 : Rule := ⟨"c7039608f55f_65", .judicial, "构成犯罪的"⟩
theorem rule_c7039608f55f_65 (x : Evidence) :
    review check_c7039608f55f_65 x = .judicial ↔ supported check_c7039608f55f_65 x :=
  supported_iff check_c7039608f55f_65 x
example : tests check_c7039608f55f_65 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六十六条（节选）　构成犯罪的，依法追究其刑事责任。
刑事责任分支
-/
def check_c7039608f55f_66 : Rule := ⟨"c7039608f55f_66", .criminal, "构成犯罪的"⟩
theorem rule_c7039608f55f_66 (x : Evidence) :
    review check_c7039608f55f_66 x = .criminal ↔ supported check_c7039608f55f_66 x :=
  supported_iff check_c7039608f55f_66 x
example : tests check_c7039608f55f_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
