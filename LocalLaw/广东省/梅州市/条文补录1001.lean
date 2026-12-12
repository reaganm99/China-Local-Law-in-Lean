import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d0b2a2cfba9_32 : Rule := ⟨"0d0b2a2cfba9_32", .criminal, "构成犯罪的"⟩
theorem rule_0d0b2a2cfba9_32 (x : Evidence) :
    review check_0d0b2a2cfba9_32 x = .criminal ↔ supported check_0d0b2a2cfba9_32 x :=
  supported_iff check_0d0b2a2cfba9_32 x
example : tests check_0d0b2a2cfba9_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca920355f6b8_44 : Rule := ⟨"ca920355f6b8_44", .criminal, "构成犯罪的"⟩
theorem rule_ca920355f6b8_44 (x : Evidence) :
    review check_ca920355f6b8_44 x = .criminal ↔ supported check_ca920355f6b8_44 x :=
  supported_iff check_ca920355f6b8_44 x
example : tests check_ca920355f6b8_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cf4c0f4f1741_33 : Rule := ⟨"cf4c0f4f1741_33", .criminal, "构成犯罪的"⟩
theorem rule_cf4c0f4f1741_33 (x : Evidence) :
    review check_cf4c0f4f1741_33 x = .criminal ↔ supported check_cf4c0f4f1741_33 x :=
  supported_iff check_cf4c0f4f1741_33 x
example : tests check_cf4c0f4f1741_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e4f9fb83b21e_57 : Rule := ⟨"e4f9fb83b21e_57", .criminal, "构成犯罪的"⟩
theorem rule_e4f9fb83b21e_57 (x : Evidence) :
    review check_e4f9fb83b21e_57 x = .criminal ↔ supported check_e4f9fb83b21e_57 x :=
  supported_iff check_e4f9fb83b21e_57 x
example : tests check_e4f9fb83b21e_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_45641bf89798_42 : Rule := ⟨"45641bf89798_42", .criminal, "构成犯罪的"⟩
theorem rule_45641bf89798_42 (x : Evidence) :
    review check_45641bf89798_42 x = .criminal ↔ supported check_45641bf89798_42 x :=
  supported_iff check_45641bf89798_42 x
example : tests check_45641bf89798_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_33f646c2e048_32 : Rule := ⟨"33f646c2e048_32", .criminal, "构成犯罪的"⟩
theorem rule_33f646c2e048_32 (x : Evidence) :
    review check_33f646c2e048_32 x = .criminal ↔ supported check_33f646c2e048_32 x :=
  supported_iff check_33f646c2e048_32 x
example : tests check_33f646c2e048_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市森林火源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01892e1b7cc1542b
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_5a80f99b64eb_27 : Rule := ⟨"5a80f99b64eb_27", .criminal, "构成犯罪的"⟩
theorem rule_5a80f99b64eb_27 (x : Evidence) :
    review check_5a80f99b64eb_27 x = .criminal ↔ supported check_5a80f99b64eb_27 x :=
  supported_iff check_5a80f99b64eb_27 x
example : tests check_5a80f99b64eb_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc5c40e35aa3_40 : Rule := ⟨"dc5c40e35aa3_40", .criminal, "构成犯罪的"⟩
theorem rule_dc5c40e35aa3_40 (x : Evidence) :
    review check_dc5c40e35aa3_40 x = .criminal ↔ supported check_dc5c40e35aa3_40 x :=
  supported_iff check_dc5c40e35aa3_40 x
example : tests check_dc5c40e35aa3_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc5c40e35aa3_41 : Rule := ⟨"dc5c40e35aa3_41", .criminal, "构成犯罪的"⟩
theorem rule_dc5c40e35aa3_41 (x : Evidence) :
    review check_dc5c40e35aa3_41 x = .criminal ↔ supported check_dc5c40e35aa3_41 x :=
  supported_iff check_dc5c40e35aa3_41 x
example : tests check_dc5c40e35aa3_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc5c40e35aa3_42 : Rule := ⟨"dc5c40e35aa3_42", .criminal, "构成犯罪的"⟩
theorem rule_dc5c40e35aa3_42 (x : Evidence) :
    review check_dc5c40e35aa3_42 x = .criminal ↔ supported check_dc5c40e35aa3_42 x :=
  supported_iff check_dc5c40e35aa3_42 x
example : tests check_dc5c40e35aa3_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
