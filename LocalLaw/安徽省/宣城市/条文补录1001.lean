import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9ff96859dd0_31 : Rule := ⟨"e9ff96859dd0_31", .criminal, "构成犯罪的"⟩
theorem rule_e9ff96859dd0_31 (x : Evidence) :
    review check_e9ff96859dd0_31 x = .criminal ↔ supported check_e9ff96859dd0_31 x :=
  supported_iff check_e9ff96859dd0_31 x
example : tests check_e9ff96859dd0_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dab41733de86_62 : Rule := ⟨"dab41733de86_62", .criminal, "构成犯罪的"⟩
theorem rule_dab41733de86_62 (x : Evidence) :
    review check_dab41733de86_62 x = .criminal ↔ supported check_dab41733de86_62 x :=
  supported_iff check_dab41733de86_62 x
example : tests check_dab41733de86_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_0785eb40962d_21 : Rule := ⟨"0785eb40962d_21", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_0785eb40962d_21 (x : Evidence) :
    review check_0785eb40962d_21 x = .follow ↔ supported check_0785eb40962d_21 x :=
  supported_iff check_0785eb40962d_21 x
example : tests check_0785eb40962d_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第六十六条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_48202f8019e7_66 : Rule := ⟨"48202f8019e7_66", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_48202f8019e7_66 (x : Evidence) :
    review check_48202f8019e7_66 x = .follow ↔ supported check_48202f8019e7_66 x :=
  supported_iff check_48202f8019e7_66 x
example : tests check_48202f8019e7_66 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十九条（节选）　违反本条例规定，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_045075261cb0_29 : Rule := ⟨"045075261cb0_29", .regulations, "违反本条例规定，法律、法规已有处罚规定的"⟩
theorem rule_045075261cb0_29 (x : Evidence) :
    review check_045075261cb0_29 x = .follow ↔ supported check_045075261cb0_29 x :=
  supported_iff check_045075261cb0_29 x
example : tests check_045075261cb0_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee2f43aacf4d_44 : Rule := ⟨"ee2f43aacf4d_44", .criminal, "构成犯罪的"⟩
theorem rule_ee2f43aacf4d_44 (x : Evidence) :
    review check_ee2f43aacf4d_44 x = .criminal ↔ supported check_ee2f43aacf4d_44 x :=
  supported_iff check_ee2f43aacf4d_44 x
example : tests check_ee2f43aacf4d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第二十一条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ceaa559ef4f6_21 : Rule := ⟨"ceaa559ef4f6_21", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_ceaa559ef4f6_21 (x : Evidence) :
    review check_ceaa559ef4f6_21 x = .follow ↔ supported check_ceaa559ef4f6_21 x :=
  supported_iff check_ceaa559ef4f6_21 x
example : tests check_ceaa559ef4f6_21 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93
原文节选
第十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_28623019e2ca_18 : Rule := ⟨"28623019e2ca_18", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_28623019e2ca_18 (x : Evidence) :
    review check_28623019e2ca_18 x = .follow ↔ supported check_28623019e2ca_18 x :=
  supported_iff check_28623019e2ca_18 x
example : tests check_28623019e2ca_18 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0ce4f9a2b610_31 : Rule := ⟨"0ce4f9a2b610_31", .criminal, "构成犯罪的"⟩
theorem rule_0ce4f9a2b610_31 (x : Evidence) :
    review check_0ce4f9a2b610_31 x = .criminal ↔ supported check_0ce4f9a2b610_31 x :=
  supported_iff check_0ce4f9a2b610_31 x
example : tests check_0ce4f9a2b610_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_408092141103_44 : Rule := ⟨"408092141103_44", .criminal, "构成犯罪的"⟩
theorem rule_408092141103_44 (x : Evidence) :
    review check_408092141103_44 x = .criminal ↔ supported check_408092141103_44 x :=
  supported_iff check_408092141103_44 x
example : tests check_408092141103_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
