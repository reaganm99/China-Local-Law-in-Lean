import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_94404d7f15c9_22 : Rule := ⟨"94404d7f15c9_22", .criminal, "构成犯罪的"⟩
theorem rule_94404d7f15c9_22 (x : Evidence) :
    review check_94404d7f15c9_22 x = .criminal ↔ supported check_94404d7f15c9_22 x :=
  supported_iff check_94404d7f15c9_22 x
example : tests check_94404d7f15c9_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4f52c375c26f_48 : Rule := ⟨"4f52c375c26f_48", .criminal, "构成犯罪的"⟩
theorem rule_4f52c375c26f_48 (x : Evidence) :
    review check_4f52c375c26f_48 x = .criminal ↔ supported check_4f52c375c26f_48 x :=
  supported_iff check_4f52c375c26f_48 x
example : tests check_4f52c375c26f_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee99448100c8
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f6cfb5b52b2d_27 : Rule := ⟨"f6cfb5b52b2d_27", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_f6cfb5b52b2d_27 (x : Evidence) :
    review check_f6cfb5b52b2d_27 x = .follow ↔ supported check_f6cfb5b52b2d_27 x :=
  supported_iff check_f6cfb5b52b2d_27 x
example : tests check_f6cfb5b52b2d_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c040931188e8_35 : Rule := ⟨"c040931188e8_35", .criminal, "构成犯罪的"⟩
theorem rule_c040931188e8_35 (x : Evidence) :
    review check_c040931188e8_35 x = .criminal ↔ supported check_c040931188e8_35 x :=
  supported_iff check_c040931188e8_35 x
example : tests check_c040931188e8_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c040931188e8_36 : Rule := ⟨"c040931188e8_36", .criminal, "构成犯罪的"⟩
theorem rule_c040931188e8_36 (x : Evidence) :
    review check_c040931188e8_36 x = .criminal ↔ supported check_c040931188e8_36 x :=
  supported_iff check_c040931188e8_36 x
example : tests check_c040931188e8_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f39e607db339_37 : Rule := ⟨"f39e607db339_37", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_f39e607db339_37 (x : Evidence) :
    review check_f39e607db339_37 x = .follow ↔ supported check_f39e607db339_37 x :=
  supported_iff check_f39e607db339_37 x
example : tests check_f39e607db339_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f39e607db339_38 : Rule := ⟨"f39e607db339_38", .criminal, "构成犯罪的"⟩
theorem rule_f39e607db339_38 (x : Evidence) :
    review check_f39e607db339_38 x = .criminal ↔ supported check_f39e607db339_38 x :=
  supported_iff check_f39e607db339_38 x
example : tests check_f39e607db339_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841c4bf0145
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_458597ad7836_27 : Rule := ⟨"458597ad7836_27", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_458597ad7836_27 (x : Evidence) :
    review check_458597ad7836_27 x = .follow ↔ supported check_458597ad7836_27 x :=
  supported_iff check_458597ad7836_27 x
example : tests check_458597ad7836_27 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第八十五条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59572cad7cb7_85 : Rule := ⟨"59572cad7cb7_85", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_59572cad7cb7_85 (x : Evidence) :
    review check_59572cad7cb7_85 x = .criminal ↔ supported check_59572cad7cb7_85 x :=
  supported_iff check_59572cad7cb7_85 x
example : tests check_59572cad7cb7_85 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_980af972a570_26 : Rule := ⟨"980af972a570_26", .criminal, "构成犯罪的"⟩
theorem rule_980af972a570_26 (x : Evidence) :
    review check_980af972a570_26 x = .criminal ↔ supported check_980af972a570_26 x :=
  supported_iff check_980af972a570_26 x
example : tests check_980af972a570_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_72ee10df47e5_41 : Rule := ⟨"72ee10df47e5_41", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_72ee10df47e5_41 (x : Evidence) :
    review check_72ee10df47e5_41 x = .follow ↔ supported check_72ee10df47e5_41 x :=
  supported_iff check_72ee10df47e5_41 x
example : tests check_72ee10df47e5_41 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72ee10df47e5_44 : Rule := ⟨"72ee10df47e5_44", .criminal, "构成犯罪的"⟩
theorem rule_72ee10df47e5_44 (x : Evidence) :
    review check_72ee10df47e5_44 x = .criminal ↔ supported check_72ee10df47e5_44 x :=
  supported_iff check_72ee10df47e5_44 x
example : tests check_72ee10df47e5_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第五十五条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_8d56befcd458_55 : Rule := ⟨"8d56befcd458_55", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_8d56befcd458_55 (x : Evidence) :
    review check_8d56befcd458_55 x = .follow ↔ supported check_8d56befcd458_55 x :=
  supported_iff check_8d56befcd458_55 x
example : tests check_8d56befcd458_55 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四十八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_c45a9b0f604d_48 : Rule := ⟨"c45a9b0f604d_48", .regulations, "法律、法规另有规定的"⟩
theorem rule_c45a9b0f604d_48 (x : Evidence) :
    review check_c45a9b0f604d_48 x = .follow ↔ supported check_c45a9b0f604d_48 x :=
  supported_iff check_c45a9b0f604d_48 x
example : tests check_c45a9b0f604d_48 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第六十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c61207ddad50_69 : Rule := ⟨"c61207ddad50_69", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_c61207ddad50_69 (x : Evidence) :
    review check_c61207ddad50_69 x = .follow ↔ supported check_c61207ddad50_69 x :=
  supported_iff check_c61207ddad50_69 x
example : tests check_c61207ddad50_69 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_7a7a9e3bc31f_42 : Rule := ⟨"7a7a9e3bc31f_42", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_7a7a9e3bc31f_42 (x : Evidence) :
    review check_7a7a9e3bc31f_42 x = .follow ↔ supported check_7a7a9e3bc31f_42 x :=
  supported_iff check_7a7a9e3bc31f_42 x
example : tests check_7a7a9e3bc31f_42 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_7a7a9e3bc31f_43 : Rule := ⟨"7a7a9e3bc31f_43", .criminal, "构成犯罪的"⟩
theorem rule_7a7a9e3bc31f_43 (x : Evidence) :
    review check_7a7a9e3bc31f_43 x = .criminal ↔ supported check_7a7a9e3bc31f_43 x :=
  supported_iff check_7a7a9e3bc31f_43 x
example : tests check_7a7a9e3bc31f_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_7a7a9e3bc31f_44 : Rule := ⟨"7a7a9e3bc31f_44", .criminal, "构成犯罪的"⟩
theorem rule_7a7a9e3bc31f_44 (x : Evidence) :
    review check_7a7a9e3bc31f_44 x = .criminal ↔ supported check_7a7a9e3bc31f_44 x :=
  supported_iff check_7a7a9e3bc31f_44 x
example : tests check_7a7a9e3bc31f_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_7a7a9e3bc31f_45 : Rule := ⟨"7a7a9e3bc31f_45", .criminal, "构成犯罪的"⟩
theorem rule_7a7a9e3bc31f_45 (x : Evidence) :
    review check_7a7a9e3bc31f_45 x = .criminal ↔ supported check_7a7a9e3bc31f_45 x :=
  supported_iff check_7a7a9e3bc31f_45 x
example : tests check_7a7a9e3bc31f_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第三十七条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_759913f3cad4_37 : Rule := ⟨"759913f3cad4_37", .regulations, "违反本条例的行为，法律、法规已有法律责任规定的"⟩
theorem rule_759913f3cad4_37 (x : Evidence) :
    review check_759913f3cad4_37 x = .follow ↔ supported check_759913f3cad4_37 x :=
  supported_iff check_759913f3cad4_37 x
example : tests check_759913f3cad4_37 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第三十七条（节选）　违反本条例规定的行为，法律、行政法规有处罚规定的，从其规定。
法律行政法规转致
-/
def check_8ea8d7d183af_37 : Rule := ⟨"8ea8d7d183af_37", .administrative, "违反本条例规定的行为，法律、行政法规有处罚规定的"⟩
theorem rule_8ea8d7d183af_37 (x : Evidence) :
    review check_8ea8d7d183af_37 x = .follow ↔ supported check_8ea8d7d183af_37 x :=
  supported_iff check_8ea8d7d183af_37 x
example : tests check_8ea8d7d183af_37 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ea8d7d183af_39 : Rule := ⟨"8ea8d7d183af_39", .criminal, "构成犯罪的"⟩
theorem rule_8ea8d7d183af_39 (x : Evidence) :
    review check_8ea8d7d183af_39 x = .criminal ↔ supported check_8ea8d7d183af_39 x :=
  supported_iff check_8ea8d7d183af_39 x
example : tests check_8ea8d7d183af_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第五十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_1132a22bf4fd_52 : Rule := ⟨"1132a22bf4fd_52", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_1132a22bf4fd_52 (x : Evidence) :
    review check_1132a22bf4fd_52 x = .follow ↔ supported check_1132a22bf4fd_52 x :=
  supported_iff check_1132a22bf4fd_52 x
example : tests check_1132a22bf4fd_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1132a22bf4fd_53 : Rule := ⟨"1132a22bf4fd_53", .criminal, "构成犯罪的"⟩
theorem rule_1132a22bf4fd_53 (x : Evidence) :
    review check_1132a22bf4fd_53 x = .criminal ↔ supported check_1132a22bf4fd_53 x :=
  supported_iff check_1132a22bf4fd_53 x
example : tests check_1132a22bf4fd_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1132a22bf4fd_54 : Rule := ⟨"1132a22bf4fd_54", .criminal, "构成犯罪的"⟩
theorem rule_1132a22bf4fd_54 (x : Evidence) :
    review check_1132a22bf4fd_54 x = .criminal ↔ supported check_1132a22bf4fd_54 x :=
  supported_iff check_1132a22bf4fd_54 x
example : tests check_1132a22bf4fd_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c426a115fcb_26 : Rule := ⟨"7c426a115fcb_26", .criminal, "构成犯罪的"⟩
theorem rule_7c426a115fcb_26 (x : Evidence) :
    review check_7c426a115fcb_26 x = .criminal ↔ supported check_7c426a115fcb_26 x :=
  supported_iff check_7c426a115fcb_26 x
example : tests check_7c426a115fcb_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第八十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f97e84ca3def_80 : Rule := ⟨"f97e84ca3def_80", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_f97e84ca3def_80 (x : Evidence) :
    review check_f97e84ca3def_80 x = .follow ↔ supported check_f97e84ca3def_80 x :=
  supported_iff check_f97e84ca3def_80 x
example : tests check_f97e84ca3def_80 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f97e84ca3def_82 : Rule := ⟨"f97e84ca3def_82", .criminal, "构成犯罪的"⟩
theorem rule_f97e84ca3def_82 (x : Evidence) :
    review check_f97e84ca3def_82 x = .criminal ↔ supported check_f97e84ca3def_82 x :=
  supported_iff check_f97e84ca3def_82 x
example : tests check_f97e84ca3def_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0b11df94ac09_35 : Rule := ⟨"0b11df94ac09_35", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_0b11df94ac09_35 (x : Evidence) :
    review check_0b11df94ac09_35 x = .follow ↔ supported check_0b11df94ac09_35 x :=
  supported_iff check_0b11df94ac09_35 x
example : tests check_0b11df94ac09_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b11df94ac09_39 : Rule := ⟨"0b11df94ac09_39", .criminal, "构成犯罪的"⟩
theorem rule_0b11df94ac09_39 (x : Evidence) :
    review check_0b11df94ac09_39 x = .criminal ↔ supported check_0b11df94ac09_39 x :=
  supported_iff check_0b11df94ac09_39 x
example : tests check_0b11df94ac09_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b11df94ac09_40 : Rule := ⟨"0b11df94ac09_40", .criminal, "构成犯罪的"⟩
theorem rule_0b11df94ac09_40 (x : Evidence) :
    review check_0b11df94ac09_40 x = .criminal ↔ supported check_0b11df94ac09_40 x :=
  supported_iff check_0b11df94ac09_40 x
example : tests check_0b11df94ac09_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b11df94ac09_41 : Rule := ⟨"0b11df94ac09_41", .criminal, "构成犯罪的"⟩
theorem rule_0b11df94ac09_41 (x : Evidence) :
    review check_0b11df94ac09_41 x = .criminal ↔ supported check_0b11df94ac09_41 x :=
  supported_iff check_0b11df94ac09_41 x
example : tests check_0b11df94ac09_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b11df94ac09_42 : Rule := ⟨"0b11df94ac09_42", .criminal, "构成犯罪的"⟩
theorem rule_0b11df94ac09_42 (x : Evidence) :
    review check_0b11df94ac09_42 x = .criminal ↔ supported check_0b11df94ac09_42 x :=
  supported_iff check_0b11df94ac09_42 x
example : tests check_0b11df94ac09_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b11df94ac09_43 : Rule := ⟨"0b11df94ac09_43", .criminal, "构成犯罪的"⟩
theorem rule_0b11df94ac09_43 (x : Evidence) :
    review check_0b11df94ac09_43 x = .criminal ↔ supported check_0b11df94ac09_43 x :=
  supported_iff check_0b11df94ac09_43 x
example : tests check_0b11df94ac09_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2668f00ea28_60 : Rule := ⟨"c2668f00ea28_60", .criminal, "构成犯罪的"⟩
theorem rule_c2668f00ea28_60 (x : Evidence) :
    review check_c2668f00ea28_60 x = .criminal ↔ supported check_c2668f00ea28_60 x :=
  supported_iff check_c2668f00ea28_60 x
example : tests check_c2668f00ea28_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c2668f00ea28_61 : Rule := ⟨"c2668f00ea28_61", .criminal, "构成犯罪的"⟩
theorem rule_c2668f00ea28_61 (x : Evidence) :
    review check_c2668f00ea28_61 x = .criminal ↔ supported check_c2668f00ea28_61 x :=
  supported_iff check_c2668f00ea28_61 x
example : tests check_c2668f00ea28_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第五十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_f4d2cdaac189_53 : Rule := ⟨"f4d2cdaac189_53", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_f4d2cdaac189_53 (x : Evidence) :
    review check_f4d2cdaac189_53 x = .follow ↔ supported check_f4d2cdaac189_53 x :=
  supported_iff check_f4d2cdaac189_53 x
example : tests check_f4d2cdaac189_53 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f4d2cdaac189_56 : Rule := ⟨"f4d2cdaac189_56", .criminal, "构成犯罪的"⟩
theorem rule_f4d2cdaac189_56 (x : Evidence) :
    review check_f4d2cdaac189_56 x = .criminal ↔ supported check_f4d2cdaac189_56 x :=
  supported_iff check_f4d2cdaac189_56 x
example : tests check_f4d2cdaac189_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8dffd0848354_30 : Rule := ⟨"8dffd0848354_30", .criminal, "构成犯罪的"⟩
theorem rule_8dffd0848354_30 (x : Evidence) :
    review check_8dffd0848354_30 x = .criminal ↔ supported check_8dffd0848354_30 x :=
  supported_iff check_8dffd0848354_30 x
example : tests check_8dffd0848354_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8dffd0848354_33 : Rule := ⟨"8dffd0848354_33", .criminal, "构成犯罪的"⟩
theorem rule_8dffd0848354_33 (x : Evidence) :
    review check_8dffd0848354_33 x = .criminal ↔ supported check_8dffd0848354_33 x :=
  supported_iff check_8dffd0848354_33 x
example : tests check_8dffd0848354_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第六十四条（节选）　违反本条例规定的行为，法律、行政法规已有处罚规定的，从其规定。
法律行政法规转致
-/
def check_d26d6050f7b1_64 : Rule := ⟨"d26d6050f7b1_64", .administrative, "违反本条例规定的行为，法律、行政法规已有处罚规定的"⟩
theorem rule_d26d6050f7b1_64 (x : Evidence) :
    review check_d26d6050f7b1_64 x = .follow ↔ supported check_d26d6050f7b1_64 x :=
  supported_iff check_d26d6050f7b1_64 x
example : tests check_d26d6050f7b1_64 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e3c15382db1c_26 : Rule := ⟨"e3c15382db1c_26", .criminal, "构成犯罪的"⟩
theorem rule_e3c15382db1c_26 (x : Evidence) :
    review check_e3c15382db1c_26 x = .criminal ↔ supported check_e3c15382db1c_26 x :=
  supported_iff check_e3c15382db1c_26 x
example : tests check_e3c15382db1c_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_414b8e932f98_74 : Rule := ⟨"414b8e932f98_74", .criminal, "构成犯罪的"⟩
theorem rule_414b8e932f98_74 (x : Evidence) :
    review check_414b8e932f98_74 x = .criminal ↔ supported check_414b8e932f98_74 x :=
  supported_iff check_414b8e932f98_74 x
example : tests check_414b8e932f98_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dc7fcfb8e83_37 : Rule := ⟨"6dc7fcfb8e83_37", .criminal, "构成犯罪的"⟩
theorem rule_6dc7fcfb8e83_37 (x : Evidence) :
    review check_6dc7fcfb8e83_37 x = .criminal ↔ supported check_6dc7fcfb8e83_37 x :=
  supported_iff check_6dc7fcfb8e83_37 x
example : tests check_6dc7fcfb8e83_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dc7fcfb8e83_38 : Rule := ⟨"6dc7fcfb8e83_38", .criminal, "构成犯罪的"⟩
theorem rule_6dc7fcfb8e83_38 (x : Evidence) :
    review check_6dc7fcfb8e83_38 x = .criminal ↔ supported check_6dc7fcfb8e83_38 x :=
  supported_iff check_6dc7fcfb8e83_38 x
example : tests check_6dc7fcfb8e83_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dc7fcfb8e83_39 : Rule := ⟨"6dc7fcfb8e83_39", .criminal, "构成犯罪的"⟩
theorem rule_6dc7fcfb8e83_39 (x : Evidence) :
    review check_6dc7fcfb8e83_39 x = .criminal ↔ supported check_6dc7fcfb8e83_39 x :=
  supported_iff check_6dc7fcfb8e83_39 x
example : tests check_6dc7fcfb8e83_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c0869e07a9b_13 : Rule := ⟨"0c0869e07a9b_13", .criminal, "构成犯罪的"⟩
theorem rule_0c0869e07a9b_13 (x : Evidence) :
    review check_0c0869e07a9b_13 x = .criminal ↔ supported check_0c0869e07a9b_13 x :=
  supported_iff check_0c0869e07a9b_13 x
example : tests check_0c0869e07a9b_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_009fc2d4fca4_21 : Rule := ⟨"009fc2d4fca4_21", .criminal, "构成犯罪的"⟩
theorem rule_009fc2d4fca4_21 (x : Evidence) :
    review check_009fc2d4fca4_21 x = .criminal ↔ supported check_009fc2d4fca4_21 x :=
  supported_iff check_009fc2d4fca4_21 x
example : tests check_009fc2d4fca4_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_cfdbd5f9f651_45 : Rule := ⟨"cfdbd5f9f651_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_cfdbd5f9f651_45 (x : Evidence) :
    review check_cfdbd5f9f651_45 x = .follow ↔ supported check_cfdbd5f9f651_45 x :=
  supported_iff check_cfdbd5f9f651_45 x
example : tests check_cfdbd5f9f651_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_4fce27b38f0f_33 : Rule := ⟨"4fce27b38f0f_33", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_4fce27b38f0f_33 (x : Evidence) :
    review check_4fce27b38f0f_33 x = .follow ↔ supported check_4fce27b38f0f_33 x :=
  supported_iff check_4fce27b38f0f_33 x
example : tests check_4fce27b38f0f_33 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4fce27b38f0f_35 : Rule := ⟨"4fce27b38f0f_35", .criminal, "构成犯罪的"⟩
theorem rule_4fce27b38f0f_35 (x : Evidence) :
    review check_4fce27b38f0f_35 x = .criminal ↔ supported check_4fce27b38f0f_35 x :=
  supported_iff check_4fce27b38f0f_35 x
example : tests check_4fce27b38f0f_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f80bf35f19a_30 : Rule := ⟨"0f80bf35f19a_30", .criminal, "构成犯罪的"⟩
theorem rule_0f80bf35f19a_30 (x : Evidence) :
    review check_0f80bf35f19a_30 x = .criminal ↔ supported check_0f80bf35f19a_30 x :=
  supported_iff check_0f80bf35f19a_30 x
example : tests check_0f80bf35f19a_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_beedab703199_45 : Rule := ⟨"beedab703199_45", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_beedab703199_45 (x : Evidence) :
    review check_beedab703199_45 x = .follow ↔ supported check_beedab703199_45 x :=
  supported_iff check_beedab703199_45 x
example : tests check_beedab703199_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_beedab703199_46 : Rule := ⟨"beedab703199_46", .criminal, "构成犯罪的"⟩
theorem rule_beedab703199_46 (x : Evidence) :
    review check_beedab703199_46 x = .criminal ↔ supported check_beedab703199_46 x :=
  supported_iff check_beedab703199_46 x
example : tests check_beedab703199_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_beedab703199_47 : Rule := ⟨"beedab703199_47", .criminal, "构成犯罪的"⟩
theorem rule_beedab703199_47 (x : Evidence) :
    review check_beedab703199_47 x = .criminal ↔ supported check_beedab703199_47 x :=
  supported_iff check_beedab703199_47 x
example : tests check_beedab703199_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第五十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_0ff8642d12ef_59 : Rule := ⟨"0ff8642d12ef_59", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_0ff8642d12ef_59 (x : Evidence) :
    review check_0ff8642d12ef_59 x = .follow ↔ supported check_0ff8642d12ef_59 x :=
  supported_iff check_0ff8642d12ef_59 x
example : tests check_0ff8642d12ef_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_9e22f5844bb1_35 : Rule := ⟨"9e22f5844bb1_35", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_9e22f5844bb1_35 (x : Evidence) :
    review check_9e22f5844bb1_35 x = .follow ↔ supported check_9e22f5844bb1_35 x :=
  supported_iff check_9e22f5844bb1_35 x
example : tests check_9e22f5844bb1_35 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9e22f5844bb1_43 : Rule := ⟨"9e22f5844bb1_43", .criminal, "构成犯罪的"⟩
theorem rule_9e22f5844bb1_43 (x : Evidence) :
    review check_9e22f5844bb1_43 x = .criminal ↔ supported check_9e22f5844bb1_43 x :=
  supported_iff check_9e22f5844bb1_43 x
example : tests check_9e22f5844bb1_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_01a0511e2fc0_48 : Rule := ⟨"01a0511e2fc0_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_01a0511e2fc0_48 (x : Evidence) :
    review check_01a0511e2fc0_48 x = .follow ↔ supported check_01a0511e2fc0_48 x :=
  supported_iff check_01a0511e2fc0_48 x
example : tests check_01a0511e2fc0_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74d5716a033c_56 : Rule := ⟨"74d5716a033c_56", .criminal, "构成犯罪的"⟩
theorem rule_74d5716a033c_56 (x : Evidence) :
    review check_74d5716a033c_56 x = .criminal ↔ supported check_74d5716a033c_56 x :=
  supported_iff check_74d5716a033c_56 x
example : tests check_74d5716a033c_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74d5716a033c_57 : Rule := ⟨"74d5716a033c_57", .criminal, "构成犯罪的"⟩
theorem rule_74d5716a033c_57 (x : Evidence) :
    review check_74d5716a033c_57 x = .criminal ↔ supported check_74d5716a033c_57 x :=
  supported_iff check_74d5716a033c_57 x
example : tests check_74d5716a033c_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_74d5716a033c_59 : Rule := ⟨"74d5716a033c_59", .criminal, "构成犯罪的"⟩
theorem rule_74d5716a033c_59 (x : Evidence) :
    review check_74d5716a033c_59 x = .criminal ↔ supported check_74d5716a033c_59 x :=
  supported_iff check_74d5716a033c_59 x
example : tests check_74d5716a033c_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_c0c90a627d25_48 : Rule := ⟨"c0c90a627d25_48", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_c0c90a627d25_48 (x : Evidence) :
    review check_c0c90a627d25_48 x = .follow ↔ supported check_c0c90a627d25_48 x :=
  supported_iff check_c0c90a627d25_48 x
example : tests check_c0c90a627d25_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_4e4c26197269_47 : Rule := ⟨"4e4c26197269_47", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_4e4c26197269_47 (x : Evidence) :
    review check_4e4c26197269_47 x = .follow ↔ supported check_4e4c26197269_47 x :=
  supported_iff check_4e4c26197269_47 x
example : tests check_4e4c26197269_47 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2ddc3bb664dd_33 : Rule := ⟨"2ddc3bb664dd_33", .criminal, "构成犯罪的"⟩
theorem rule_2ddc3bb664dd_33 (x : Evidence) :
    review check_2ddc3bb664dd_33 x = .criminal ↔ supported check_2ddc3bb664dd_33 x :=
  supported_iff check_2ddc3bb664dd_33 x
example : tests check_2ddc3bb664dd_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_7a31d4aad759_33 : Rule := ⟨"7a31d4aad759_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_7a31d4aad759_33 (x : Evidence) :
    review check_7a31d4aad759_33 x = .follow ↔ supported check_7a31d4aad759_33 x :=
  supported_iff check_7a31d4aad759_33 x
example : tests check_7a31d4aad759_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a31d4aad759_34 : Rule := ⟨"7a31d4aad759_34", .criminal, "构成犯罪的"⟩
theorem rule_7a31d4aad759_34 (x : Evidence) :
    review check_7a31d4aad759_34 x = .criminal ↔ supported check_7a31d4aad759_34 x :=
  supported_iff check_7a31d4aad759_34 x
example : tests check_7a31d4aad759_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a31d4aad759_35 : Rule := ⟨"7a31d4aad759_35", .criminal, "构成犯罪的"⟩
theorem rule_7a31d4aad759_35 (x : Evidence) :
    review check_7a31d4aad759_35 x = .criminal ↔ supported check_7a31d4aad759_35 x :=
  supported_iff check_7a31d4aad759_35 x
example : tests check_7a31d4aad759_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7a31d4aad759_36 : Rule := ⟨"7a31d4aad759_36", .criminal, "构成犯罪的"⟩
theorem rule_7a31d4aad759_36 (x : Evidence) :
    review check_7a31d4aad759_36 x = .criminal ↔ supported check_7a31d4aad759_36 x :=
  supported_iff check_7a31d4aad759_36 x
example : tests check_7a31d4aad759_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第四十五条（节选）　法律、行政法规另有规定的，从其规定。
法律行政法规转致
-/
def check_12406aee531a_45 : Rule := ⟨"12406aee531a_45", .administrative, "法律、行政法规另有规定的"⟩
theorem rule_12406aee531a_45 (x : Evidence) :
    review check_12406aee531a_45 x = .follow ↔ supported check_12406aee531a_45 x :=
  supported_iff check_12406aee531a_45 x
example : tests check_12406aee531a_45 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_53b46cfad359_38 : Rule := ⟨"53b46cfad359_38", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_53b46cfad359_38 (x : Evidence) :
    review check_53b46cfad359_38 x = .follow ↔ supported check_53b46cfad359_38 x :=
  supported_iff check_53b46cfad359_38 x
example : tests check_53b46cfad359_38 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_3964195a0ce9_69 : Rule := ⟨"3964195a0ce9_69", .criminal, "构成犯罪的"⟩
theorem rule_3964195a0ce9_69 (x : Evidence) :
    review check_3964195a0ce9_69 x = .criminal ↔ supported check_3964195a0ce9_69 x :=
  supported_iff check_3964195a0ce9_69 x
example : tests check_3964195a0ce9_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第五十九条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_aaf8dcfed04b_59 : Rule := ⟨"aaf8dcfed04b_59", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_aaf8dcfed04b_59 (x : Evidence) :
    review check_aaf8dcfed04b_59 x = .follow ↔ supported check_aaf8dcfed04b_59 x :=
  supported_iff check_aaf8dcfed04b_59 x
example : tests check_aaf8dcfed04b_59 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_4bce119aadf3_51 : Rule := ⟨"4bce119aadf3_51", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_4bce119aadf3_51 (x : Evidence) :
    review check_4bce119aadf3_51 x = .follow ↔ supported check_4bce119aadf3_51 x :=
  supported_iff check_4bce119aadf3_51 x
example : tests check_4bce119aadf3_51 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ce0bf711ffe_65 : Rule := ⟨"8ce0bf711ffe_65", .criminal, "构成犯罪的"⟩
theorem rule_8ce0bf711ffe_65 (x : Evidence) :
    review check_8ce0bf711ffe_65 x = .criminal ↔ supported check_8ce0bf711ffe_65 x :=
  supported_iff check_8ce0bf711ffe_65 x
example : tests check_8ce0bf711ffe_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_b8bf1e4c36dc_30 : Rule := ⟨"b8bf1e4c36dc_30", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_b8bf1e4c36dc_30 (x : Evidence) :
    review check_b8bf1e4c36dc_30 x = .follow ↔ supported check_b8bf1e4c36dc_30 x :=
  supported_iff check_b8bf1e4c36dc_30 x
example : tests check_b8bf1e4c36dc_30 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b8bf1e4c36dc_34 : Rule := ⟨"b8bf1e4c36dc_34", .criminal, "构成犯罪的"⟩
theorem rule_b8bf1e4c36dc_34 (x : Evidence) :
    review check_b8bf1e4c36dc_34 x = .criminal ↔ supported check_b8bf1e4c36dc_34 x :=
  supported_iff check_b8bf1e4c36dc_34 x
example : tests check_b8bf1e4c36dc_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_79fafb9e3bc0_41 : Rule := ⟨"79fafb9e3bc0_41", .criminal, "构成犯罪的"⟩
theorem rule_79fafb9e3bc0_41 (x : Evidence) :
    review check_79fafb9e3bc0_41 x = .criminal ↔ supported check_79fafb9e3bc0_41 x :=
  supported_iff check_79fafb9e3bc0_41 x
example : tests check_79fafb9e3bc0_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第五十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_55b46a71c163_52 : Rule := ⟨"55b46a71c163_52", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_55b46a71c163_52 (x : Evidence) :
    review check_55b46a71c163_52 x = .follow ↔ supported check_55b46a71c163_52 x :=
  supported_iff check_55b46a71c163_52 x
example : tests check_55b46a71c163_52 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55b46a71c163_55 : Rule := ⟨"55b46a71c163_55", .criminal, "构成犯罪的"⟩
theorem rule_55b46a71c163_55 (x : Evidence) :
    review check_55b46a71c163_55 x = .criminal ↔ supported check_55b46a71c163_55 x :=
  supported_iff check_55b46a71c163_55 x
example : tests check_55b46a71c163_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_cf2a0aa1c7dd_53 : Rule := ⟨"cf2a0aa1c7dd_53", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_cf2a0aa1c7dd_53 (x : Evidence) :
    review check_cf2a0aa1c7dd_53 x = .follow ↔ supported check_cf2a0aa1c7dd_53 x :=
  supported_iff check_cf2a0aa1c7dd_53 x
example : tests check_cf2a0aa1c7dd_53 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3d89c95c867_53 : Rule := ⟨"a3d89c95c867_53", .criminal, "构成犯罪的"⟩
theorem rule_a3d89c95c867_53 (x : Evidence) :
    review check_a3d89c95c867_53 x = .criminal ↔ supported check_a3d89c95c867_53 x :=
  supported_iff check_a3d89c95c867_53 x
example : tests check_a3d89c95c867_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a858afb2679_39 : Rule := ⟨"5a858afb2679_39", .criminal, "构成犯罪的"⟩
theorem rule_5a858afb2679_39 (x : Evidence) :
    review check_5a858afb2679_39 x = .criminal ↔ supported check_5a858afb2679_39 x :=
  supported_iff check_5a858afb2679_39 x
example : tests check_5a858afb2679_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_36a9e4726305_48 : Rule := ⟨"36a9e4726305_48", .administrative, "违反本条例规定，法律、行政法规已有法律责任规定的"⟩
theorem rule_36a9e4726305_48 (x : Evidence) :
    review check_36a9e4726305_48 x = .follow ↔ supported check_36a9e4726305_48 x :=
  supported_iff check_36a9e4726305_48 x
example : tests check_36a9e4726305_48 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36a9e4726305_53 : Rule := ⟨"36a9e4726305_53", .criminal, "构成犯罪的"⟩
theorem rule_36a9e4726305_53 (x : Evidence) :
    review check_36a9e4726305_53 x = .criminal ↔ supported check_36a9e4726305_53 x :=
  supported_iff check_36a9e4726305_53 x
example : tests check_36a9e4726305_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36a9e4726305_55 : Rule := ⟨"36a9e4726305_55", .criminal, "构成犯罪的"⟩
theorem rule_36a9e4726305_55 (x : Evidence) :
    review check_36a9e4726305_55 x = .criminal ↔ supported check_36a9e4726305_55 x :=
  supported_iff check_36a9e4726305_55 x
example : tests check_36a9e4726305_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
法律行政法规转致
-/
def check_af5bc69ebd3e_56 : Rule := ⟨"af5bc69ebd3e_56", .administrative, "违反本条例规定的行为，法律、行政法规已有法律责任规定的"⟩
theorem rule_af5bc69ebd3e_56 (x : Evidence) :
    review check_af5bc69ebd3e_56 x = .follow ↔ supported check_af5bc69ebd3e_56 x :=
  supported_iff check_af5bc69ebd3e_56 x
example : tests check_af5bc69ebd3e_56 =
    [.outside, .follow, .follow, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ae42efeacc0d_45 : Rule := ⟨"ae42efeacc0d_45", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ae42efeacc0d_45 (x : Evidence) :
    review check_ae42efeacc0d_45 x = .follow ↔ supported check_ae42efeacc0d_45 x :=
  supported_iff check_ae42efeacc0d_45 x
example : tests check_ae42efeacc0d_45 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0c1eaaead68c_22 : Rule := ⟨"0c1eaaead68c_22", .criminal, "构成犯罪的"⟩
theorem rule_0c1eaaead68c_22 (x : Evidence) :
    review check_0c1eaaead68c_22 x = .criminal ↔ supported check_0c1eaaead68c_22 x :=
  supported_iff check_0c1eaaead68c_22 x
example : tests check_0c1eaaead68c_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第二十三条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0c1eaaead68c_23 : Rule := ⟨"0c1eaaead68c_23", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_0c1eaaead68c_23 (x : Evidence) :
    review check_0c1eaaead68c_23 x = .follow ↔ supported check_0c1eaaead68c_23 x :=
  supported_iff check_0c1eaaead68c_23 x
example : tests check_0c1eaaead68c_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06a9b1e47c9b_63 : Rule := ⟨"06a9b1e47c9b_63", .criminal, "构成犯罪的"⟩
theorem rule_06a9b1e47c9b_63 (x : Evidence) :
    review check_06a9b1e47c9b_63 x = .criminal ↔ supported check_06a9b1e47c9b_63 x :=
  supported_iff check_06a9b1e47c9b_63 x
example : tests check_06a9b1e47c9b_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十五条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_031ee4911312_65 : Rule := ⟨"031ee4911312_65", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_031ee4911312_65 (x : Evidence) :
    review check_031ee4911312_65 x = .follow ↔ supported check_031ee4911312_65 x :=
  supported_iff check_031ee4911312_65 x
example : tests check_031ee4911312_65 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第六十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_031ee4911312_66 : Rule := ⟨"031ee4911312_66", .criminal, "构成犯罪的"⟩
theorem rule_031ee4911312_66 (x : Evidence) :
    review check_031ee4911312_66 x = .criminal ↔ supported check_031ee4911312_66 x :=
  supported_iff check_031ee4911312_66 x
example : tests check_031ee4911312_66 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
