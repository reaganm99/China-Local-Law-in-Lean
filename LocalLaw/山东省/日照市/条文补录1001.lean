import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7cec47f9997d_41 : Rule := ⟨"7cec47f9997d_41", .criminal, "构成犯罪的"⟩
theorem rule_7cec47f9997d_41 (x : Evidence) :
    review check_7cec47f9997d_41 x = .criminal ↔ supported check_7cec47f9997d_41 x :=
  supported_iff check_7cec47f9997d_41 x
example : tests check_7cec47f9997d_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第五十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_6d8022041311_50 : Rule := ⟨"6d8022041311_50", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_6d8022041311_50 (x : Evidence) :
    review check_6d8022041311_50 x = .follow ↔ supported check_6d8022041311_50 x :=
  supported_iff check_6d8022041311_50 x
example : tests check_6d8022041311_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第五十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d8022041311_54 : Rule := ⟨"6d8022041311_54", .criminal, "构成犯罪的"⟩
theorem rule_6d8022041311_54 (x : Evidence) :
    review check_6d8022041311_54 x = .criminal ↔ supported check_6d8022041311_54 x :=
  supported_iff check_6d8022041311_54 x
example : tests check_6d8022041311_54 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3d1a6aedcaf1_41 : Rule := ⟨"3d1a6aedcaf1_41", .criminal, "构成犯罪的"⟩
theorem rule_3d1a6aedcaf1_41 (x : Evidence) :
    review check_3d1a6aedcaf1_41 x = .criminal ↔ supported check_3d1a6aedcaf1_41 x :=
  supported_iff check_3d1a6aedcaf1_41 x
example : tests check_3d1a6aedcaf1_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bae0ef3174bd_35 : Rule := ⟨"bae0ef3174bd_35", .criminal, "构成犯罪的"⟩
theorem rule_bae0ef3174bd_35 (x : Evidence) :
    review check_bae0ef3174bd_35 x = .criminal ↔ supported check_bae0ef3174bd_35 x :=
  supported_iff check_bae0ef3174bd_35 x
example : tests check_bae0ef3174bd_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第三十八条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_02008b6a3c1d_38 : Rule := ⟨"02008b6a3c1d_38", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_02008b6a3c1d_38 (x : Evidence) :
    review check_02008b6a3c1d_38 x = .criminal ↔ supported check_02008b6a3c1d_38 x :=
  supported_iff check_02008b6a3c1d_38 x
example : tests check_02008b6a3c1d_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c8919a5c769c_40 : Rule := ⟨"c8919a5c769c_40", .criminal, "构成犯罪的"⟩
theorem rule_c8919a5c769c_40 (x : Evidence) :
    review check_c8919a5c769c_40 x = .criminal ↔ supported check_c8919a5c769c_40 x :=
  supported_iff check_c8919a5c769c_40 x
example : tests check_c8919a5c769c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_59751a7ced43_48 : Rule := ⟨"59751a7ced43_48", .criminal, "构成犯罪的"⟩
theorem rule_59751a7ced43_48 (x : Evidence) :
    review check_59751a7ced43_48 x = .criminal ↔ supported check_59751a7ced43_48 x :=
  supported_iff check_59751a7ced43_48 x
example : tests check_59751a7ced43_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7d936bc43c44_46 : Rule := ⟨"7d936bc43c44_46", .criminal, "构成犯罪的"⟩
theorem rule_7d936bc43c44_46 (x : Evidence) :
    review check_7d936bc43c44_46 x = .criminal ↔ supported check_7d936bc43c44_46 x :=
  supported_iff check_7d936bc43c44_46 x
example : tests check_7d936bc43c44_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8be92b1744b7_36 : Rule := ⟨"8be92b1744b7_36", .criminal, "构成犯罪的"⟩
theorem rule_8be92b1744b7_36 (x : Evidence) :
    review check_8be92b1744b7_36 x = .criminal ↔ supported check_8be92b1744b7_36 x :=
  supported_iff check_8be92b1744b7_36 x
example : tests check_8be92b1744b7_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d298d11f62
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8be92b1744b7_37 : Rule := ⟨"8be92b1744b7_37", .criminal, "构成犯罪的"⟩
theorem rule_8be92b1744b7_37 (x : Evidence) :
    review check_8be92b1744b7_37 x = .criminal ↔ supported check_8be92b1744b7_37 x :=
  supported_iff check_8be92b1744b7_37 x
example : tests check_8be92b1744b7_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第八十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72c390d7a7aa_80 : Rule := ⟨"72c390d7a7aa_80", .criminal, "构成犯罪的"⟩
theorem rule_72c390d7a7aa_80 (x : Evidence) :
    review check_72c390d7a7aa_80 x = .criminal ↔ supported check_72c390d7a7aa_80 x :=
  supported_iff check_72c390d7a7aa_80 x
example : tests check_72c390d7a7aa_80 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_39147acbc030_44 : Rule := ⟨"39147acbc030_44", .criminal, "构成犯罪的"⟩
theorem rule_39147acbc030_44 (x : Evidence) :
    review check_39147acbc030_44 x = .criminal ↔ supported check_39147acbc030_44 x :=
  supported_iff check_39147acbc030_44 x
example : tests check_39147acbc030_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1fb9812f3fb9_41 : Rule := ⟨"1fb9812f3fb9_41", .criminal, "构成犯罪的"⟩
theorem rule_1fb9812f3fb9_41 (x : Evidence) :
    review check_1fb9812f3fb9_41 x = .criminal ↔ supported check_1fb9812f3fb9_41 x :=
  supported_iff check_1fb9812f3fb9_41 x
example : tests check_1fb9812f3fb9_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
