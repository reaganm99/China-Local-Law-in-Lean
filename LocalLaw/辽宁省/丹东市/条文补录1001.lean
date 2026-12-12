import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第七十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_76b65bc62918_70 : Rule := ⟨"76b65bc62918_70", .criminal, "构成犯罪的"⟩
theorem rule_76b65bc62918_70 (x : Evidence) :
    review check_76b65bc62918_70 x = .criminal ↔ supported check_76b65bc62918_70 x :=
  supported_iff check_76b65bc62918_70 x
example : tests check_76b65bc62918_70 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第七十一条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_76b65bc62918_71 : Rule := ⟨"76b65bc62918_71", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_76b65bc62918_71 (x : Evidence) :
    review check_76b65bc62918_71 x = .follow ↔ supported check_76b65bc62918_71 x :=
  supported_iff check_76b65bc62918_71 x
example : tests check_76b65bc62918_71 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_afed4ad3c930_50 : Rule := ⟨"afed4ad3c930_50", .criminal, "构成犯罪的"⟩
theorem rule_afed4ad3c930_50 (x : Evidence) :
    review check_afed4ad3c930_50 x = .criminal ↔ supported check_afed4ad3c930_50 x :=
  supported_iff check_afed4ad3c930_50 x
example : tests check_afed4ad3c930_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第五十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_428261599381_50 : Rule := ⟨"428261599381_50", .criminal, "构成犯罪的"⟩
theorem rule_428261599381_50 (x : Evidence) :
    review check_428261599381_50 x = .criminal ↔ supported check_428261599381_50 x :=
  supported_iff check_428261599381_50 x
example : tests check_428261599381_50 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第二十九条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_29cafb5215a4_29 : Rule := ⟨"29cafb5215a4_29", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_29cafb5215a4_29 (x : Evidence) :
    review check_29cafb5215a4_29 x = .follow ↔ supported check_29cafb5215a4_29 x :=
  supported_iff check_29cafb5215a4_29 x
example : tests check_29cafb5215a4_29 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第五十条（节选）　违反本条例规定的其他行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_094012389146_50 : Rule := ⟨"094012389146_50", .regulations, "违反本条例规定的其他行为，法律、法规已有处罚规定的"⟩
theorem rule_094012389146_50 (x : Evidence) :
    review check_094012389146_50 x = .follow ↔ supported check_094012389146_50 x :=
  supported_iff check_094012389146_50 x
example : tests check_094012389146_50 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b7136f5f1f43_40 : Rule := ⟨"b7136f5f1f43_40", .criminal, "构成犯罪的"⟩
theorem rule_b7136f5f1f43_40 (x : Evidence) :
    review check_b7136f5f1f43_40 x = .criminal ↔ supported check_b7136f5f1f43_40 x :=
  supported_iff check_b7136f5f1f43_40 x
example : tests check_b7136f5f1f43_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第四十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_b7136f5f1f43_44 : Rule := ⟨"b7136f5f1f43_44", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_b7136f5f1f43_44 (x : Evidence) :
    review check_b7136f5f1f43_44 x = .follow ↔ supported check_b7136f5f1f43_44 x :=
  supported_iff check_b7136f5f1f43_44 x
example : tests check_b7136f5f1f43_44 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_402e035083e1_23 : Rule := ⟨"402e035083e1_23", .criminal, "构成犯罪的"⟩
theorem rule_402e035083e1_23 (x : Evidence) :
    review check_402e035083e1_23 x = .criminal ↔ supported check_402e035083e1_23 x :=
  supported_iff check_402e035083e1_23 x
example : tests check_402e035083e1_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
