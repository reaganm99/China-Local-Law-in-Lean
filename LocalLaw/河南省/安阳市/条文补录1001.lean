import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fb2c2dd231f7_21 : Rule := ⟨"fb2c2dd231f7_21", .criminal, "构成犯罪的"⟩
theorem rule_fb2c2dd231f7_21 (x : Evidence) :
    review check_fb2c2dd231f7_21 x = .criminal ↔ supported check_fb2c2dd231f7_21 x :=
  supported_iff check_fb2c2dd231f7_21 x
example : tests check_fb2c2dd231f7_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第五十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_47cf90c40795_51 : Rule := ⟨"47cf90c40795_51", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_47cf90c40795_51 (x : Evidence) :
    review check_47cf90c40795_51 x = .follow ↔ supported check_47cf90c40795_51 x :=
  supported_iff check_47cf90c40795_51 x
example : tests check_47cf90c40795_51 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第五十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47cf90c40795_53 : Rule := ⟨"47cf90c40795_53", .criminal, "构成犯罪的"⟩
theorem rule_47cf90c40795_53 (x : Evidence) :
    review check_47cf90c40795_53 x = .criminal ↔ supported check_47cf90c40795_53 x :=
  supported_iff check_47cf90c40795_53 x
example : tests check_47cf90c40795_53 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9c84fe52b9f0_40 : Rule := ⟨"9c84fe52b9f0_40", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9c84fe52b9f0_40 (x : Evidence) :
    review check_9c84fe52b9f0_40 x = .follow ↔ supported check_9c84fe52b9f0_40 x :=
  supported_iff check_9c84fe52b9f0_40 x
example : tests check_9c84fe52b9f0_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5c2b80da91fe_39 : Rule := ⟨"5c2b80da91fe_39", .criminal, "构成犯罪的"⟩
theorem rule_5c2b80da91fe_39 (x : Evidence) :
    review check_5c2b80da91fe_39 x = .criminal ↔ supported check_5c2b80da91fe_39 x :=
  supported_iff check_5c2b80da91fe_39 x
example : tests check_5c2b80da91fe_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第四十条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5c2b80da91fe_40 : Rule := ⟨"5c2b80da91fe_40", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_5c2b80da91fe_40 (x : Evidence) :
    review check_5c2b80da91fe_40 x = .follow ↔ supported check_5c2b80da91fe_40 x :=
  supported_iff check_5c2b80da91fe_40 x
example : tests check_5c2b80da91fe_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_075d1a84ec31_37 : Rule := ⟨"075d1a84ec31_37", .criminal, "构成犯罪的"⟩
theorem rule_075d1a84ec31_37 (x : Evidence) :
    review check_075d1a84ec31_37 x = .criminal ↔ supported check_075d1a84ec31_37 x :=
  supported_iff check_075d1a84ec31_37 x
example : tests check_075d1a84ec31_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8fc54c951ed8_40 : Rule := ⟨"8fc54c951ed8_40", .criminal, "构成犯罪的"⟩
theorem rule_8fc54c951ed8_40 (x : Evidence) :
    review check_8fc54c951ed8_40 x = .criminal ↔ supported check_8fc54c951ed8_40 x :=
  supported_iff check_8fc54c951ed8_40 x
example : tests check_8fc54c951ed8_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed58b16a7439_30 : Rule := ⟨"ed58b16a7439_30", .criminal, "构成犯罪的"⟩
theorem rule_ed58b16a7439_30 (x : Evidence) :
    review check_ed58b16a7439_30 x = .criminal ↔ supported check_ed58b16a7439_30 x :=
  supported_iff check_ed58b16a7439_30 x
example : tests check_ed58b16a7439_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第三十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ed58b16a7439_31 : Rule := ⟨"ed58b16a7439_31", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ed58b16a7439_31 (x : Evidence) :
    review check_ed58b16a7439_31 x = .follow ↔ supported check_ed58b16a7439_31 x :=
  supported_iff check_ed58b16a7439_31 x
example : tests check_ed58b16a7439_31 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0f3e22b9d0dd_32 : Rule := ⟨"0f3e22b9d0dd_32", .criminal, "构成犯罪的"⟩
theorem rule_0f3e22b9d0dd_32 (x : Evidence) :
    review check_0f3e22b9d0dd_32 x = .criminal ↔ supported check_0f3e22b9d0dd_32 x :=
  supported_iff check_0f3e22b9d0dd_32 x
example : tests check_0f3e22b9d0dd_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0f3e22b9d0dd_33 : Rule := ⟨"0f3e22b9d0dd_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0f3e22b9d0dd_33 (x : Evidence) :
    review check_0f3e22b9d0dd_33 x = .follow ↔ supported check_0f3e22b9d0dd_33 x :=
  supported_iff check_0f3e22b9d0dd_33 x
example : tests check_0f3e22b9d0dd_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d835a1b409e5_55 : Rule := ⟨"d835a1b409e5_55", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d835a1b409e5_55 (x : Evidence) :
    review check_d835a1b409e5_55 x = .follow ↔ supported check_d835a1b409e5_55 x :=
  supported_iff check_d835a1b409e5_55 x
example : tests check_d835a1b409e5_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72fe52c6eb0c_30 : Rule := ⟨"72fe52c6eb0c_30", .criminal, "构成犯罪的"⟩
theorem rule_72fe52c6eb0c_30 (x : Evidence) :
    review check_72fe52c6eb0c_30 x = .criminal ↔ supported check_72fe52c6eb0c_30 x :=
  supported_iff check_72fe52c6eb0c_30 x
example : tests check_72fe52c6eb0c_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72fe52c6eb0c_31 : Rule := ⟨"72fe52c6eb0c_31", .criminal, "构成犯罪的"⟩
theorem rule_72fe52c6eb0c_31 (x : Evidence) :
    review check_72fe52c6eb0c_31 x = .criminal ↔ supported check_72fe52c6eb0c_31 x :=
  supported_iff check_72fe52c6eb0c_31 x
example : tests check_72fe52c6eb0c_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7491f1d1ecf_28 : Rule := ⟨"b7491f1d1ecf_28", .criminal, "构成犯罪的"⟩
theorem rule_b7491f1d1ecf_28 (x : Evidence) :
    review check_b7491f1d1ecf_28 x = .criminal ↔ supported check_b7491f1d1ecf_28 x :=
  supported_iff check_b7491f1d1ecf_28 x
example : tests check_b7491f1d1ecf_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_91f45789c93e_22 : Rule := ⟨"91f45789c93e_22", .criminal, "构成犯罪的"⟩
theorem rule_91f45789c93e_22 (x : Evidence) :
    review check_91f45789c93e_22 x = .criminal ↔ supported check_91f45789c93e_22 x :=
  supported_iff check_91f45789c93e_22 x
example : tests check_91f45789c93e_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
原文节选
第二十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_91f45789c93e_23 : Rule := ⟨"91f45789c93e_23", .regulations, "违反本条例规定，法律、法规已有法律责任规定的"⟩
theorem rule_91f45789c93e_23 (x : Evidence) :
    review check_91f45789c93e_23 x = .follow ↔ supported check_91f45789c93e_23 x :=
  supported_iff check_91f45789c93e_23 x
example : tests check_91f45789c93e_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d80167cab51c_30 : Rule := ⟨"d80167cab51c_30", .criminal, "构成犯罪的"⟩
theorem rule_d80167cab51c_30 (x : Evidence) :
    review check_d80167cab51c_30 x = .criminal ↔ supported check_d80167cab51c_30 x :=
  supported_iff check_d80167cab51c_30 x
example : tests check_d80167cab51c_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04113739a785_33 : Rule := ⟨"04113739a785_33", .criminal, "构成犯罪的"⟩
theorem rule_04113739a785_33 (x : Evidence) :
    review check_04113739a785_33 x = .criminal ↔ supported check_04113739a785_33 x :=
  supported_iff check_04113739a785_33 x
example : tests check_04113739a785_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e2ec6d5a174b_24 : Rule := ⟨"e2ec6d5a174b_24", .criminal, "构成犯罪的"⟩
theorem rule_e2ec6d5a174b_24 (x : Evidence) :
    review check_e2ec6d5a174b_24 x = .criminal ↔ supported check_e2ec6d5a174b_24 x :=
  supported_iff check_e2ec6d5a174b_24 x
example : tests check_e2ec6d5a174b_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第二十五条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e2ec6d5a174b_25 : Rule := ⟨"e2ec6d5a174b_25", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_e2ec6d5a174b_25 (x : Evidence) :
    review check_e2ec6d5a174b_25 x = .follow ↔ supported check_e2ec6d5a174b_25 x :=
  supported_iff check_e2ec6d5a174b_25 x
example : tests check_e2ec6d5a174b_25 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
