import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ae5f29ab3957_21 : Rule := ⟨"ae5f29ab3957_21", .criminal, "构成犯罪的"⟩
theorem rule_ae5f29ab3957_21 (x : Evidence) :
    review check_ae5f29ab3957_21 x = .criminal ↔ supported check_ae5f29ab3957_21 x :=
  supported_iff check_ae5f29ab3957_21 x
example : tests check_ae5f29ab3957_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_830dcdfbbb1d_40 : Rule := ⟨"830dcdfbbb1d_40", .criminal, "构成犯罪的"⟩
theorem rule_830dcdfbbb1d_40 (x : Evidence) :
    review check_830dcdfbbb1d_40 x = .criminal ↔ supported check_830dcdfbbb1d_40 x :=
  supported_iff check_830dcdfbbb1d_40 x
example : tests check_830dcdfbbb1d_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_830dcdfbbb1d_42 : Rule := ⟨"830dcdfbbb1d_42", .criminal, "构成犯罪的"⟩
theorem rule_830dcdfbbb1d_42 (x : Evidence) :
    review check_830dcdfbbb1d_42 x = .criminal ↔ supported check_830dcdfbbb1d_42 x :=
  supported_iff check_830dcdfbbb1d_42 x
example : tests check_830dcdfbbb1d_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25ff0a544b86_21 : Rule := ⟨"25ff0a544b86_21", .criminal, "构成犯罪的"⟩
theorem rule_25ff0a544b86_21 (x : Evidence) :
    review check_25ff0a544b86_21 x = .criminal ↔ supported check_25ff0a544b86_21 x :=
  supported_iff check_25ff0a544b86_21 x
example : tests check_25ff0a544b86_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25ff0a544b86_23 : Rule := ⟨"25ff0a544b86_23", .criminal, "构成犯罪的"⟩
theorem rule_25ff0a544b86_23 (x : Evidence) :
    review check_25ff0a544b86_23 x = .criminal ↔ supported check_25ff0a544b86_23 x :=
  supported_iff check_25ff0a544b86_23 x
example : tests check_25ff0a544b86_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市林木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_25ff0a544b86_27 : Rule := ⟨"25ff0a544b86_27", .criminal, "构成犯罪的"⟩
theorem rule_25ff0a544b86_27 (x : Evidence) :
    review check_25ff0a544b86_27 x = .criminal ↔ supported check_25ff0a544b86_27 x :=
  supported_iff check_25ff0a544b86_27 x
example : tests check_25ff0a544b86_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市艾丁湖湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8
原文节选
第十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32a54ee923d0_19 : Rule := ⟨"32a54ee923d0_19", .criminal, "构成犯罪的"⟩
theorem rule_32a54ee923d0_19 (x : Evidence) :
    review check_32a54ee923d0_19 x = .criminal ↔ supported check_32a54ee923d0_19 x :=
  supported_iff check_32a54ee923d0_19 x
example : tests check_32a54ee923d0_19 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《吐鲁番市葡萄干质量管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c22d4a6dd07b_31 : Rule := ⟨"c22d4a6dd07b_31", .criminal, "构成犯罪的"⟩
theorem rule_c22d4a6dd07b_31 (x : Evidence) :
    review check_c22d4a6dd07b_31 x = .criminal ↔ supported check_c22d4a6dd07b_31 x :=
  supported_iff check_c22d4a6dd07b_31 x
example : tests check_c22d4a6dd07b_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
