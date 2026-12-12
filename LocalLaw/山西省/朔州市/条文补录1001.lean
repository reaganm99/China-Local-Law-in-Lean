import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第六十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_038f39fadb8d_65 : Rule := ⟨"038f39fadb8d_65", .criminal, "构成犯罪的"⟩
theorem rule_038f39fadb8d_65 (x : Evidence) :
    review check_038f39fadb8d_65 x = .criminal ↔ supported check_038f39fadb8d_65 x :=
  supported_iff check_038f39fadb8d_65 x
example : tests check_038f39fadb8d_65 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ed87aab0dcb2_34 : Rule := ⟨"ed87aab0dcb2_34", .criminal, "构成犯罪的"⟩
theorem rule_ed87aab0dcb2_34 (x : Evidence) :
    review check_ed87aab0dcb2_34 x = .criminal ↔ supported check_ed87aab0dcb2_34 x :=
  supported_iff check_ed87aab0dcb2_34 x
example : tests check_ed87aab0dcb2_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_266a91480f88_25 : Rule := ⟨"266a91480f88_25", .criminal, "构成犯罪的"⟩
theorem rule_266a91480f88_25 (x : Evidence) :
    review check_266a91480f88_25 x = .criminal ↔ supported check_266a91480f88_25 x :=
  supported_iff check_266a91480f88_25 x
example : tests check_266a91480f88_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_65fbfef5b1cd_42 : Rule := ⟨"65fbfef5b1cd_42", .criminal, "构成犯罪的"⟩
theorem rule_65fbfef5b1cd_42 (x : Evidence) :
    review check_65fbfef5b1cd_42 x = .criminal ↔ supported check_65fbfef5b1cd_42 x :=
  supported_iff check_65fbfef5b1cd_42 x
example : tests check_65fbfef5b1cd_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3dfb5f6dd55_25 : Rule := ⟨"f3dfb5f6dd55_25", .criminal, "构成犯罪的"⟩
theorem rule_f3dfb5f6dd55_25 (x : Evidence) :
    review check_f3dfb5f6dd55_25 x = .criminal ↔ supported check_f3dfb5f6dd55_25 x :=
  supported_iff check_f3dfb5f6dd55_25 x
example : tests check_f3dfb5f6dd55_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f3dfb5f6dd55_26 : Rule := ⟨"f3dfb5f6dd55_26", .criminal, "构成犯罪的"⟩
theorem rule_f3dfb5f6dd55_26 (x : Evidence) :
    review check_f3dfb5f6dd55_26 x = .criminal ↔ supported check_f3dfb5f6dd55_26 x :=
  supported_iff check_f3dfb5f6dd55_26 x
example : tests check_f3dfb5f6dd55_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3aa44e4adc25_24 : Rule := ⟨"3aa44e4adc25_24", .criminal, "构成犯罪的"⟩
theorem rule_3aa44e4adc25_24 (x : Evidence) :
    review check_3aa44e4adc25_24 x = .criminal ↔ supported check_3aa44e4adc25_24 x :=
  supported_iff check_3aa44e4adc25_24 x
example : tests check_3aa44e4adc25_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第三十二条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_6584c37034c1_32 : Rule := ⟨"6584c37034c1_32", .regulations, "法律、法规另有规定的"⟩
theorem rule_6584c37034c1_32 (x : Evidence) :
    review check_6584c37034c1_32 x = .follow ↔ supported check_6584c37034c1_32 x :=
  supported_iff check_6584c37034c1_32 x
example : tests check_6584c37034c1_32 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701798cd88f166c50
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6584c37034c1_33 : Rule := ⟨"6584c37034c1_33", .criminal, "构成犯罪的"⟩
theorem rule_6584c37034c1_33 (x : Evidence) :
    review check_6584c37034c1_33 x = .criminal ↔ supported check_6584c37034c1_33 x :=
  supported_iff check_6584c37034c1_33 x
example : tests check_6584c37034c1_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adbd0f335c7d_51 : Rule := ⟨"adbd0f335c7d_51", .criminal, "构成犯罪的"⟩
theorem rule_adbd0f335c7d_51 (x : Evidence) :
    review check_adbd0f335c7d_51 x = .criminal ↔ supported check_adbd0f335c7d_51 x :=
  supported_iff check_adbd0f335c7d_51 x
example : tests check_adbd0f335c7d_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dc6d3b0dbf17_43 : Rule := ⟨"dc6d3b0dbf17_43", .criminal, "构成犯罪的"⟩
theorem rule_dc6d3b0dbf17_43 (x : Evidence) :
    review check_dc6d3b0dbf17_43 x = .criminal ↔ supported check_dc6d3b0dbf17_43 x :=
  supported_iff check_dc6d3b0dbf17_43 x
example : tests check_dc6d3b0dbf17_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0fcf0415bfe_29 : Rule := ⟨"e0fcf0415bfe_29", .criminal, "构成犯罪的"⟩
theorem rule_e0fcf0415bfe_29 (x : Evidence) :
    review check_e0fcf0415bfe_29 x = .criminal ↔ supported check_e0fcf0415bfe_29 x :=
  supported_iff check_e0fcf0415bfe_29 x
example : tests check_e0fcf0415bfe_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e0fcf0415bfe_31 : Rule := ⟨"e0fcf0415bfe_31", .criminal, "构成犯罪的"⟩
theorem rule_e0fcf0415bfe_31 (x : Evidence) :
    review check_e0fcf0415bfe_31 x = .criminal ↔ supported check_e0fcf0415bfe_31 x :=
  supported_iff check_e0fcf0415bfe_31 x
example : tests check_e0fcf0415bfe_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_06ea2ab4fc2d_37 : Rule := ⟨"06ea2ab4fc2d_37", .criminal, "构成犯罪的"⟩
theorem rule_06ea2ab4fc2d_37 (x : Evidence) :
    review check_06ea2ab4fc2d_37 x = .criminal ↔ supported check_06ea2ab4fc2d_37 x :=
  supported_iff check_06ea2ab4fc2d_37 x
example : tests check_06ea2ab4fc2d_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_daef48505913_27 : Rule := ⟨"daef48505913_27", .criminal, "构成犯罪的"⟩
theorem rule_daef48505913_27 (x : Evidence) :
    review check_daef48505913_27 x = .criminal ↔ supported check_daef48505913_27 x :=
  supported_iff check_daef48505913_27 x
example : tests check_daef48505913_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98f323d8612d_28 : Rule := ⟨"98f323d8612d_28", .criminal, "构成犯罪的"⟩
theorem rule_98f323d8612d_28 (x : Evidence) :
    review check_98f323d8612d_28 x = .criminal ↔ supported check_98f323d8612d_28 x :=
  supported_iff check_98f323d8612d_28 x
example : tests check_98f323d8612d_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_98f323d8612d_35 : Rule := ⟨"98f323d8612d_35", .criminal, "构成犯罪的"⟩
theorem rule_98f323d8612d_35 (x : Evidence) :
    review check_98f323d8612d_35 x = .criminal ↔ supported check_98f323d8612d_35 x :=
  supported_iff check_98f323d8612d_35 x
example : tests check_98f323d8612d_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
