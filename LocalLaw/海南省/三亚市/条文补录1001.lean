import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_c97512fdbe0e_35 : Rule := ⟨"c97512fdbe0e_35", .criminal, "构成犯罪的"⟩
theorem rule_c97512fdbe0e_35 (x : Evidence) :
    review check_c97512fdbe0e_35 x = .criminal ↔ supported check_c97512fdbe0e_35 x :=
  supported_iff check_c97512fdbe0e_35 x
example : tests check_c97512fdbe0e_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_e0227a6c11db_30 : Rule := ⟨"e0227a6c11db_30", .criminal, "构成犯罪的"⟩
theorem rule_e0227a6c11db_30 (x : Evidence) :
    review check_e0227a6c11db_30 x = .criminal ↔ supported check_e0227a6c11db_30 x :=
  supported_iff check_e0227a6c11db_30 x
example : tests check_e0227a6c11db_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f3a2a7d50f39_34 : Rule := ⟨"f3a2a7d50f39_34", .criminal, "构成犯罪的"⟩
theorem rule_f3a2a7d50f39_34 (x : Evidence) :
    review check_f3a2a7d50f39_34 x = .criminal ↔ supported check_f3a2a7d50f39_34 x :=
  supported_iff check_f3a2a7d50f39_34 x
example : tests check_f3a2a7d50f39_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市旅游市场严重失信联合惩戒若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d585718991e0_15 : Rule := ⟨"d585718991e0_15", .criminal, "构成犯罪的"⟩
theorem rule_d585718991e0_15 (x : Evidence) :
    review check_d585718991e0_15 x = .criminal ↔ supported check_d585718991e0_15 x :=
  supported_iff check_d585718991e0_15 x
example : tests check_d585718991e0_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6dc159cc91c3_29 : Rule := ⟨"6dc159cc91c3_29", .criminal, "构成犯罪的"⟩
theorem rule_6dc159cc91c3_29 (x : Evidence) :
    review check_6dc159cc91c3_29 x = .criminal ↔ supported check_6dc159cc91c3_29 x :=
  supported_iff check_6dc159cc91c3_29 x
example : tests check_6dc159cc91c3_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_138ff6dea0f9_15 : Rule := ⟨"138ff6dea0f9_15", .criminal, "构成犯罪的"⟩
theorem rule_138ff6dea0f9_15 (x : Evidence) :
    review check_138ff6dea0f9_15 x = .criminal ↔ supported check_138ff6dea0f9_15 x :=
  supported_iff check_138ff6dea0f9_15 x
example : tests check_138ff6dea0f9_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_138ff6dea0f9_16 : Rule := ⟨"138ff6dea0f9_16", .criminal, "构成犯罪的"⟩
theorem rule_138ff6dea0f9_16 (x : Evidence) :
    review check_138ff6dea0f9_16 x = .criminal ↔ supported check_138ff6dea0f9_16 x :=
  supported_iff check_138ff6dea0f9_16 x
example : tests check_138ff6dea0f9_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d457c7ee24ad_46 : Rule := ⟨"d457c7ee24ad_46", .criminal, "构成犯罪的"⟩
theorem rule_d457c7ee24ad_46 (x : Evidence) :
    review check_d457c7ee24ad_46 x = .criminal ↔ supported check_d457c7ee24ad_46 x :=
  supported_iff check_d457c7ee24ad_46 x
example : tests check_d457c7ee24ad_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d457c7ee24ad_47 : Rule := ⟨"d457c7ee24ad_47", .criminal, "构成犯罪的"⟩
theorem rule_d457c7ee24ad_47 (x : Evidence) :
    review check_d457c7ee24ad_47 x = .criminal ↔ supported check_d457c7ee24ad_47 x :=
  supported_iff check_d457c7ee24ad_47 x
example : tests check_d457c7ee24ad_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c81e1785719e_35 : Rule := ⟨"c81e1785719e_35", .criminal, "构成犯罪的"⟩
theorem rule_c81e1785719e_35 (x : Evidence) :
    review check_c81e1785719e_35 x = .criminal ↔ supported check_c81e1785719e_35 x :=
  supported_iff check_c81e1785719e_35 x
example : tests check_c81e1785719e_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c81e1785719e_36 : Rule := ⟨"c81e1785719e_36", .criminal, "构成犯罪的"⟩
theorem rule_c81e1785719e_36 (x : Evidence) :
    review check_c81e1785719e_36 x = .criminal ↔ supported check_c81e1785719e_36 x :=
  supported_iff check_c81e1785719e_36 x
example : tests check_c81e1785719e_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ceddbb4cf84_29 : Rule := ⟨"0ceddbb4cf84_29", .criminal, "构成犯罪的"⟩
theorem rule_0ceddbb4cf84_29 (x : Evidence) :
    review check_0ceddbb4cf84_29 x = .criminal ↔ supported check_0ceddbb4cf84_29 x :=
  supported_iff check_0ceddbb4cf84_29 x
example : tests check_0ceddbb4cf84_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《三亚市餐厨垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fcd175a53953_30 : Rule := ⟨"fcd175a53953_30", .criminal, "构成犯罪的"⟩
theorem rule_fcd175a53953_30 (x : Evidence) :
    review check_fcd175a53953_30 x = .criminal ↔ supported check_fcd175a53953_30 x :=
  supported_iff check_fcd175a53953_30 x
example : tests check_fcd175a53953_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
