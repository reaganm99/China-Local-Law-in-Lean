import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_95e45d76a4ab_37 : Rule := ⟨"95e45d76a4ab_37", .criminal, "构成犯罪的"⟩
theorem rule_95e45d76a4ab_37 (x : Evidence) :
    review check_95e45d76a4ab_37 x = .criminal ↔ supported check_95e45d76a4ab_37 x :=
  supported_iff check_95e45d76a4ab_37 x
example : tests check_95e45d76a4ab_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b4b68a579c9_40 : Rule := ⟨"1b4b68a579c9_40", .criminal, "构成犯罪的"⟩
theorem rule_1b4b68a579c9_40 (x : Evidence) :
    review check_1b4b68a579c9_40 x = .criminal ↔ supported check_1b4b68a579c9_40 x :=
  supported_iff check_1b4b68a579c9_40 x
example : tests check_1b4b68a579c9_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第三十条（节选）　违反本条例规定，构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7c72b167ed04_30 : Rule := ⟨"7c72b167ed04_30", .criminal, "违反本条例规定，构成犯罪的"⟩
theorem rule_7c72b167ed04_30 (x : Evidence) :
    review check_7c72b167ed04_30 x = .criminal ↔ supported check_7c72b167ed04_30 x :=
  supported_iff check_7c72b167ed04_30 x
example : tests check_7c72b167ed04_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d2c355d8f302_18 : Rule := ⟨"d2c355d8f302_18", .criminal, "构成犯罪的"⟩
theorem rule_d2c355d8f302_18 (x : Evidence) :
    review check_d2c355d8f302_18 x = .criminal ↔ supported check_d2c355d8f302_18 x :=
  supported_iff check_d2c355d8f302_18 x
example : tests check_d2c355d8f302_18 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_042c20f82110_25 : Rule := ⟨"042c20f82110_25", .criminal, "构成犯罪的"⟩
theorem rule_042c20f82110_25 (x : Evidence) :
    review check_042c20f82110_25 x = .criminal ↔ supported check_042c20f82110_25 x :=
  supported_iff check_042c20f82110_25 x
example : tests check_042c20f82110_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c542d4b2f023_19 : Rule := ⟨"c542d4b2f023_19", .criminal, "构成犯罪的"⟩
theorem rule_c542d4b2f023_19 (x : Evidence) :
    review check_c542d4b2f023_19 x = .criminal ↔ supported check_c542d4b2f023_19 x :=
  supported_iff check_c542d4b2f023_19 x
example : tests check_c542d4b2f023_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2fd8bc6eea64_20 : Rule := ⟨"2fd8bc6eea64_20", .criminal, "构成犯罪的"⟩
theorem rule_2fd8bc6eea64_20 (x : Evidence) :
    review check_2fd8bc6eea64_20 x = .criminal ↔ supported check_2fd8bc6eea64_20 x :=
  supported_iff check_2fd8bc6eea64_20 x
example : tests check_2fd8bc6eea64_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4dbe3a627dbe_11 : Rule := ⟨"4dbe3a627dbe_11", .criminal, "构成犯罪的"⟩
theorem rule_4dbe3a627dbe_11 (x : Evidence) :
    review check_4dbe3a627dbe_11 x = .criminal ↔ supported check_4dbe3a627dbe_11 x :=
  supported_iff check_4dbe3a627dbe_11 x
example : tests check_4dbe3a627dbe_11 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc323a212755_31 : Rule := ⟨"bc323a212755_31", .criminal, "构成犯罪的"⟩
theorem rule_bc323a212755_31 (x : Evidence) :
    review check_bc323a212755_31 x = .criminal ↔ supported check_bc323a212755_31 x :=
  supported_iff check_bc323a212755_31 x
example : tests check_bc323a212755_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_bc323a212755_32 : Rule := ⟨"bc323a212755_32", .criminal, "构成犯罪的"⟩
theorem rule_bc323a212755_32 (x : Evidence) :
    review check_bc323a212755_32 x = .criminal ↔ supported check_bc323a212755_32 x :=
  supported_iff check_bc323a212755_32 x
example : tests check_bc323a212755_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a37af1cb31b6_28 : Rule := ⟨"a37af1cb31b6_28", .criminal, "构成犯罪的"⟩
theorem rule_a37af1cb31b6_28 (x : Evidence) :
    review check_a37af1cb31b6_28 x = .criminal ↔ supported check_a37af1cb31b6_28 x :=
  supported_iff check_a37af1cb31b6_28 x
example : tests check_a37af1cb31b6_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a37af1cb31b6_30 : Rule := ⟨"a37af1cb31b6_30", .criminal, "构成犯罪的"⟩
theorem rule_a37af1cb31b6_30 (x : Evidence) :
    review check_a37af1cb31b6_30 x = .criminal ↔ supported check_a37af1cb31b6_30 x :=
  supported_iff check_a37af1cb31b6_30 x
example : tests check_a37af1cb31b6_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d69535dbb2d1_39 : Rule := ⟨"d69535dbb2d1_39", .criminal, "构成犯罪的"⟩
theorem rule_d69535dbb2d1_39 (x : Evidence) :
    review check_d69535dbb2d1_39 x = .criminal ↔ supported check_d69535dbb2d1_39 x :=
  supported_iff check_d69535dbb2d1_39 x
example : tests check_d69535dbb2d1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_521d6bdf6a3e_20 : Rule := ⟨"521d6bdf6a3e_20", .criminal, "构成犯罪的"⟩
theorem rule_521d6bdf6a3e_20 (x : Evidence) :
    review check_521d6bdf6a3e_20 x = .criminal ↔ supported check_521d6bdf6a3e_20 x :=
  supported_iff check_521d6bdf6a3e_20 x
example : tests check_521d6bdf6a3e_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b355d76a1156
原文节选
第十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_847742aa417b_16 : Rule := ⟨"847742aa417b_16", .criminal, "构成犯罪的"⟩
theorem rule_847742aa417b_16 (x : Evidence) :
    review check_847742aa417b_16 x = .criminal ↔ supported check_847742aa417b_16 x :=
  supported_iff check_847742aa417b_16 x
example : tests check_847742aa417b_16 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5aec7c0eed10_40 : Rule := ⟨"5aec7c0eed10_40", .criminal, "构成犯罪的"⟩
theorem rule_5aec7c0eed10_40 (x : Evidence) :
    review check_5aec7c0eed10_40 x = .criminal ↔ supported check_5aec7c0eed10_40 x :=
  supported_iff check_5aec7c0eed10_40 x
example : tests check_5aec7c0eed10_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97fb5d52596e_26 : Rule := ⟨"97fb5d52596e_26", .criminal, "构成犯罪的"⟩
theorem rule_97fb5d52596e_26 (x : Evidence) :
    review check_97fb5d52596e_26 x = .criminal ↔ supported check_97fb5d52596e_26 x :=
  supported_iff check_97fb5d52596e_26 x
example : tests check_97fb5d52596e_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_807655db570e_21 : Rule := ⟨"807655db570e_21", .criminal, "构成犯罪的"⟩
theorem rule_807655db570e_21 (x : Evidence) :
    review check_807655db570e_21 x = .criminal ↔ supported check_807655db570e_21 x :=
  supported_iff check_807655db570e_21 x
example : tests check_807655db570e_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
