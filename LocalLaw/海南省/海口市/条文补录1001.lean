import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_91a3e2e534f7_52 : Rule := ⟨"91a3e2e534f7_52", .criminal, "构成犯罪的"⟩
theorem rule_91a3e2e534f7_52 (x : Evidence) :
    review check_91a3e2e534f7_52 x = .criminal ↔ supported check_91a3e2e534f7_52 x :=
  supported_iff check_91a3e2e534f7_52 x
example : tests check_91a3e2e534f7_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46551f9efa12_52 : Rule := ⟨"46551f9efa12_52", .criminal, "构成犯罪的"⟩
theorem rule_46551f9efa12_52 (x : Evidence) :
    review check_46551f9efa12_52 x = .criminal ↔ supported check_46551f9efa12_52 x :=
  supported_iff check_46551f9efa12_52 x
example : tests check_46551f9efa12_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1ddec3364b8_29 : Rule := ⟨"d1ddec3364b8_29", .criminal, "构成犯罪的"⟩
theorem rule_d1ddec3364b8_29 (x : Evidence) :
    review check_d1ddec3364b8_29 x = .criminal ↔ supported check_d1ddec3364b8_29 x :=
  supported_iff check_d1ddec3364b8_29 x
example : tests check_d1ddec3364b8_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d1ddec3364b8_31 : Rule := ⟨"d1ddec3364b8_31", .criminal, "构成犯罪的"⟩
theorem rule_d1ddec3364b8_31 (x : Evidence) :
    review check_d1ddec3364b8_31 x = .criminal ↔ supported check_d1ddec3364b8_31 x :=
  supported_iff check_d1ddec3364b8_31 x
example : tests check_d1ddec3364b8_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c6b1965e2153_25 : Rule := ⟨"c6b1965e2153_25", .criminal, "构成犯罪的"⟩
theorem rule_c6b1965e2153_25 (x : Evidence) :
    review check_c6b1965e2153_25 x = .criminal ↔ supported check_c6b1965e2153_25 x :=
  supported_iff check_c6b1965e2153_25 x
example : tests check_c6b1965e2153_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第十七条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_bfbbf9ab7d58_17 : Rule := ⟨"bfbbf9ab7d58_17", .regulations, "法律、法规另有规定的"⟩
theorem rule_bfbbf9ab7d58_17 (x : Evidence) :
    review check_bfbbf9ab7d58_17 x = .follow ↔ supported check_bfbbf9ab7d58_17 x :=
  supported_iff check_bfbbf9ab7d58_17 x
example : tests check_bfbbf9ab7d58_17 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第八十四条（节选）　构成犯罪的，由司法机关依法追究其刑事责任。
司法机关追究分支
-/
def check_bfbbf9ab7d58_84 : Rule := ⟨"bfbbf9ab7d58_84", .judicial, "构成犯罪的"⟩
theorem rule_bfbbf9ab7d58_84 (x : Evidence) :
    review check_bfbbf9ab7d58_84 x = .judicial ↔ supported check_bfbbf9ab7d58_84 x :=
  supported_iff check_bfbbf9ab7d58_84 x
example : tests check_bfbbf9ab7d58_84 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_383742da7f32_36 : Rule := ⟨"383742da7f32_36", .criminal, "构成犯罪的"⟩
theorem rule_383742da7f32_36 (x : Evidence) :
    review check_383742da7f32_36 x = .criminal ↔ supported check_383742da7f32_36 x :=
  supported_iff check_383742da7f32_36 x
example : tests check_383742da7f32_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市城市容貌管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_383742da7f32_37 : Rule := ⟨"383742da7f32_37", .criminal, "构成犯罪的"⟩
theorem rule_383742da7f32_37 (x : Evidence) :
    review check_383742da7f32_37 x = .criminal ↔ supported check_383742da7f32_37 x :=
  supported_iff check_383742da7f32_37 x
example : tests check_383742da7f32_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d98fb19957b8_41 : Rule := ⟨"d98fb19957b8_41", .criminal, "构成犯罪的"⟩
theorem rule_d98fb19957b8_41 (x : Evidence) :
    review check_d98fb19957b8_41 x = .criminal ↔ supported check_d98fb19957b8_41 x :=
  supported_iff check_d98fb19957b8_41 x
example : tests check_d98fb19957b8_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d59b310d134_19 : Rule := ⟨"4d59b310d134_19", .criminal, "构成犯罪的"⟩
theorem rule_4d59b310d134_19 (x : Evidence) :
    review check_4d59b310d134_19 x = .criminal ↔ supported check_4d59b310d134_19 x :=
  supported_iff check_4d59b310d134_19 x
example : tests check_4d59b310d134_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b0caa63b752_47 : Rule := ⟨"3b0caa63b752_47", .criminal, "构成犯罪的"⟩
theorem rule_3b0caa63b752_47 (x : Evidence) :
    review check_3b0caa63b752_47 x = .criminal ↔ supported check_3b0caa63b752_47 x :=
  supported_iff check_3b0caa63b752_47 x
example : tests check_3b0caa63b752_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53b99561f587_23 : Rule := ⟨"53b99561f587_23", .criminal, "构成犯罪的"⟩
theorem rule_53b99561f587_23 (x : Evidence) :
    review check_53b99561f587_23 x = .criminal ↔ supported check_53b99561f587_23 x :=
  supported_iff check_53b99561f587_23 x
example : tests check_53b99561f587_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第五十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_49e1a0e23cd7_59 : Rule := ⟨"49e1a0e23cd7_59", .criminal, "构成犯罪的"⟩
theorem rule_49e1a0e23cd7_59 (x : Evidence) :
    review check_49e1a0e23cd7_59 x = .criminal ↔ supported check_49e1a0e23cd7_59 x :=
  supported_iff check_49e1a0e23cd7_59 x
example : tests check_49e1a0e23cd7_59 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60382a2061a4_55 : Rule := ⟨"60382a2061a4_55", .criminal, "构成犯罪的"⟩
theorem rule_60382a2061a4_55 (x : Evidence) :
    review check_60382a2061a4_55 x = .criminal ↔ supported check_60382a2061a4_55 x :=
  supported_iff check_60382a2061a4_55 x
example : tests check_60382a2061a4_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18
原文节选
第六十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_60382a2061a4_63 : Rule := ⟨"60382a2061a4_63", .criminal, "构成犯罪的"⟩
theorem rule_60382a2061a4_63 (x : Evidence) :
    review check_60382a2061a4_63 x = .criminal ↔ supported check_60382a2061a4_63 x :=
  supported_iff check_60382a2061a4_63 x
example : tests check_60382a2061a4_63 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_817aa7a2d896_29 : Rule := ⟨"817aa7a2d896_29", .criminal, "构成犯罪的"⟩
theorem rule_817aa7a2d896_29 (x : Evidence) :
    review check_817aa7a2d896_29 x = .criminal ↔ supported check_817aa7a2d896_29 x :=
  supported_iff check_817aa7a2d896_29 x
example : tests check_817aa7a2d896_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_817aa7a2d896_34 : Rule := ⟨"817aa7a2d896_34", .criminal, "构成犯罪的"⟩
theorem rule_817aa7a2d896_34 (x : Evidence) :
    review check_817aa7a2d896_34 x = .criminal ↔ supported check_817aa7a2d896_34 x :=
  supported_iff check_817aa7a2d896_34 x
example : tests check_817aa7a2d896_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_11e05a88ce23_36 : Rule := ⟨"11e05a88ce23_36", .criminal, "构成犯罪的"⟩
theorem rule_11e05a88ce23_36 (x : Evidence) :
    review check_11e05a88ce23_36 x = .criminal ↔ supported check_11e05a88ce23_36 x :=
  supported_iff check_11e05a88ce23_36 x
example : tests check_11e05a88ce23_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_43fca26123dc_41 : Rule := ⟨"43fca26123dc_41", .criminal, "构成犯罪的"⟩
theorem rule_43fca26123dc_41 (x : Evidence) :
    review check_43fca26123dc_41 x = .criminal ↔ supported check_43fca26123dc_41 x :=
  supported_iff check_43fca26123dc_41 x
example : tests check_43fca26123dc_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市民办教育促进和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_039f9bb9df6c_35 : Rule := ⟨"039f9bb9df6c_35", .criminal, "构成犯罪的"⟩
theorem rule_039f9bb9df6c_35 (x : Evidence) :
    review check_039f9bb9df6c_35 x = .criminal ↔ supported check_039f9bb9df6c_35 x :=
  supported_iff check_039f9bb9df6c_35 x
example : tests check_039f9bb9df6c_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_12485d76007f_28 : Rule := ⟨"12485d76007f_28", .criminal, "构成犯罪的"⟩
theorem rule_12485d76007f_28 (x : Evidence) :
    review check_12485d76007f_28 x = .criminal ↔ supported check_12485d76007f_28 x :=
  supported_iff check_12485d76007f_28 x
example : tests check_12485d76007f_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb1b3e249e94_36 : Rule := ⟨"bb1b3e249e94_36", .criminal, "构成犯罪的"⟩
theorem rule_bb1b3e249e94_36 (x : Evidence) :
    review check_bb1b3e249e94_36 x = .criminal ↔ supported check_bb1b3e249e94_36 x :=
  supported_iff check_bb1b3e249e94_36 x
example : tests check_bb1b3e249e94_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bb1b3e249e94_38 : Rule := ⟨"bb1b3e249e94_38", .criminal, "构成犯罪的"⟩
theorem rule_bb1b3e249e94_38 (x : Evidence) :
    review check_bb1b3e249e94_38 x = .criminal ↔ supported check_bb1b3e249e94_38 x :=
  supported_iff check_bb1b3e249e94_38 x
example : tests check_bb1b3e249e94_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ce9a4b9a5e4_25 : Rule := ⟨"0ce9a4b9a5e4_25", .criminal, "构成犯罪的"⟩
theorem rule_0ce9a4b9a5e4_25 (x : Evidence) :
    review check_0ce9a4b9a5e4_25 x = .criminal ↔ supported check_0ce9a4b9a5e4_25 x :=
  supported_iff check_0ce9a4b9a5e4_25 x
example : tests check_0ce9a4b9a5e4_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市烟花爆竹管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5e25d388b7e0_22 : Rule := ⟨"5e25d388b7e0_22", .criminal, "构成犯罪的"⟩
theorem rule_5e25d388b7e0_22 (x : Evidence) :
    review check_5e25d388b7e0_22 x = .criminal ↔ supported check_5e25d388b7e0_22 x :=
  supported_iff check_5e25d388b7e0_22 x
example : tests check_5e25d388b7e0_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b5b02c7cf71_53 : Rule := ⟨"6b5b02c7cf71_53", .criminal, "构成犯罪的"⟩
theorem rule_6b5b02c7cf71_53 (x : Evidence) :
    review check_6b5b02c7cf71_53 x = .criminal ↔ supported check_6b5b02c7cf71_53 x :=
  supported_iff check_6b5b02c7cf71_53 x
example : tests check_6b5b02c7cf71_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3275fa3ccb9d_33 : Rule := ⟨"3275fa3ccb9d_33", .criminal, "构成犯罪的"⟩
theorem rule_3275fa3ccb9d_33 (x : Evidence) :
    review check_3275fa3ccb9d_33 x = .criminal ↔ supported check_3275fa3ccb9d_33 x :=
  supported_iff check_3275fa3ccb9d_33 x
example : tests check_3275fa3ccb9d_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fd313632330b_34 : Rule := ⟨"fd313632330b_34", .criminal, "构成犯罪的"⟩
theorem rule_fd313632330b_34 (x : Evidence) :
    review check_fd313632330b_34 x = .criminal ↔ supported check_fd313632330b_34 x :=
  supported_iff check_fd313632330b_34 x
example : tests check_fd313632330b_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市病媒生物预防控制管理办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8d2962a991d6_38 : Rule := ⟨"8d2962a991d6_38", .criminal, "构成犯罪的"⟩
theorem rule_8d2962a991d6_38 (x : Evidence) :
    review check_8d2962a991d6_38 x = .criminal ↔ supported check_8d2962a991d6_38 x :=
  supported_iff check_8d2962a991d6_38 x
example : tests check_8d2962a991d6_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_beea3571e9a6_45 : Rule := ⟨"beea3571e9a6_45", .criminal, "构成犯罪的"⟩
theorem rule_beea3571e9a6_45 (x : Evidence) :
    review check_beea3571e9a6_45 x = .criminal ↔ supported check_beea3571e9a6_45 x :=
  supported_iff check_beea3571e9a6_45 x
example : tests check_beea3571e9a6_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_beea3571e9a6_46 : Rule := ⟨"beea3571e9a6_46", .criminal, "构成犯罪的"⟩
theorem rule_beea3571e9a6_46 (x : Evidence) :
    review check_beea3571e9a6_46 x = .criminal ↔ supported check_beea3571e9a6_46 x :=
  supported_iff check_beea3571e9a6_46 x
example : tests check_beea3571e9a6_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_beea3571e9a6_47 : Rule := ⟨"beea3571e9a6_47", .criminal, "构成犯罪的"⟩
theorem rule_beea3571e9a6_47 (x : Evidence) :
    review check_beea3571e9a6_47 x = .criminal ↔ supported check_beea3571e9a6_47 x :=
  supported_iff check_beea3571e9a6_47 x
example : tests check_beea3571e9a6_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_beea3571e9a6_48 : Rule := ⟨"beea3571e9a6_48", .criminal, "构成犯罪的"⟩
theorem rule_beea3571e9a6_48 (x : Evidence) :
    review check_beea3571e9a6_48 x = .criminal ↔ supported check_beea3571e9a6_48 x :=
  supported_iff check_beea3571e9a6_48 x
example : tests check_beea3571e9a6_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_199af14e04bf_32 : Rule := ⟨"199af14e04bf_32", .criminal, "构成犯罪的"⟩
theorem rule_199af14e04bf_32 (x : Evidence) :
    review check_199af14e04bf_32 x = .criminal ↔ supported check_199af14e04bf_32 x :=
  supported_iff check_199af14e04bf_32 x
example : tests check_199af14e04bf_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c31ffc7ce71c_23 : Rule := ⟨"c31ffc7ce71c_23", .criminal, "构成犯罪的"⟩
theorem rule_c31ffc7ce71c_23 (x : Evidence) :
    review check_c31ffc7ce71c_23 x = .criminal ↔ supported check_c31ffc7ce71c_23 x :=
  supported_iff check_c31ffc7ce71c_23 x
example : tests check_c31ffc7ce71c_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市防控和处置违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8ed4966f512e_27 : Rule := ⟨"8ed4966f512e_27", .criminal, "构成犯罪的"⟩
theorem rule_8ed4966f512e_27 (x : Evidence) :
    review check_8ed4966f512e_27 x = .criminal ↔ supported check_8ed4966f512e_27 x :=
  supported_iff check_8ed4966f512e_27 x
example : tests check_8ed4966f512e_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_52658ddc8f99_26 : Rule := ⟨"52658ddc8f99_26", .criminal, "构成犯罪的"⟩
theorem rule_52658ddc8f99_26 (x : Evidence) :
    review check_52658ddc8f99_26 x = .criminal ↔ supported check_52658ddc8f99_26 x :=
  supported_iff check_52658ddc8f99_26 x
example : tests check_52658ddc8f99_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b695aa2c037e_24 : Rule := ⟨"b695aa2c037e_24", .criminal, "构成犯罪的"⟩
theorem rule_b695aa2c037e_24 (x : Evidence) :
    review check_b695aa2c037e_24 x = .criminal ↔ supported check_b695aa2c037e_24 x :=
  supported_iff check_b695aa2c037e_24 x
example : tests check_b695aa2c037e_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b695aa2c037e_26 : Rule := ⟨"b695aa2c037e_26", .criminal, "构成犯罪的"⟩
theorem rule_b695aa2c037e_26 (x : Evidence) :
    review check_b695aa2c037e_26 x = .criminal ↔ supported check_b695aa2c037e_26 x :=
  supported_iff check_b695aa2c037e_26 x
example : tests check_b695aa2c037e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
