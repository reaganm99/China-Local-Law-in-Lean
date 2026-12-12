import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《防城港市京族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe2dc86d5d8f
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_f631fac10cb9_23 : Rule := ⟨"f631fac10cb9_23", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_f631fac10cb9_23 (x : Evidence) :
    review check_f631fac10cb9_23 x = .follow ↔ supported check_f631fac10cb9_23 x :=
  supported_iff check_f631fac10cb9_23 x
example : tests check_f631fac10cb9_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95a4e6def065_13 : Rule := ⟨"95a4e6def065_13", .criminal, "构成犯罪的"⟩
theorem rule_95a4e6def065_13 (x : Evidence) :
    review check_95a4e6def065_13 x = .criminal ↔ supported check_95a4e6def065_13 x :=
  supported_iff check_95a4e6def065_13 x
example : tests check_95a4e6def065_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市人民代表大会常务委员会关于查处非法开采海砂的规定》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b080bdbb82967
原文节选
第十四条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_95a4e6def065_14 : Rule := ⟨"95a4e6def065_14", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_95a4e6def065_14 (x : Evidence) :
    review check_95a4e6def065_14 x = .follow ↔ supported check_95a4e6def065_14 x :=
  supported_iff check_95a4e6def065_14 x
example : tests check_95a4e6def065_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3ef4a50c3a1c_47 : Rule := ⟨"3ef4a50c3a1c_47", .criminal, "构成犯罪的"⟩
theorem rule_3ef4a50c3a1c_47 (x : Evidence) :
    review check_3ef4a50c3a1c_47 x = .criminal ↔ supported check_3ef4a50c3a1c_47 x :=
  supported_iff check_3ef4a50c3a1c_47 x
example : tests check_3ef4a50c3a1c_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第二十三条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e51e5c80cafb_23 : Rule := ⟨"e51e5c80cafb_23", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e51e5c80cafb_23 (x : Evidence) :
    review check_e51e5c80cafb_23 x = .follow ↔ supported check_e51e5c80cafb_23 x :=
  supported_iff check_e51e5c80cafb_23 x
example : tests check_e51e5c80cafb_23 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第二十七条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_46ffe9ea3ee1_27 : Rule := ⟨"46ffe9ea3ee1_27", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_46ffe9ea3ee1_27 (x : Evidence) :
    review check_46ffe9ea3ee1_27 x = .follow ↔ supported check_46ffe9ea3ee1_27 x :=
  supported_iff check_46ffe9ea3ee1_27 x
example : tests check_46ffe9ea3ee1_27 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842c645aeb0086
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_46ffe9ea3ee1_32 : Rule := ⟨"46ffe9ea3ee1_32", .criminal, "构成犯罪的"⟩
theorem rule_46ffe9ea3ee1_32 (x : Evidence) :
    review check_46ffe9ea3ee1_32 x = .criminal ↔ supported check_46ffe9ea3ee1_32 x :=
  supported_iff check_46ffe9ea3ee1_32 x
example : tests check_46ffe9ea3ee1_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a9b0e414b76
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_4ea739918036_41 : Rule := ⟨"4ea739918036_41", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_4ea739918036_41 (x : Evidence) :
    review check_4ea739918036_41 x = .follow ↔ supported check_4ea739918036_41 x :=
  supported_iff check_4ea739918036_41 x
example : tests check_4ea739918036_41 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f8d94e1e72
原文节选
第三十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_896600d8b3fc_32 : Rule := ⟨"896600d8b3fc_32", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_896600d8b3fc_32 (x : Evidence) :
    review check_896600d8b3fc_32 x = .follow ↔ supported check_896600d8b3fc_32 x :=
  supported_iff check_896600d8b3fc_32 x
example : tests check_896600d8b3fc_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_834900aadf97_33 : Rule := ⟨"834900aadf97_33", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_834900aadf97_33 (x : Evidence) :
    review check_834900aadf97_33 x = .follow ↔ supported check_834900aadf97_33 x :=
  supported_iff check_834900aadf97_33 x
example : tests check_834900aadf97_33 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_834900aadf97_37 : Rule := ⟨"834900aadf97_37", .criminal, "构成犯罪的"⟩
theorem rule_834900aadf97_37 (x : Evidence) :
    review check_834900aadf97_37 x = .criminal ↔ supported check_834900aadf97_37 x :=
  supported_iff check_834900aadf97_37 x
example : tests check_834900aadf97_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市海域污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a254bfeb05ddf
原文节选
第十四条（节选）　违反本规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_0afc9aad1b2a_14 : Rule := ⟨"0afc9aad1b2a_14", .regulations, "违反本规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_0afc9aad1b2a_14 (x : Evidence) :
    review check_0afc9aad1b2a_14 x = .follow ↔ supported check_0afc9aad1b2a_14 x :=
  supported_iff check_0afc9aad1b2a_14 x
example : tests check_0afc9aad1b2a_14 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dde4cba85065_38 : Rule := ⟨"dde4cba85065_38", .criminal, "构成犯罪的"⟩
theorem rule_dde4cba85065_38 (x : Evidence) :
    review check_dde4cba85065_38 x = .criminal ↔ supported check_dde4cba85065_38 x :=
  supported_iff check_dde4cba85065_38 x
example : tests check_dde4cba85065_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
