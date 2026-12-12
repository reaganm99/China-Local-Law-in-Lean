import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_cc4364dfccc8_21 : Rule := ⟨"cc4364dfccc8_21", .criminal, "构成犯罪的"⟩
theorem rule_cc4364dfccc8_21 (x : Evidence) :
    review check_cc4364dfccc8_21 x = .criminal ↔ supported check_cc4364dfccc8_21 x :=
  supported_iff check_cc4364dfccc8_21 x
example : tests check_cc4364dfccc8_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《定西市城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任；
刑事责任分支
-/
def check_f61ebcd47d51_28 : Rule := ⟨"f61ebcd47d51_28", .criminal, "构成犯罪的"⟩
theorem rule_f61ebcd47d51_28 (x : Evidence) :
    review check_f61ebcd47d51_28 x = .criminal ↔ supported check_f61ebcd47d51_28 x :=
  supported_iff check_f61ebcd47d51_28 x
example : tests check_f61ebcd47d51_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《定西市岷县当归产业保护发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4ea9200a929a_22 : Rule := ⟨"4ea9200a929a_22", .criminal, "构成犯罪的"⟩
theorem rule_4ea9200a929a_22 (x : Evidence) :
    review check_4ea9200a929a_22 x = .criminal ↔ supported check_4ea9200a929a_22 x :=
  supported_iff check_4ea9200a929a_22 x
example : tests check_4ea9200a929a_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《定西市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_36b7e20ad8e0_32 : Rule := ⟨"36b7e20ad8e0_32", .criminal, "构成犯罪的"⟩
theorem rule_36b7e20ad8e0_32 (x : Evidence) :
    review check_36b7e20ad8e0_32 x = .criminal ↔ supported check_36b7e20ad8e0_32 x :=
  supported_iff check_36b7e20ad8e0_32 x
example : tests check_36b7e20ad8e0_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d193f1f3c781_26 : Rule := ⟨"d193f1f3c781_26", .criminal, "构成犯罪的"⟩
theorem rule_d193f1f3c781_26 (x : Evidence) :
    review check_d193f1f3c781_26 x = .criminal ↔ supported check_d193f1f3c781_26 x :=
  supported_iff check_d193f1f3c781_26 x
example : tests check_d193f1f3c781_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
