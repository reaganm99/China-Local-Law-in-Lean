import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b331c9de7f92_23 : Rule := ⟨"b331c9de7f92_23", .criminal, "构成犯罪的"⟩
theorem rule_b331c9de7f92_23 (x : Evidence) :
    review check_b331c9de7f92_23 x = .criminal ↔ supported check_b331c9de7f92_23 x :=
  supported_iff check_b331c9de7f92_23 x
example : tests check_b331c9de7f92_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b331c9de7f92_24 : Rule := ⟨"b331c9de7f92_24", .criminal, "构成犯罪的"⟩
theorem rule_b331c9de7f92_24 (x : Evidence) :
    review check_b331c9de7f92_24 x = .criminal ↔ supported check_b331c9de7f92_24 x :=
  supported_iff check_b331c9de7f92_24 x
example : tests check_b331c9de7f92_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2161f2e7789_50 : Rule := ⟨"d2161f2e7789_50", .criminal, "构成犯罪的"⟩
theorem rule_d2161f2e7789_50 (x : Evidence) :
    review check_d2161f2e7789_50 x = .criminal ↔ supported check_d2161f2e7789_50 x :=
  supported_iff check_d2161f2e7789_50 x
example : tests check_d2161f2e7789_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0cf21354c052_15 : Rule := ⟨"0cf21354c052_15", .criminal, "构成犯罪的"⟩
theorem rule_0cf21354c052_15 (x : Evidence) :
    review check_0cf21354c052_15 x = .criminal ↔ supported check_0cf21354c052_15 x :=
  supported_iff check_0cf21354c052_15 x
example : tests check_0cf21354c052_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35e55a0b33be_29 : Rule := ⟨"35e55a0b33be_29", .criminal, "构成犯罪的"⟩
theorem rule_35e55a0b33be_29 (x : Evidence) :
    review check_35e55a0b33be_29 x = .criminal ↔ supported check_35e55a0b33be_29 x :=
  supported_iff check_35e55a0b33be_29 x
example : tests check_35e55a0b33be_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_35e55a0b33be_30 : Rule := ⟨"35e55a0b33be_30", .criminal, "构成犯罪的"⟩
theorem rule_35e55a0b33be_30 (x : Evidence) :
    review check_35e55a0b33be_30 x = .criminal ↔ supported check_35e55a0b33be_30 x :=
  supported_iff check_35e55a0b33be_30 x
example : tests check_35e55a0b33be_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c74753939a5b_39 : Rule := ⟨"c74753939a5b_39", .criminal, "构成犯罪的"⟩
theorem rule_c74753939a5b_39 (x : Evidence) :
    review check_c74753939a5b_39 x = .criminal ↔ supported check_c74753939a5b_39 x :=
  supported_iff check_c74753939a5b_39 x
example : tests check_c74753939a5b_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c74753939a5b_40 : Rule := ⟨"c74753939a5b_40", .criminal, "构成犯罪的"⟩
theorem rule_c74753939a5b_40 (x : Evidence) :
    review check_c74753939a5b_40 x = .criminal ↔ supported check_c74753939a5b_40 x :=
  supported_iff check_c74753939a5b_40 x
example : tests check_c74753939a5b_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd6de7a768f1_34 : Rule := ⟨"fd6de7a768f1_34", .criminal, "构成犯罪的"⟩
theorem rule_fd6de7a768f1_34 (x : Evidence) :
    review check_fd6de7a768f1_34 x = .criminal ↔ supported check_fd6de7a768f1_34 x :=
  supported_iff check_fd6de7a768f1_34 x
example : tests check_fd6de7a768f1_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2d790909ac1_50 : Rule := ⟨"f2d790909ac1_50", .criminal, "构成犯罪的"⟩
theorem rule_f2d790909ac1_50 (x : Evidence) :
    review check_f2d790909ac1_50 x = .criminal ↔ supported check_f2d790909ac1_50 x :=
  supported_iff check_f2d790909ac1_50 x
example : tests check_f2d790909ac1_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ba257292c685_48 : Rule := ⟨"ba257292c685_48", .criminal, "构成犯罪的"⟩
theorem rule_ba257292c685_48 (x : Evidence) :
    review check_ba257292c685_48 x = .criminal ↔ supported check_ba257292c685_48 x :=
  supported_iff check_ba257292c685_48 x
example : tests check_ba257292c685_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_02a3183be6c9_28 : Rule := ⟨"02a3183be6c9_28", .criminal, "构成犯罪的"⟩
theorem rule_02a3183be6c9_28 (x : Evidence) :
    review check_02a3183be6c9_28 x = .criminal ↔ supported check_02a3183be6c9_28 x :=
  supported_iff check_02a3183be6c9_28 x
example : tests check_02a3183be6c9_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_02a3183be6c9_30 : Rule := ⟨"02a3183be6c9_30", .criminal, "构成犯罪的"⟩
theorem rule_02a3183be6c9_30 (x : Evidence) :
    review check_02a3183be6c9_30 x = .criminal ↔ supported check_02a3183be6c9_30 x :=
  supported_iff check_02a3183be6c9_30 x
example : tests check_02a3183be6c9_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0653bb47e2a6_49 : Rule := ⟨"0653bb47e2a6_49", .criminal, "构成犯罪的"⟩
theorem rule_0653bb47e2a6_49 (x : Evidence) :
    review check_0653bb47e2a6_49 x = .criminal ↔ supported check_0653bb47e2a6_49 x :=
  supported_iff check_0653bb47e2a6_49 x
example : tests check_0653bb47e2a6_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80641606b31d_31 : Rule := ⟨"80641606b31d_31", .criminal, "构成犯罪的"⟩
theorem rule_80641606b31d_31 (x : Evidence) :
    review check_80641606b31d_31 x = .criminal ↔ supported check_80641606b31d_31 x :=
  supported_iff check_80641606b31d_31 x
example : tests check_80641606b31d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_80641606b31d_32 : Rule := ⟨"80641606b31d_32", .criminal, "构成犯罪的"⟩
theorem rule_80641606b31d_32 (x : Evidence) :
    review check_80641606b31d_32 x = .criminal ↔ supported check_80641606b31d_32 x :=
  supported_iff check_80641606b31d_32 x
example : tests check_80641606b31d_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b2dfcd624314_46 : Rule := ⟨"b2dfcd624314_46", .criminal, "构成犯罪的"⟩
theorem rule_b2dfcd624314_46 (x : Evidence) :
    review check_b2dfcd624314_46 x = .criminal ↔ supported check_b2dfcd624314_46 x :=
  supported_iff check_b2dfcd624314_46 x
example : tests check_b2dfcd624314_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3aa56ace5c8f_14 : Rule := ⟨"3aa56ace5c8f_14", .criminal, "构成犯罪的"⟩
theorem rule_3aa56ace5c8f_14 (x : Evidence) :
    review check_3aa56ace5c8f_14 x = .criminal ↔ supported check_3aa56ace5c8f_14 x :=
  supported_iff check_3aa56ace5c8f_14 x
example : tests check_3aa56ace5c8f_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91d93685b12e_31 : Rule := ⟨"91d93685b12e_31", .criminal, "构成犯罪的"⟩
theorem rule_91d93685b12e_31 (x : Evidence) :
    review check_91d93685b12e_31 x = .criminal ↔ supported check_91d93685b12e_31 x :=
  supported_iff check_91d93685b12e_31 x
example : tests check_91d93685b12e_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第二十二条（节选）　违反本办法规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_b15b918371c3_22 : Rule := ⟨"b15b918371c3_22", .regulations, "违反本办法规定，法律、法规已有法律责任规定的"⟩
theorem rule_b15b918371c3_22 (x : Evidence) :
    review check_b15b918371c3_22 x = .follow ↔ supported check_b15b918371c3_22 x :=
  supported_iff check_b15b918371c3_22 x
example : tests check_b15b918371c3_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b15b918371c3_23 : Rule := ⟨"b15b918371c3_23", .criminal, "构成犯罪的"⟩
theorem rule_b15b918371c3_23 (x : Evidence) :
    review check_b15b918371c3_23 x = .criminal ↔ supported check_b15b918371c3_23 x :=
  supported_iff check_b15b918371c3_23 x
example : tests check_b15b918371c3_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b15b918371c3_24 : Rule := ⟨"b15b918371c3_24", .criminal, "构成犯罪的"⟩
theorem rule_b15b918371c3_24 (x : Evidence) :
    review check_b15b918371c3_24 x = .criminal ↔ supported check_b15b918371c3_24 x :=
  supported_iff check_b15b918371c3_24 x
example : tests check_b15b918371c3_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b15b918371c3_25 : Rule := ⟨"b15b918371c3_25", .criminal, "构成犯罪的"⟩
theorem rule_b15b918371c3_25 (x : Evidence) :
    review check_b15b918371c3_25 x = .criminal ↔ supported check_b15b918371c3_25 x :=
  supported_iff check_b15b918371c3_25 x
example : tests check_b15b918371c3_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
