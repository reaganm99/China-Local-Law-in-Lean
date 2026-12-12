import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_da5f5b2408cd_28 : Rule := ⟨"da5f5b2408cd_28", .criminal, "构成犯罪的"⟩
theorem rule_da5f5b2408cd_28 (x : Evidence) :
    review check_da5f5b2408cd_28 x = .criminal ↔ supported check_da5f5b2408cd_28 x :=
  supported_iff check_da5f5b2408cd_28 x
example : tests check_da5f5b2408cd_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3b9c2e28eaf3_33 : Rule := ⟨"3b9c2e28eaf3_33", .criminal, "构成犯罪的"⟩
theorem rule_3b9c2e28eaf3_33 (x : Evidence) :
    review check_3b9c2e28eaf3_33 x = .criminal ↔ supported check_3b9c2e28eaf3_33 x :=
  supported_iff check_3b9c2e28eaf3_33 x
example : tests check_3b9c2e28eaf3_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市农村消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_61f57272cf02_23 : Rule := ⟨"61f57272cf02_23", .criminal, "构成犯罪的"⟩
theorem rule_61f57272cf02_23 (x : Evidence) :
    review check_61f57272cf02_23 x = .criminal ↔ supported check_61f57272cf02_23 x :=
  supported_iff check_61f57272cf02_23 x
example : tests check_61f57272cf02_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8221f45b0d5c_29 : Rule := ⟨"8221f45b0d5c_29", .criminal, "构成犯罪的"⟩
theorem rule_8221f45b0d5c_29 (x : Evidence) :
    review check_8221f45b0d5c_29 x = .criminal ↔ supported check_8221f45b0d5c_29 x :=
  supported_iff check_8221f45b0d5c_29 x
example : tests check_8221f45b0d5c_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_381d4f5ef043_27 : Rule := ⟨"381d4f5ef043_27", .criminal, "构成犯罪的"⟩
theorem rule_381d4f5ef043_27 (x : Evidence) :
    review check_381d4f5ef043_27 x = .criminal ↔ supported check_381d4f5ef043_27 x :=
  supported_iff check_381d4f5ef043_27 x
example : tests check_381d4f5ef043_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48c968b262ab_40 : Rule := ⟨"48c968b262ab_40", .criminal, "构成犯罪的"⟩
theorem rule_48c968b262ab_40 (x : Evidence) :
    review check_48c968b262ab_40 x = .criminal ↔ supported check_48c968b262ab_40 x :=
  supported_iff check_48c968b262ab_40 x
example : tests check_48c968b262ab_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2c5ccbe066d_42 : Rule := ⟨"f2c5ccbe066d_42", .criminal, "构成犯罪的"⟩
theorem rule_f2c5ccbe066d_42 (x : Evidence) :
    review check_f2c5ccbe066d_42 x = .criminal ↔ supported check_f2c5ccbe066d_42 x :=
  supported_iff check_f2c5ccbe066d_42 x
example : tests check_f2c5ccbe066d_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f2c5ccbe066d_43 : Rule := ⟨"f2c5ccbe066d_43", .criminal, "构成犯罪的"⟩
theorem rule_f2c5ccbe066d_43 (x : Evidence) :
    review check_f2c5ccbe066d_43 x = .criminal ↔ supported check_f2c5ccbe066d_43 x :=
  supported_iff check_f2c5ccbe066d_43 x
example : tests check_f2c5ccbe066d_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_696130ab9e2d_31 : Rule := ⟨"696130ab9e2d_31", .criminal, "构成犯罪的"⟩
theorem rule_696130ab9e2d_31 (x : Evidence) :
    review check_696130ab9e2d_31 x = .criminal ↔ supported check_696130ab9e2d_31 x :=
  supported_iff check_696130ab9e2d_31 x
example : tests check_696130ab9e2d_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ed8869a1378_37 : Rule := ⟨"6ed8869a1378_37", .criminal, "构成犯罪的"⟩
theorem rule_6ed8869a1378_37 (x : Evidence) :
    review check_6ed8869a1378_37 x = .criminal ↔ supported check_6ed8869a1378_37 x :=
  supported_iff check_6ed8869a1378_37 x
example : tests check_6ed8869a1378_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ed8869a1378_38 : Rule := ⟨"6ed8869a1378_38", .criminal, "构成犯罪的"⟩
theorem rule_6ed8869a1378_38 (x : Evidence) :
    review check_6ed8869a1378_38 x = .criminal ↔ supported check_6ed8869a1378_38 x :=
  supported_iff check_6ed8869a1378_38 x
example : tests check_6ed8869a1378_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6ed8869a1378_39 : Rule := ⟨"6ed8869a1378_39", .criminal, "构成犯罪的"⟩
theorem rule_6ed8869a1378_39 (x : Evidence) :
    review check_6ed8869a1378_39 x = .criminal ↔ supported check_6ed8869a1378_39 x :=
  supported_iff check_6ed8869a1378_39 x
example : tests check_6ed8869a1378_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3abda6679910_17 : Rule := ⟨"3abda6679910_17", .criminal, "构成犯罪的"⟩
theorem rule_3abda6679910_17 (x : Evidence) :
    review check_3abda6679910_17 x = .criminal ↔ supported check_3abda6679910_17 x :=
  supported_iff check_3abda6679910_17 x
example : tests check_3abda6679910_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
