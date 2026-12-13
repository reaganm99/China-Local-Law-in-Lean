import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0725ff15442c_40 : Rule := ⟨"0725ff15442c_40", .criminal, "构成犯罪的"⟩
theorem rule_0725ff15442c_40 (x : Evidence) :
    review check_0725ff15442c_40 x = .criminal ↔ supported check_0725ff15442c_40 x :=
  supported_iff check_0725ff15442c_40 x
example : tests check_0725ff15442c_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0725ff15442c_41 : Rule := ⟨"0725ff15442c_41", .criminal, "构成犯罪的"⟩
theorem rule_0725ff15442c_41 (x : Evidence) :
    review check_0725ff15442c_41 x = .criminal ↔ supported check_0725ff15442c_41 x :=
  supported_iff check_0725ff15442c_41 x
example : tests check_0725ff15442c_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0725ff15442c_42 : Rule := ⟨"0725ff15442c_42", .criminal, "构成犯罪的"⟩
theorem rule_0725ff15442c_42 (x : Evidence) :
    review check_0725ff15442c_42 x = .criminal ↔ supported check_0725ff15442c_42 x :=
  supported_iff check_0725ff15442c_42 x
example : tests check_0725ff15442c_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0725ff15442c_43 : Rule := ⟨"0725ff15442c_43", .criminal, "构成犯罪的"⟩
theorem rule_0725ff15442c_43 (x : Evidence) :
    review check_0725ff15442c_43 x = .criminal ↔ supported check_0725ff15442c_43 x :=
  supported_iff check_0725ff15442c_43 x
example : tests check_0725ff15442c_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0725ff15442c_44 : Rule := ⟨"0725ff15442c_44", .criminal, "构成犯罪的"⟩
theorem rule_0725ff15442c_44 (x : Evidence) :
    review check_0725ff15442c_44 x = .criminal ↔ supported check_0725ff15442c_44 x :=
  supported_iff check_0725ff15442c_44 x
example : tests check_0725ff15442c_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a16650eed021d4
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4857007dc93b_38 : Rule := ⟨"4857007dc93b_38", .criminal, "构成犯罪的"⟩
theorem rule_4857007dc93b_38 (x : Evidence) :
    review check_4857007dc93b_38 x = .criminal ↔ supported check_4857007dc93b_38 x :=
  supported_iff check_4857007dc93b_38 x
example : tests check_4857007dc93b_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14fe2216294
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad12079c27ff_21 : Rule := ⟨"ad12079c27ff_21", .criminal, "构成犯罪的"⟩
theorem rule_ad12079c27ff_21 (x : Evidence) :
    review check_ad12079c27ff_21 x = .criminal ↔ supported check_ad12079c27ff_21 x :=
  supported_iff check_ad12079c27ff_21 x
example : tests check_ad12079c27ff_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_64d571494e35_42 : Rule := ⟨"64d571494e35_42", .criminal, "构成犯罪的"⟩
theorem rule_64d571494e35_42 (x : Evidence) :
    review check_64d571494e35_42 x = .criminal ↔ supported check_64d571494e35_42 x :=
  supported_iff check_64d571494e35_42 x
example : tests check_64d571494e35_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_a3235f4120e7_29 : Rule := ⟨"a3235f4120e7_29", .criminal, "构成犯罪的"⟩
theorem rule_a3235f4120e7_29 (x : Evidence) :
    review check_a3235f4120e7_29 x = .criminal ↔ supported check_a3235f4120e7_29 x :=
  supported_iff check_a3235f4120e7_29 x
example : tests check_a3235f4120e7_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f0b12360e673_33 : Rule := ⟨"f0b12360e673_33", .criminal, "构成犯罪的"⟩
theorem rule_f0b12360e673_33 (x : Evidence) :
    review check_f0b12360e673_33 x = .criminal ↔ supported check_f0b12360e673_33 x :=
  supported_iff check_f0b12360e673_33 x
example : tests check_f0b12360e673_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
