import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdace2a45291_47 : Rule := ⟨"fdace2a45291_47", .criminal, "构成犯罪的"⟩
theorem rule_fdace2a45291_47 (x : Evidence) :
    review check_fdace2a45291_47 x = .criminal ↔ supported check_fdace2a45291_47 x :=
  supported_iff check_fdace2a45291_47 x
example : tests check_fdace2a45291_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d65569935e14_37 : Rule := ⟨"d65569935e14_37", .criminal, "构成犯罪的"⟩
theorem rule_d65569935e14_37 (x : Evidence) :
    review check_d65569935e14_37 x = .criminal ↔ supported check_d65569935e14_37 x :=
  supported_iff check_d65569935e14_37 x
example : tests check_d65569935e14_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_222aa06450e5_39 : Rule := ⟨"222aa06450e5_39", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_222aa06450e5_39 (x : Evidence) :
    review check_222aa06450e5_39 x = .follow ↔ supported check_222aa06450e5_39 x :=
  supported_iff check_222aa06450e5_39 x
example : tests check_222aa06450e5_39 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_222aa06450e5_46 : Rule := ⟨"222aa06450e5_46", .criminal, "构成犯罪的"⟩
theorem rule_222aa06450e5_46 (x : Evidence) :
    review check_222aa06450e5_46 x = .criminal ↔ supported check_222aa06450e5_46 x :=
  supported_iff check_222aa06450e5_46 x
example : tests check_222aa06450e5_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_d585e90fe0a9_38 : Rule := ⟨"d585e90fe0a9_38", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_d585e90fe0a9_38 (x : Evidence) :
    review check_d585e90fe0a9_38 x = .follow ↔ supported check_d585e90fe0a9_38 x :=
  supported_iff check_d585e90fe0a9_38 x
example : tests check_d585e90fe0a9_38 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d585e90fe0a9_41 : Rule := ⟨"d585e90fe0a9_41", .criminal, "构成犯罪的"⟩
theorem rule_d585e90fe0a9_41 (x : Evidence) :
    review check_d585e90fe0a9_41 x = .criminal ↔ supported check_d585e90fe0a9_41 x :=
  supported_iff check_d585e90fe0a9_41 x
example : tests check_d585e90fe0a9_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_9c5f62fb3172_36 : Rule := ⟨"9c5f62fb3172_36", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_9c5f62fb3172_36 (x : Evidence) :
    review check_9c5f62fb3172_36 x = .follow ↔ supported check_9c5f62fb3172_36 x :=
  supported_iff check_9c5f62fb3172_36 x
example : tests check_9c5f62fb3172_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_9c5f62fb3172_41 : Rule := ⟨"9c5f62fb3172_41", .criminal, "构成犯罪的"⟩
theorem rule_9c5f62fb3172_41 (x : Evidence) :
    review check_9c5f62fb3172_41 x = .criminal ↔ supported check_9c5f62fb3172_41 x :=
  supported_iff check_9c5f62fb3172_41 x
example : tests check_9c5f62fb3172_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_025ff1eca78b_36 : Rule := ⟨"025ff1eca78b_36", .criminal, "构成犯罪的"⟩
theorem rule_025ff1eca78b_36 (x : Evidence) :
    review check_025ff1eca78b_36 x = .criminal ↔ supported check_025ff1eca78b_36 x :=
  supported_iff check_025ff1eca78b_36 x
example : tests check_025ff1eca78b_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_bf13622f74fc_33 : Rule := ⟨"bf13622f74fc_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_bf13622f74fc_33 (x : Evidence) :
    review check_bf13622f74fc_33 x = .follow ↔ supported check_bf13622f74fc_33 x :=
  supported_iff check_bf13622f74fc_33 x
example : tests check_bf13622f74fc_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_31f37b2dcf2a_33 : Rule := ⟨"31f37b2dcf2a_33", .criminal, "构成犯罪的"⟩
theorem rule_31f37b2dcf2a_33 (x : Evidence) :
    review check_31f37b2dcf2a_33 x = .criminal ↔ supported check_31f37b2dcf2a_33 x :=
  supported_iff check_31f37b2dcf2a_33 x
example : tests check_31f37b2dcf2a_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第三十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_31f37b2dcf2a_34 : Rule := ⟨"31f37b2dcf2a_34", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_31f37b2dcf2a_34 (x : Evidence) :
    review check_31f37b2dcf2a_34 x = .follow ↔ supported check_31f37b2dcf2a_34 x :=
  supported_iff check_31f37b2dcf2a_34 x
example : tests check_31f37b2dcf2a_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c89daa6b24a1_45 : Rule := ⟨"c89daa6b24a1_45", .criminal, "构成犯罪的"⟩
theorem rule_c89daa6b24a1_45 (x : Evidence) :
    review check_c89daa6b24a1_45 x = .criminal ↔ supported check_c89daa6b24a1_45 x :=
  supported_iff check_c89daa6b24a1_45 x
example : tests check_c89daa6b24a1_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5f2e532f03ce_28 : Rule := ⟨"5f2e532f03ce_28", .criminal, "构成犯罪的"⟩
theorem rule_5f2e532f03ce_28 (x : Evidence) :
    review check_5f2e532f03ce_28 x = .criminal ↔ supported check_5f2e532f03ce_28 x :=
  supported_iff check_5f2e532f03ce_28 x
example : tests check_5f2e532f03ce_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_5f2e532f03ce_29 : Rule := ⟨"5f2e532f03ce_29", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_5f2e532f03ce_29 (x : Evidence) :
    review check_5f2e532f03ce_29 x = .follow ↔ supported check_5f2e532f03ce_29 x :=
  supported_iff check_5f2e532f03ce_29 x
example : tests check_5f2e532f03ce_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa2ed1f8c149_28 : Rule := ⟨"fa2ed1f8c149_28", .criminal, "构成犯罪的"⟩
theorem rule_fa2ed1f8c149_28 (x : Evidence) :
    review check_fa2ed1f8c149_28 x = .criminal ↔ supported check_fa2ed1f8c149_28 x :=
  supported_iff check_fa2ed1f8c149_28 x
example : tests check_fa2ed1f8c149_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fa2ed1f8c149_33 : Rule := ⟨"fa2ed1f8c149_33", .criminal, "构成犯罪的"⟩
theorem rule_fa2ed1f8c149_33 (x : Evidence) :
    review check_fa2ed1f8c149_33 x = .criminal ↔ supported check_fa2ed1f8c149_33 x :=
  supported_iff check_fa2ed1f8c149_33 x
example : tests check_fa2ed1f8c149_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f8defeea56dd_48 : Rule := ⟨"f8defeea56dd_48", .criminal, "构成犯罪的"⟩
theorem rule_f8defeea56dd_48 (x : Evidence) :
    review check_f8defeea56dd_48 x = .criminal ↔ supported check_f8defeea56dd_48 x :=
  supported_iff check_f8defeea56dd_48 x
example : tests check_f8defeea56dd_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_572b128e372c_22 : Rule := ⟨"572b128e372c_22", .criminal, "构成犯罪的"⟩
theorem rule_572b128e372c_22 (x : Evidence) :
    review check_572b128e372c_22 x = .criminal ↔ supported check_572b128e372c_22 x :=
  supported_iff check_572b128e372c_22 x
example : tests check_572b128e372c_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f66a9407ccef_47 : Rule := ⟨"f66a9407ccef_47", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f66a9407ccef_47 (x : Evidence) :
    review check_f66a9407ccef_47 x = .follow ↔ supported check_f66a9407ccef_47 x :=
  supported_iff check_f66a9407ccef_47 x
example : tests check_f66a9407ccef_47 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f66a9407ccef_49 : Rule := ⟨"f66a9407ccef_49", .criminal, "构成犯罪的"⟩
theorem rule_f66a9407ccef_49 (x : Evidence) :
    review check_f66a9407ccef_49 x = .criminal ↔ supported check_f66a9407ccef_49 x :=
  supported_iff check_f66a9407ccef_49 x
example : tests check_f66a9407ccef_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
