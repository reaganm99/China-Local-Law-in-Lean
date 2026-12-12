import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《包头市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f8bf87304
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_511dfeb2afa4_38 : Rule := ⟨"511dfeb2afa4_38", .criminal, "构成犯罪的"⟩
theorem rule_511dfeb2afa4_38 (x : Evidence) :
    review check_511dfeb2afa4_38 x = .criminal ↔ supported check_511dfeb2afa4_38 x :=
  supported_iff check_511dfeb2afa4_38 x
example : tests check_511dfeb2afa4_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4028106d266e_28 : Rule := ⟨"4028106d266e_28", .criminal, "构成犯罪的"⟩
theorem rule_4028106d266e_28 (x : Evidence) :
    review check_4028106d266e_28 x = .criminal ↔ supported check_4028106d266e_28 x :=
  supported_iff check_4028106d266e_28 x
example : tests check_4028106d266e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bdab6769688f_55 : Rule := ⟨"bdab6769688f_55", .criminal, "构成犯罪的"⟩
theorem rule_bdab6769688f_55 (x : Evidence) :
    review check_bdab6769688f_55 x = .criminal ↔ supported check_bdab6769688f_55 x :=
  supported_iff check_bdab6769688f_55 x
example : tests check_bdab6769688f_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第六十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd076b7da067_68 : Rule := ⟨"dd076b7da067_68", .criminal, "构成犯罪的"⟩
theorem rule_dd076b7da067_68 (x : Evidence) :
    review check_dd076b7da067_68 x = .criminal ↔ supported check_dd076b7da067_68 x :=
  supported_iff check_dd076b7da067_68 x
example : tests check_dd076b7da067_68 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_62d4cfe243e5_38 : Rule := ⟨"62d4cfe243e5_38", .criminal, "构成犯罪的"⟩
theorem rule_62d4cfe243e5_38 (x : Evidence) :
    review check_62d4cfe243e5_38 x = .criminal ↔ supported check_62d4cfe243e5_38 x :=
  supported_iff check_62d4cfe243e5_38 x
example : tests check_62d4cfe243e5_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b1f6bf4449de_31 : Rule := ⟨"b1f6bf4449de_31", .criminal, "构成犯罪的"⟩
theorem rule_b1f6bf4449de_31 (x : Evidence) :
    review check_b1f6bf4449de_31 x = .criminal ↔ supported check_b1f6bf4449de_31 x :=
  supported_iff check_b1f6bf4449de_31 x
example : tests check_b1f6bf4449de_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_17accc1d7e15_28 : Rule := ⟨"17accc1d7e15_28", .criminal, "构成犯罪的"⟩
theorem rule_17accc1d7e15_28 (x : Evidence) :
    review check_17accc1d7e15_28 x = .criminal ↔ supported check_17accc1d7e15_28 x :=
  supported_iff check_17accc1d7e15_28 x
example : tests check_17accc1d7e15_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14d503fd401a_41 : Rule := ⟨"14d503fd401a_41", .criminal, "构成犯罪的"⟩
theorem rule_14d503fd401a_41 (x : Evidence) :
    review check_14d503fd401a_41 x = .criminal ↔ supported check_14d503fd401a_41 x :=
  supported_iff check_14d503fd401a_41 x
example : tests check_14d503fd401a_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f60b14a063bb_20 : Rule := ⟨"f60b14a063bb_20", .criminal, "构成犯罪的"⟩
theorem rule_f60b14a063bb_20 (x : Evidence) :
    review check_f60b14a063bb_20 x = .criminal ↔ supported check_f60b14a063bb_20 x :=
  supported_iff check_f60b14a063bb_20 x
example : tests check_f60b14a063bb_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f60b14a063bb_22 : Rule := ⟨"f60b14a063bb_22", .criminal, "构成犯罪的"⟩
theorem rule_f60b14a063bb_22 (x : Evidence) :
    review check_f60b14a063bb_22 x = .criminal ↔ supported check_f60b14a063bb_22 x :=
  supported_iff check_f60b14a063bb_22 x
example : tests check_f60b14a063bb_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第三十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_16cacf10d39e_31 : Rule := ⟨"16cacf10d39e_31", .judicial, "构成犯罪的"⟩
theorem rule_16cacf10d39e_31 (x : Evidence) :
    review check_16cacf10d39e_31 x = .judicial ↔ supported check_16cacf10d39e_31 x :=
  supported_iff check_16cacf10d39e_31 x
example : tests check_16cacf10d39e_31 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第三十二条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_16cacf10d39e_32 : Rule := ⟨"16cacf10d39e_32", .judicial, "构成犯罪的"⟩
theorem rule_16cacf10d39e_32 (x : Evidence) :
    review check_16cacf10d39e_32 x = .judicial ↔ supported check_16cacf10d39e_32 x :=
  supported_iff check_16cacf10d39e_32 x
example : tests check_16cacf10d39e_32 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_be39493878b4_28 : Rule := ⟨"be39493878b4_28", .criminal, "构成犯罪的"⟩
theorem rule_be39493878b4_28 (x : Evidence) :
    review check_be39493878b4_28 x = .criminal ↔ supported check_be39493878b4_28 x :=
  supported_iff check_be39493878b4_28 x
example : tests check_be39493878b4_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十三条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_4bcc27febdad_13 : Rule := ⟨"4bcc27febdad_13", .regulations, "法律、法规另有规定的"⟩
theorem rule_4bcc27febdad_13 (x : Evidence) :
    review check_4bcc27febdad_13 x = .follow ↔ supported check_4bcc27febdad_13 x :=
  supported_iff check_4bcc27febdad_13 x
example : tests check_4bcc27febdad_13 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第八十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bcc27febdad_82 : Rule := ⟨"4bcc27febdad_82", .criminal, "构成犯罪的"⟩
theorem rule_4bcc27febdad_82 (x : Evidence) :
    review check_4bcc27febdad_82 x = .criminal ↔ supported check_4bcc27febdad_82 x :=
  supported_iff check_4bcc27febdad_82 x
example : tests check_4bcc27febdad_82 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第八十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4bcc27febdad_83 : Rule := ⟨"4bcc27febdad_83", .criminal, "构成犯罪的"⟩
theorem rule_4bcc27febdad_83 (x : Evidence) :
    review check_4bcc27febdad_83 x = .criminal ↔ supported check_4bcc27febdad_83 x :=
  supported_iff check_4bcc27febdad_83 x
example : tests check_4bcc27febdad_83 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_843d252c2bb0_55 : Rule := ⟨"843d252c2bb0_55", .criminal, "构成犯罪的"⟩
theorem rule_843d252c2bb0_55 (x : Evidence) :
    review check_843d252c2bb0_55 x = .criminal ↔ supported check_843d252c2bb0_55 x :=
  supported_iff check_843d252c2bb0_55 x
example : tests check_843d252c2bb0_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8b7e46a3ca14_43 : Rule := ⟨"8b7e46a3ca14_43", .criminal, "构成犯罪的"⟩
theorem rule_8b7e46a3ca14_43 (x : Evidence) :
    review check_8b7e46a3ca14_43 x = .criminal ↔ supported check_8b7e46a3ca14_43 x :=
  supported_iff check_8b7e46a3ca14_43 x
example : tests check_8b7e46a3ca14_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ece0151f5db6_55 : Rule := ⟨"ece0151f5db6_55", .criminal, "构成犯罪的"⟩
theorem rule_ece0151f5db6_55 (x : Evidence) :
    review check_ece0151f5db6_55 x = .criminal ↔ supported check_ece0151f5db6_55 x :=
  supported_iff check_ece0151f5db6_55 x
example : tests check_ece0151f5db6_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb6ea4ccd338_42 : Rule := ⟨"fb6ea4ccd338_42", .criminal, "构成犯罪的"⟩
theorem rule_fb6ea4ccd338_42 (x : Evidence) :
    review check_fb6ea4ccd338_42 x = .criminal ↔ supported check_fb6ea4ccd338_42 x :=
  supported_iff check_fb6ea4ccd338_42 x
example : tests check_fb6ea4ccd338_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c5a1cc5473a8_43 : Rule := ⟨"c5a1cc5473a8_43", .criminal, "构成犯罪的"⟩
theorem rule_c5a1cc5473a8_43 (x : Evidence) :
    review check_c5a1cc5473a8_43 x = .criminal ↔ supported check_c5a1cc5473a8_43 x :=
  supported_iff check_c5a1cc5473a8_43 x
example : tests check_c5a1cc5473a8_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0e9d924ed5c_54 : Rule := ⟨"a0e9d924ed5c_54", .criminal, "构成犯罪的"⟩
theorem rule_a0e9d924ed5c_54 (x : Evidence) :
    review check_a0e9d924ed5c_54 x = .criminal ↔ supported check_a0e9d924ed5c_54 x :=
  supported_iff check_a0e9d924ed5c_54 x
example : tests check_a0e9d924ed5c_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0e9d924ed5c_55 : Rule := ⟨"a0e9d924ed5c_55", .criminal, "构成犯罪的"⟩
theorem rule_a0e9d924ed5c_55 (x : Evidence) :
    review check_a0e9d924ed5c_55 x = .criminal ↔ supported check_a0e9d924ed5c_55 x :=
  supported_iff check_a0e9d924ed5c_55 x
example : tests check_a0e9d924ed5c_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0e9d924ed5c_56 : Rule := ⟨"a0e9d924ed5c_56", .criminal, "构成犯罪的"⟩
theorem rule_a0e9d924ed5c_56 (x : Evidence) :
    review check_a0e9d924ed5c_56 x = .criminal ↔ supported check_a0e9d924ed5c_56 x :=
  supported_iff check_a0e9d924ed5c_56 x
example : tests check_a0e9d924ed5c_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a0e9d924ed5c_58 : Rule := ⟨"a0e9d924ed5c_58", .criminal, "构成犯罪的"⟩
theorem rule_a0e9d924ed5c_58 (x : Evidence) :
    review check_a0e9d924ed5c_58 x = .criminal ↔ supported check_a0e9d924ed5c_58 x :=
  supported_iff check_a0e9d924ed5c_58 x
example : tests check_a0e9d924ed5c_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第六十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2adbdcce9b70_69 : Rule := ⟨"2adbdcce9b70_69", .criminal, "构成犯罪的"⟩
theorem rule_2adbdcce9b70_69 (x : Evidence) :
    review check_2adbdcce9b70_69 x = .criminal ↔ supported check_2adbdcce9b70_69 x :=
  supported_iff check_2adbdcce9b70_69 x
example : tests check_2adbdcce9b70_69 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_93474a5f59a9_30 : Rule := ⟨"93474a5f59a9_30", .criminal, "构成犯罪的"⟩
theorem rule_93474a5f59a9_30 (x : Evidence) :
    review check_93474a5f59a9_30 x = .criminal ↔ supported check_93474a5f59a9_30 x :=
  supported_iff check_93474a5f59a9_30 x
example : tests check_93474a5f59a9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_194f17f0e88d_39 : Rule := ⟨"194f17f0e88d_39", .criminal, "构成犯罪的"⟩
theorem rule_194f17f0e88d_39 (x : Evidence) :
    review check_194f17f0e88d_39 x = .criminal ↔ supported check_194f17f0e88d_39 x :=
  supported_iff check_194f17f0e88d_39 x
example : tests check_194f17f0e88d_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_99d6c6655cee_48 : Rule := ⟨"99d6c6655cee_48", .criminal, "构成犯罪的"⟩
theorem rule_99d6c6655cee_48 (x : Evidence) :
    review check_99d6c6655cee_48 x = .criminal ↔ supported check_99d6c6655cee_48 x :=
  supported_iff check_99d6c6655cee_48 x
example : tests check_99d6c6655cee_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b020486b7c59_29 : Rule := ⟨"b020486b7c59_29", .criminal, "构成犯罪的"⟩
theorem rule_b020486b7c59_29 (x : Evidence) :
    review check_b020486b7c59_29 x = .criminal ↔ supported check_b020486b7c59_29 x :=
  supported_iff check_b020486b7c59_29 x
example : tests check_b020486b7c59_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fbcaefad7311_37 : Rule := ⟨"fbcaefad7311_37", .criminal, "构成犯罪的"⟩
theorem rule_fbcaefad7311_37 (x : Evidence) :
    review check_fbcaefad7311_37 x = .criminal ↔ supported check_fbcaefad7311_37 x :=
  supported_iff check_fbcaefad7311_37 x
example : tests check_fbcaefad7311_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c36a0377ffda_36 : Rule := ⟨"c36a0377ffda_36", .criminal, "构成犯罪的"⟩
theorem rule_c36a0377ffda_36 (x : Evidence) :
    review check_c36a0377ffda_36 x = .criminal ↔ supported check_c36a0377ffda_36 x :=
  supported_iff check_c36a0377ffda_36 x
example : tests check_c36a0377ffda_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_58721e56d333_31 : Rule := ⟨"58721e56d333_31", .criminal, "构成犯罪的"⟩
theorem rule_58721e56d333_31 (x : Evidence) :
    review check_58721e56d333_31 x = .criminal ↔ supported check_58721e56d333_31 x :=
  supported_iff check_58721e56d333_31 x
example : tests check_58721e56d333_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e86f86c458f6_21 : Rule := ⟨"e86f86c458f6_21", .criminal, "构成犯罪的"⟩
theorem rule_e86f86c458f6_21 (x : Evidence) :
    review check_e86f86c458f6_21 x = .criminal ↔ supported check_e86f86c458f6_21 x :=
  supported_iff check_e86f86c458f6_21 x
example : tests check_e86f86c458f6_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e86f86c458f6_22 : Rule := ⟨"e86f86c458f6_22", .criminal, "构成犯罪的"⟩
theorem rule_e86f86c458f6_22 (x : Evidence) :
    review check_e86f86c458f6_22 x = .criminal ↔ supported check_e86f86c458f6_22 x :=
  supported_iff check_e86f86c458f6_22 x
example : tests check_e86f86c458f6_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cbd7f85ad1097
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e86f86c458f6_24 : Rule := ⟨"e86f86c458f6_24", .criminal, "构成犯罪的"⟩
theorem rule_e86f86c458f6_24 (x : Evidence) :
    review check_e86f86c458f6_24 x = .criminal ↔ supported check_e86f86c458f6_24 x :=
  supported_iff check_e86f86c458f6_24 x
example : tests check_e86f86c458f6_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9192bddd54e8_35 : Rule := ⟨"9192bddd54e8_35", .criminal, "构成犯罪的"⟩
theorem rule_9192bddd54e8_35 (x : Evidence) :
    review check_9192bddd54e8_35 x = .criminal ↔ supported check_9192bddd54e8_35 x :=
  supported_iff check_9192bddd54e8_35 x
example : tests check_9192bddd54e8_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9192bddd54e8_36 : Rule := ⟨"9192bddd54e8_36", .criminal, "构成犯罪的"⟩
theorem rule_9192bddd54e8_36 (x : Evidence) :
    review check_9192bddd54e8_36 x = .criminal ↔ supported check_9192bddd54e8_36 x :=
  supported_iff check_9192bddd54e8_36 x
example : tests check_9192bddd54e8_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3a11f916d54c_32 : Rule := ⟨"3a11f916d54c_32", .criminal, "构成犯罪的"⟩
theorem rule_3a11f916d54c_32 (x : Evidence) :
    review check_3a11f916d54c_32 x = .criminal ↔ supported check_3a11f916d54c_32 x :=
  supported_iff check_3a11f916d54c_32 x
example : tests check_3a11f916d54c_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a9f5e7c9cad1_36 : Rule := ⟨"a9f5e7c9cad1_36", .criminal, "构成犯罪的"⟩
theorem rule_a9f5e7c9cad1_36 (x : Evidence) :
    review check_a9f5e7c9cad1_36 x = .criminal ↔ supported check_a9f5e7c9cad1_36 x :=
  supported_iff check_a9f5e7c9cad1_36 x
example : tests check_a9f5e7c9cad1_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db1eac3e8e24_28 : Rule := ⟨"db1eac3e8e24_28", .criminal, "构成犯罪的"⟩
theorem rule_db1eac3e8e24_28 (x : Evidence) :
    review check_db1eac3e8e24_28 x = .criminal ↔ supported check_db1eac3e8e24_28 x :=
  supported_iff check_db1eac3e8e24_28 x
example : tests check_db1eac3e8e24_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db1eac3e8e24_29 : Rule := ⟨"db1eac3e8e24_29", .criminal, "构成犯罪的"⟩
theorem rule_db1eac3e8e24_29 (x : Evidence) :
    review check_db1eac3e8e24_29 x = .criminal ↔ supported check_db1eac3e8e24_29 x :=
  supported_iff check_db1eac3e8e24_29 x
example : tests check_db1eac3e8e24_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_db1eac3e8e24_30 : Rule := ⟨"db1eac3e8e24_30", .criminal, "构成犯罪的"⟩
theorem rule_db1eac3e8e24_30 (x : Evidence) :
    review check_db1eac3e8e24_30 x = .criminal ↔ supported check_db1eac3e8e24_30 x :=
  supported_iff check_db1eac3e8e24_30 x
example : tests check_db1eac3e8e24_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a54a85d9a01c_47 : Rule := ⟨"a54a85d9a01c_47", .criminal, "构成犯罪的"⟩
theorem rule_a54a85d9a01c_47 (x : Evidence) :
    review check_a54a85d9a01c_47 x = .criminal ↔ supported check_a54a85d9a01c_47 x :=
  supported_iff check_a54a85d9a01c_47 x
example : tests check_a54a85d9a01c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a54a85d9a01c_48 : Rule := ⟨"a54a85d9a01c_48", .criminal, "构成犯罪的"⟩
theorem rule_a54a85d9a01c_48 (x : Evidence) :
    review check_a54a85d9a01c_48 x = .criminal ↔ supported check_a54a85d9a01c_48 x :=
  supported_iff check_a54a85d9a01c_48 x
example : tests check_a54a85d9a01c_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a54a85d9a01c_49 : Rule := ⟨"a54a85d9a01c_49", .criminal, "构成犯罪的"⟩
theorem rule_a54a85d9a01c_49 (x : Evidence) :
    review check_a54a85d9a01c_49 x = .criminal ↔ supported check_a54a85d9a01c_49 x :=
  supported_iff check_a54a85d9a01c_49 x
example : tests check_a54a85d9a01c_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a54a85d9a01c_51 : Rule := ⟨"a54a85d9a01c_51", .criminal, "构成犯罪的"⟩
theorem rule_a54a85d9a01c_51 (x : Evidence) :
    review check_a54a85d9a01c_51 x = .criminal ↔ supported check_a54a85d9a01c_51 x :=
  supported_iff check_a54a85d9a01c_51 x
example : tests check_a54a85d9a01c_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36e36358ffd1_46 : Rule := ⟨"36e36358ffd1_46", .criminal, "构成犯罪的"⟩
theorem rule_36e36358ffd1_46 (x : Evidence) :
    review check_36e36358ffd1_46 x = .criminal ↔ supported check_36e36358ffd1_46 x :=
  supported_iff check_36e36358ffd1_46 x
example : tests check_36e36358ffd1_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba4ec63e8bdc_25 : Rule := ⟨"ba4ec63e8bdc_25", .criminal, "构成犯罪的"⟩
theorem rule_ba4ec63e8bdc_25 (x : Evidence) :
    review check_ba4ec63e8bdc_25 x = .criminal ↔ supported check_ba4ec63e8bdc_25 x :=
  supported_iff check_ba4ec63e8bdc_25 x
example : tests check_ba4ec63e8bdc_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba4ec63e8bdc_26 : Rule := ⟨"ba4ec63e8bdc_26", .criminal, "构成犯罪的"⟩
theorem rule_ba4ec63e8bdc_26 (x : Evidence) :
    review check_ba4ec63e8bdc_26 x = .criminal ↔ supported check_ba4ec63e8bdc_26 x :=
  supported_iff check_ba4ec63e8bdc_26 x
example : tests check_ba4ec63e8bdc_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba4ec63e8bdc_27 : Rule := ⟨"ba4ec63e8bdc_27", .criminal, "构成犯罪的"⟩
theorem rule_ba4ec63e8bdc_27 (x : Evidence) :
    review check_ba4ec63e8bdc_27 x = .criminal ↔ supported check_ba4ec63e8bdc_27 x :=
  supported_iff check_ba4ec63e8bdc_27 x
example : tests check_ba4ec63e8bdc_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bf934df222ff_29 : Rule := ⟨"bf934df222ff_29", .criminal, "构成犯罪的"⟩
theorem rule_bf934df222ff_29 (x : Evidence) :
    review check_bf934df222ff_29 x = .criminal ↔ supported check_bf934df222ff_29 x :=
  supported_iff check_bf934df222ff_29 x
example : tests check_bf934df222ff_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
