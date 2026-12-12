import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第七十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d79d5dd38fd4_74 : Rule := ⟨"d79d5dd38fd4_74", .criminal, "构成犯罪的"⟩
theorem rule_d79d5dd38fd4_74 (x : Evidence) :
    review check_d79d5dd38fd4_74 x = .criminal ↔ supported check_d79d5dd38fd4_74 x :=
  supported_iff check_d79d5dd38fd4_74 x
example : tests check_d79d5dd38fd4_74 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8449a2a20fc1_39 : Rule := ⟨"8449a2a20fc1_39", .criminal, "构成犯罪的"⟩
theorem rule_8449a2a20fc1_39 (x : Evidence) :
    review check_8449a2a20fc1_39 x = .criminal ↔ supported check_8449a2a20fc1_39 x :=
  supported_iff check_8449a2a20fc1_39 x
example : tests check_8449a2a20fc1_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第四十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ad368ed28607_48 : Rule := ⟨"ad368ed28607_48", .criminal, "构成犯罪的"⟩
theorem rule_ad368ed28607_48 (x : Evidence) :
    review check_ad368ed28607_48 x = .criminal ↔ supported check_ad368ed28607_48 x :=
  supported_iff check_ad368ed28607_48 x
example : tests check_ad368ed28607_48 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第二十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bd2d2edc5cc_20 : Rule := ⟨"8bd2d2edc5cc_20", .criminal, "构成犯罪的"⟩
theorem rule_8bd2d2edc5cc_20 (x : Evidence) :
    review check_8bd2d2edc5cc_20 x = .criminal ↔ supported check_8bd2d2edc5cc_20 x :=
  supported_iff check_8bd2d2edc5cc_20 x
example : tests check_8bd2d2edc5cc_20 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_8bd2d2edc5cc_21 : Rule := ⟨"8bd2d2edc5cc_21", .criminal, "构成犯罪的"⟩
theorem rule_8bd2d2edc5cc_21 (x : Evidence) :
    review check_8bd2d2edc5cc_21 x = .criminal ↔ supported check_8bd2d2edc5cc_21 x :=
  supported_iff check_8bd2d2edc5cc_21 x
example : tests check_8bd2d2edc5cc_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2c8d2bc94a76_21 : Rule := ⟨"2c8d2bc94a76_21", .criminal, "构成犯罪的"⟩
theorem rule_2c8d2bc94a76_21 (x : Evidence) :
    review check_2c8d2bc94a76_21 x = .criminal ↔ supported check_2c8d2bc94a76_21 x :=
  supported_iff check_2c8d2bc94a76_21 x
example : tests check_2c8d2bc94a76_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f45855cd70b_21 : Rule := ⟨"3f45855cd70b_21", .criminal, "构成犯罪的"⟩
theorem rule_3f45855cd70b_21 (x : Evidence) :
    review check_3f45855cd70b_21 x = .criminal ↔ supported check_3f45855cd70b_21 x :=
  supported_iff check_3f45855cd70b_21 x
example : tests check_3f45855cd70b_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市非户籍人口居住登记条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_3f45855cd70b_27 : Rule := ⟨"3f45855cd70b_27", .criminal, "构成犯罪的"⟩
theorem rule_3f45855cd70b_27 (x : Evidence) :
    review check_3f45855cd70b_27 x = .criminal ↔ supported check_3f45855cd70b_27 x :=
  supported_iff check_3f45855cd70b_27 x
example : tests check_3f45855cd70b_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
