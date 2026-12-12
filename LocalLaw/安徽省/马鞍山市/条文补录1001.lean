import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_d7957285c5c0_19 : Rule := ⟨"d7957285c5c0_19", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_d7957285c5c0_19 (x : Evidence) :
    review check_d7957285c5c0_19 x = .follow ↔ supported check_d7957285c5c0_19 x :=
  supported_iff check_d7957285c5c0_19 x
example : tests check_d7957285c5c0_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7ec458a6a509_20 : Rule := ⟨"7ec458a6a509_20", .criminal, "构成犯罪的"⟩
theorem rule_7ec458a6a509_20 (x : Evidence) :
    review check_7ec458a6a509_20 x = .criminal ↔ supported check_7ec458a6a509_20 x :=
  supported_iff check_7ec458a6a509_20 x
example : tests check_7ec458a6a509_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市健康影响评估条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_7ec458a6a509_21 : Rule := ⟨"7ec458a6a509_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_7ec458a6a509_21 (x : Evidence) :
    review check_7ec458a6a509_21 x = .follow ↔ supported check_7ec458a6a509_21 x :=
  supported_iff check_7ec458a6a509_21 x
example : tests check_7ec458a6a509_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_816d71ce1a18_30 : Rule := ⟨"816d71ce1a18_30", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_816d71ce1a18_30 (x : Evidence) :
    review check_816d71ce1a18_30 x = .follow ↔ supported check_816d71ce1a18_30 x :=
  supported_iff check_816d71ce1a18_30 x
example : tests check_816d71ce1a18_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3c89a3d34a41_20 : Rule := ⟨"3c89a3d34a41_20", .criminal, "构成犯罪的"⟩
theorem rule_3c89a3d34a41_20 (x : Evidence) :
    review check_3c89a3d34a41_20 x = .criminal ↔ supported check_3c89a3d34a41_20 x :=
  supported_iff check_3c89a3d34a41_20 x
example : tests check_3c89a3d34a41_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_3c89a3d34a41_21 : Rule := ⟨"3c89a3d34a41_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_3c89a3d34a41_21 (x : Evidence) :
    review check_3c89a3d34a41_21 x = .follow ↔ supported check_3c89a3d34a41_21 x :=
  supported_iff check_3c89a3d34a41_21 x
example : tests check_3c89a3d34a41_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第四十三条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_7a374cbff06e_43 : Rule := ⟨"7a374cbff06e_43", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_7a374cbff06e_43 (x : Evidence) :
    review check_7a374cbff06e_43 x = .follow ↔ supported check_7a374cbff06e_43 x :=
  supported_iff check_7a374cbff06e_43 x
example : tests check_7a374cbff06e_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第三十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_ca0e308ea003_30 : Rule := ⟨"ca0e308ea003_30", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_ca0e308ea003_30 (x : Evidence) :
    review check_ca0e308ea003_30 x = .follow ↔ supported check_ca0e308ea003_30 x :=
  supported_iff check_ca0e308ea003_30 x
example : tests check_ca0e308ea003_30 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第十九条（节选）　违反本规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c77c1758e643_19 : Rule := ⟨"c77c1758e643_19", .regulations, "违反本规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c77c1758e643_19 (x : Evidence) :
    review check_c77c1758e643_19 x = .follow ↔ supported check_c77c1758e643_19 x :=
  supported_iff check_c77c1758e643_19 x
example : tests check_c77c1758e643_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bcfa7e90277
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_84c167969dd8_20 : Rule := ⟨"84c167969dd8_20", .criminal, "构成犯罪的"⟩
theorem rule_84c167969dd8_20 (x : Evidence) :
    review check_84c167969dd8_20 x = .criminal ↔ supported check_84c167969dd8_20 x :=
  supported_iff check_84c167969dd8_20 x
example : tests check_84c167969dd8_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第四十条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_4bf8addc7eae_40 : Rule := ⟨"4bf8addc7eae_40", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_4bf8addc7eae_40 (x : Evidence) :
    review check_4bf8addc7eae_40 x = .follow ↔ supported check_4bf8addc7eae_40 x :=
  supported_iff check_4bf8addc7eae_40 x
example : tests check_4bf8addc7eae_40 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第三十四条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_65c545c4f346_34 : Rule := ⟨"65c545c4f346_34", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_65c545c4f346_34 (x : Evidence) :
    review check_65c545c4f346_34 x = .follow ↔ supported check_65c545c4f346_34 x :=
  supported_iff check_65c545c4f346_34 x
example : tests check_65c545c4f346_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《马鞍山市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f5200616370c9
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_c13008f716c7_29 : Rule := ⟨"c13008f716c7_29", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c13008f716c7_29 (x : Evidence) :
    review check_c13008f716c7_29 x = .follow ↔ supported check_c13008f716c7_29 x :=
  supported_iff check_c13008f716c7_29 x
example : tests check_c13008f716c7_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
