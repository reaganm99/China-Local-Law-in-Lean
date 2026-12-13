import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b117e7da3da_35 : Rule := ⟨"1b117e7da3da_35", .criminal, "构成犯罪的"⟩
theorem rule_1b117e7da3da_35 (x : Evidence) :
    review check_1b117e7da3da_35 x = .criminal ↔ supported check_1b117e7da3da_35 x :=
  supported_iff check_1b117e7da3da_35 x
example : tests check_1b117e7da3da_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b117e7da3da_36 : Rule := ⟨"1b117e7da3da_36", .criminal, "构成犯罪的"⟩
theorem rule_1b117e7da3da_36 (x : Evidence) :
    review check_1b117e7da3da_36 x = .criminal ↔ supported check_1b117e7da3da_36 x :=
  supported_iff check_1b117e7da3da_36 x
example : tests check_1b117e7da3da_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_1b117e7da3da_45 : Rule := ⟨"1b117e7da3da_45", .criminal, "构成犯罪的"⟩
theorem rule_1b117e7da3da_45 (x : Evidence) :
    review check_1b117e7da3da_45 x = .criminal ↔ supported check_1b117e7da3da_45 x :=
  supported_iff check_1b117e7da3da_45 x
example : tests check_1b117e7da3da_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f69ec1744fd5_13 : Rule := ⟨"f69ec1744fd5_13", .criminal, "构成犯罪的"⟩
theorem rule_f69ec1744fd5_13 (x : Evidence) :
    review check_f69ec1744fd5_13 x = .criminal ↔ supported check_f69ec1744fd5_13 x :=
  supported_iff check_f69ec1744fd5_13 x
example : tests check_f69ec1744fd5_13 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f69ec1744fd5_17 : Rule := ⟨"f69ec1744fd5_17", .criminal, "构成犯罪的"⟩
theorem rule_f69ec1744fd5_17 (x : Evidence) :
    review check_f69ec1744fd5_17 x = .criminal ↔ supported check_f69ec1744fd5_17 x :=
  supported_iff check_f69ec1744fd5_17 x
example : tests check_f69ec1744fd5_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_333fa1257d65_22 : Rule := ⟨"333fa1257d65_22", .criminal, "构成犯罪的"⟩
theorem rule_333fa1257d65_22 (x : Evidence) :
    review check_333fa1257d65_22 x = .criminal ↔ supported check_333fa1257d65_22 x :=
  supported_iff check_333fa1257d65_22 x
example : tests check_333fa1257d65_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1a4d61140
原文节选
第二十一条（节选）　构成犯罪的，由司法机关依法追究刑事责任。
司法机关追究分支
-/
def check_7c3127bc424e_21 : Rule := ⟨"7c3127bc424e_21", .judicial, "构成犯罪的"⟩
theorem rule_7c3127bc424e_21 (x : Evidence) :
    review check_7c3127bc424e_21 x = .judicial ↔ supported check_7c3127bc424e_21 x :=
  supported_iff check_7c3127bc424e_21 x
example : tests check_7c3127bc424e_21 =
    [.judicial, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f48e19602511_41 : Rule := ⟨"f48e19602511_41", .criminal, "构成犯罪的"⟩
theorem rule_f48e19602511_41 (x : Evidence) :
    review check_f48e19602511_41 x = .criminal ↔ supported check_f48e19602511_41 x :=
  supported_iff check_f48e19602511_41 x
example : tests check_f48e19602511_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
