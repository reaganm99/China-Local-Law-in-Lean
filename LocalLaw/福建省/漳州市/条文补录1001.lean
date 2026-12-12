import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee2e672cd247_30 : Rule := ⟨"ee2e672cd247_30", .criminal, "构成犯罪的"⟩
theorem rule_ee2e672cd247_30 (x : Evidence) :
    review check_ee2e672cd247_30 x = .criminal ↔ supported check_ee2e672cd247_30 x :=
  supported_iff check_ee2e672cd247_30 x
example : tests check_ee2e672cd247_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第二十四条（节选）　违反本办法规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_14f6752e9731_24 : Rule := ⟨"14f6752e9731_24", .regulations, "违反本办法规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_14f6752e9731_24 (x : Evidence) :
    review check_14f6752e9731_24 x = .follow ↔ supported check_14f6752e9731_24 x :=
  supported_iff check_14f6752e9731_24 x
example : tests check_14f6752e9731_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_14f6752e9731_25 : Rule := ⟨"14f6752e9731_25", .criminal, "构成犯罪的"⟩
theorem rule_14f6752e9731_25 (x : Evidence) :
    review check_14f6752e9731_25 x = .criminal ↔ supported check_14f6752e9731_25 x :=
  supported_iff check_14f6752e9731_25 x
example : tests check_14f6752e9731_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市城市公共停车管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5910835306f
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9d8a6119fcd8_18 : Rule := ⟨"9d8a6119fcd8_18", .criminal, "构成犯罪的"⟩
theorem rule_9d8a6119fcd8_18 (x : Evidence) :
    review check_9d8a6119fcd8_18 x = .criminal ↔ supported check_9d8a6119fcd8_18 x :=
  supported_iff check_9d8a6119fcd8_18 x
example : tests check_9d8a6119fcd8_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f69eb893d04a_23 : Rule := ⟨"f69eb893d04a_23", .criminal, "构成犯罪的"⟩
theorem rule_f69eb893d04a_23 (x : Evidence) :
    review check_f69eb893d04a_23 x = .criminal ↔ supported check_f69eb893d04a_23 x :=
  supported_iff check_f69eb893d04a_23 x
example : tests check_f69eb893d04a_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f76b7a09ac8_21 : Rule := ⟨"9f76b7a09ac8_21", .criminal, "构成犯罪的"⟩
theorem rule_9f76b7a09ac8_21 (x : Evidence) :
    review check_9f76b7a09ac8_21 x = .criminal ↔ supported check_9f76b7a09ac8_21 x :=
  supported_iff check_9f76b7a09ac8_21 x
example : tests check_9f76b7a09ac8_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9f76b7a09ac8_22 : Rule := ⟨"9f76b7a09ac8_22", .criminal, "构成犯罪的"⟩
theorem rule_9f76b7a09ac8_22 (x : Evidence) :
    review check_9f76b7a09ac8_22 x = .criminal ↔ supported check_9f76b7a09ac8_22 x :=
  supported_iff check_9f76b7a09ac8_22 x
example : tests check_9f76b7a09ac8_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06ea1a0f2454_35 : Rule := ⟨"06ea1a0f2454_35", .criminal, "构成犯罪的"⟩
theorem rule_06ea1a0f2454_35 (x : Evidence) :
    review check_06ea1a0f2454_35 x = .criminal ↔ supported check_06ea1a0f2454_35 x :=
  supported_iff check_06ea1a0f2454_35 x
example : tests check_06ea1a0f2454_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5385b59c8073_36 : Rule := ⟨"5385b59c8073_36", .criminal, "构成犯罪的"⟩
theorem rule_5385b59c8073_36 (x : Evidence) :
    review check_5385b59c8073_36 x = .criminal ↔ supported check_5385b59c8073_36 x :=
  supported_iff check_5385b59c8073_36 x
example : tests check_5385b59c8073_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_04c9c217521d_19 : Rule := ⟨"04c9c217521d_19", .criminal, "构成犯罪的"⟩
theorem rule_04c9c217521d_19 (x : Evidence) :
    review check_04c9c217521d_19 x = .criminal ↔ supported check_04c9c217521d_19 x :=
  supported_iff check_04c9c217521d_19 x
example : tests check_04c9c217521d_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d9b4be4ef8e4_25 : Rule := ⟨"d9b4be4ef8e4_25", .criminal, "构成犯罪的"⟩
theorem rule_d9b4be4ef8e4_25 (x : Evidence) :
    review check_d9b4be4ef8e4_25 x = .criminal ↔ supported check_d9b4be4ef8e4_25 x :=
  supported_iff check_d9b4be4ef8e4_25 x
example : tests check_d9b4be4ef8e4_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_643663e2c9d1_28 : Rule := ⟨"643663e2c9d1_28", .criminal, "构成犯罪的"⟩
theorem rule_643663e2c9d1_28 (x : Evidence) :
    review check_643663e2c9d1_28 x = .criminal ↔ supported check_643663e2c9d1_28 x :=
  supported_iff check_643663e2c9d1_28 x
example : tests check_643663e2c9d1_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbaa54626751_34 : Rule := ⟨"cbaa54626751_34", .criminal, "构成犯罪的"⟩
theorem rule_cbaa54626751_34 (x : Evidence) :
    review check_cbaa54626751_34 x = .criminal ↔ supported check_cbaa54626751_34 x :=
  supported_iff check_cbaa54626751_34 x
example : tests check_cbaa54626751_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cbaa54626751_35 : Rule := ⟨"cbaa54626751_35", .criminal, "构成犯罪的"⟩
theorem rule_cbaa54626751_35 (x : Evidence) :
    review check_cbaa54626751_35 x = .criminal ↔ supported check_cbaa54626751_35 x :=
  supported_iff check_cbaa54626751_35 x
example : tests check_cbaa54626751_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
