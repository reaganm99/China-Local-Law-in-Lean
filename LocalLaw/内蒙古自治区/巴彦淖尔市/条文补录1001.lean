import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第五十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48e279dddc45_55 : Rule := ⟨"48e279dddc45_55", .criminal, "构成犯罪的"⟩
theorem rule_48e279dddc45_55 (x : Evidence) :
    review check_48e279dddc45_55 x = .criminal ↔ supported check_48e279dddc45_55 x :=
  supported_iff check_48e279dddc45_55 x
example : tests check_48e279dddc45_55 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第二十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9230279037de_27 : Rule := ⟨"9230279037de_27", .criminal, "构成犯罪的"⟩
theorem rule_9230279037de_27 (x : Evidence) :
    review check_9230279037de_27 x = .criminal ↔ supported check_9230279037de_27 x :=
  supported_iff check_9230279037de_27 x
example : tests check_9230279037de_27 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市农药污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_96e963d41a3b_42 : Rule := ⟨"96e963d41a3b_42", .criminal, "构成犯罪的"⟩
theorem rule_96e963d41a3b_42 (x : Evidence) :
    review check_96e963d41a3b_42 x = .criminal ↔ supported check_96e963d41a3b_42 x :=
  supported_iff check_96e963d41a3b_42 x
example : tests check_96e963d41a3b_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_dd0c30e2b8cb_24 : Rule := ⟨"dd0c30e2b8cb_24", .criminal, "构成犯罪的"⟩
theorem rule_dd0c30e2b8cb_24 (x : Evidence) :
    review check_dd0c30e2b8cb_24 x = .criminal ↔ supported check_dd0c30e2b8cb_24 x :=
  supported_iff check_dd0c30e2b8cb_24 x
example : tests check_dd0c30e2b8cb_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第四十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b15b544c0e05_49 : Rule := ⟨"b15b544c0e05_49", .criminal, "构成犯罪的"⟩
theorem rule_b15b544c0e05_49 (x : Evidence) :
    review check_b15b544c0e05_49 x = .criminal ↔ supported check_b15b544c0e05_49 x :=
  supported_iff check_b15b544c0e05_49 x
example : tests check_b15b544c0e05_49 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_846b11b91c01_32 : Rule := ⟨"846b11b91c01_32", .criminal, "构成犯罪的"⟩
theorem rule_846b11b91c01_32 (x : Evidence) :
    review check_846b11b91c01_32 x = .criminal ↔ supported check_846b11b91c01_32 x :=
  supported_iff check_846b11b91c01_32 x
example : tests check_846b11b91c01_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市阴山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105
原文节选
第十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fdd9be111385_17 : Rule := ⟨"fdd9be111385_17", .criminal, "构成犯罪的"⟩
theorem rule_fdd9be111385_17 (x : Evidence) :
    review check_fdd9be111385_17 x = .criminal ↔ supported check_fdd9be111385_17 x :=
  supported_iff check_fdd9be111385_17 x
example : tests check_fdd9be111385_17 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_53f7e8d3f7b3_35 : Rule := ⟨"53f7e8d3f7b3_35", .criminal, "构成犯罪的"⟩
theorem rule_53f7e8d3f7b3_35 (x : Evidence) :
    review check_53f7e8d3f7b3_35 x = .criminal ↔ supported check_53f7e8d3f7b3_35 x :=
  supported_iff check_53f7e8d3f7b3_35 x
example : tests check_53f7e8d3f7b3_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
