import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_cb17a89e187d_43 : Rule := ⟨"cb17a89e187d_43", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_cb17a89e187d_43 (x : Evidence) :
    review check_cb17a89e187d_43 x = .follow ↔ supported check_cb17a89e187d_43 x :=
  supported_iff check_cb17a89e187d_43 x
example : tests check_cb17a89e187d_43 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb17a89e187d_44 : Rule := ⟨"cb17a89e187d_44", .criminal, "构成犯罪的"⟩
theorem rule_cb17a89e187d_44 (x : Evidence) :
    review check_cb17a89e187d_44 x = .criminal ↔ supported check_cb17a89e187d_44 x :=
  supported_iff check_cb17a89e187d_44 x
example : tests check_cb17a89e187d_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cb17a89e187d_45 : Rule := ⟨"cb17a89e187d_45", .criminal, "构成犯罪的"⟩
theorem rule_cb17a89e187d_45 (x : Evidence) :
    review check_cb17a89e187d_45 x = .criminal ↔ supported check_cb17a89e187d_45 x :=
  supported_iff check_cb17a89e187d_45 x
example : tests check_cb17a89e187d_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f29c50d73e8b_38 : Rule := ⟨"f29c50d73e8b_38", .criminal, "构成犯罪的"⟩
theorem rule_f29c50d73e8b_38 (x : Evidence) :
    review check_f29c50d73e8b_38 x = .criminal ↔ supported check_f29c50d73e8b_38 x :=
  supported_iff check_f29c50d73e8b_38 x
example : tests check_f29c50d73e8b_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第七十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_55da72512b7b_73 : Rule := ⟨"55da72512b7b_73", .criminal, "构成犯罪的"⟩
theorem rule_55da72512b7b_73 (x : Evidence) :
    review check_55da72512b7b_73 x = .criminal ↔ supported check_55da72512b7b_73 x :=
  supported_iff check_55da72512b7b_73 x
example : tests check_55da72512b7b_73 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第七十四条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_55da72512b7b_74 : Rule := ⟨"55da72512b7b_74", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_55da72512b7b_74 (x : Evidence) :
    review check_55da72512b7b_74 x = .follow ↔ supported check_55da72512b7b_74 x :=
  supported_iff check_55da72512b7b_74 x
example : tests check_55da72512b7b_74 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b88e91d8f22_20 : Rule := ⟨"0b88e91d8f22_20", .criminal, "构成犯罪的"⟩
theorem rule_0b88e91d8f22_20 (x : Evidence) :
    review check_0b88e91d8f22_20 x = .criminal ↔ supported check_0b88e91d8f22_20 x :=
  supported_iff check_0b88e91d8f22_20 x
example : tests check_0b88e91d8f22_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0b88e91d8f22_21 : Rule := ⟨"0b88e91d8f22_21", .criminal, "构成犯罪的"⟩
theorem rule_0b88e91d8f22_21 (x : Evidence) :
    review check_0b88e91d8f22_21 x = .criminal ↔ supported check_0b88e91d8f22_21 x :=
  supported_iff check_0b88e91d8f22_21 x
example : tests check_0b88e91d8f22_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b26aa68bdaf5_33 : Rule := ⟨"b26aa68bdaf5_33", .criminal, "构成犯罪的"⟩
theorem rule_b26aa68bdaf5_33 (x : Evidence) :
    review check_b26aa68bdaf5_33 x = .criminal ↔ supported check_b26aa68bdaf5_33 x :=
  supported_iff check_b26aa68bdaf5_33 x
example : tests check_b26aa68bdaf5_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_b26aa68bdaf5_34 : Rule := ⟨"b26aa68bdaf5_34", .criminal, "构成犯罪的"⟩
theorem rule_b26aa68bdaf5_34 (x : Evidence) :
    review check_b26aa68bdaf5_34 x = .criminal ↔ supported check_b26aa68bdaf5_34 x :=
  supported_iff check_b26aa68bdaf5_34 x
example : tests check_b26aa68bdaf5_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第五十五条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_326ad5b7b7fa_55 : Rule := ⟨"326ad5b7b7fa_55", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_326ad5b7b7fa_55 (x : Evidence) :
    review check_326ad5b7b7fa_55 x = .follow ↔ supported check_326ad5b7b7fa_55 x :=
  supported_iff check_326ad5b7b7fa_55 x
example : tests check_326ad5b7b7fa_55 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第六十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_326ad5b7b7fa_61 : Rule := ⟨"326ad5b7b7fa_61", .criminal, "构成犯罪的"⟩
theorem rule_326ad5b7b7fa_61 (x : Evidence) :
    review check_326ad5b7b7fa_61 x = .criminal ↔ supported check_326ad5b7b7fa_61 x :=
  supported_iff check_326ad5b7b7fa_61 x
example : tests check_326ad5b7b7fa_61 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e
原文节选
第三十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fe5edb0236a4_33 : Rule := ⟨"fe5edb0236a4_33", .criminal, "构成犯罪的"⟩
theorem rule_fe5edb0236a4_33 (x : Evidence) :
    review check_fe5edb0236a4_33 x = .criminal ↔ supported check_fe5edb0236a4_33 x :=
  supported_iff check_fe5edb0236a4_33 x
example : tests check_fe5edb0236a4_33 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第二十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ecbdbed0905e_23 : Rule := ⟨"ecbdbed0905e_23", .criminal, "构成犯罪的"⟩
theorem rule_ecbdbed0905e_23 (x : Evidence) :
    review check_ecbdbed0905e_23 x = .criminal ↔ supported check_ecbdbed0905e_23 x :=
  supported_iff check_ecbdbed0905e_23 x
example : tests check_ecbdbed0905e_23 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第二十四条（节选）　违反本条例规定的其他行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_ecbdbed0905e_24 : Rule := ⟨"ecbdbed0905e_24", .regulations, "违反本条例规定的其他行为，法律、法规已有法律责任规定的"⟩
theorem rule_ecbdbed0905e_24 (x : Evidence) :
    review check_ecbdbed0905e_24 x = .follow ↔ supported check_ecbdbed0905e_24 x :=
  supported_iff check_ecbdbed0905e_24 x
example : tests check_ecbdbed0905e_24 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第五十八条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定；
法律法规转致
-/
def check_c3e7ee6c0924_58 : Rule := ⟨"c3e7ee6c0924_58", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_c3e7ee6c0924_58 (x : Evidence) :
    review check_c3e7ee6c0924_58 x = .follow ↔ supported check_c3e7ee6c0924_58 x :=
  supported_iff check_c3e7ee6c0924_58 x
example : tests check_c3e7ee6c0924_58 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第六十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_c3e7ee6c0924_60 : Rule := ⟨"c3e7ee6c0924_60", .criminal, "构成犯罪的"⟩
theorem rule_c3e7ee6c0924_60 (x : Evidence) :
    review check_c3e7ee6c0924_60 x = .criminal ↔ supported check_c3e7ee6c0924_60 x :=
  supported_iff check_c3e7ee6c0924_60 x
example : tests check_c3e7ee6c0924_60 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、法规已有处罚规定的，从其规定。
法律法规转致
-/
def check_02d0249ae2b0_36 : Rule := ⟨"02d0249ae2b0_36", .regulations, "违反本条例规定的行为，法律、法规已有处罚规定的"⟩
theorem rule_02d0249ae2b0_36 (x : Evidence) :
    review check_02d0249ae2b0_36 x = .follow ↔ supported check_02d0249ae2b0_36 x :=
  supported_iff check_02d0249ae2b0_36 x
example : tests check_02d0249ae2b0_36 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十九条（节选）　对违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_343f08b9059a_19 : Rule := ⟨"343f08b9059a_19", .regulations, "对违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_343f08b9059a_19 (x : Evidence) :
    review check_343f08b9059a_19 x = .follow ↔ supported check_343f08b9059a_19 x :=
  supported_iff check_343f08b9059a_19 x
example : tests check_343f08b9059a_19 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
