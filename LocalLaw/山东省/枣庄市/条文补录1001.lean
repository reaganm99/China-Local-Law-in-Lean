import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_97450335b7fc_41 : Rule := ⟨"97450335b7fc_41", .criminal, "构成犯罪的"⟩
theorem rule_97450335b7fc_41 (x : Evidence) :
    review check_97450335b7fc_41 x = .criminal ↔ supported check_97450335b7fc_41 x :=
  supported_iff check_97450335b7fc_41 x
example : tests check_97450335b7fc_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d83127593f6_36 : Rule := ⟨"0d83127593f6_36", .criminal, "构成犯罪的"⟩
theorem rule_0d83127593f6_36 (x : Evidence) :
    review check_0d83127593f6_36 x = .criminal ↔ supported check_0d83127593f6_36 x :=
  supported_iff check_0d83127593f6_36 x
example : tests check_0d83127593f6_36 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d83127593f6_37 : Rule := ⟨"0d83127593f6_37", .criminal, "构成犯罪的"⟩
theorem rule_0d83127593f6_37 (x : Evidence) :
    review check_0d83127593f6_37 x = .criminal ↔ supported check_0d83127593f6_37 x :=
  supported_iff check_0d83127593f6_37 x
example : tests check_0d83127593f6_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第三十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0d3a89d2005b_38 : Rule := ⟨"0d3a89d2005b_38", .criminal, "构成犯罪的"⟩
theorem rule_0d3a89d2005b_38 (x : Evidence) :
    review check_0d3a89d2005b_38 x = .criminal ↔ supported check_0d3a89d2005b_38 x :=
  supported_iff check_0d3a89d2005b_38 x
example : tests check_0d3a89d2005b_38 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_69a74300a38c_39 : Rule := ⟨"69a74300a38c_39", .criminal, "构成犯罪的"⟩
theorem rule_69a74300a38c_39 (x : Evidence) :
    review check_69a74300a38c_39 x = .criminal ↔ supported check_69a74300a38c_39 x :=
  supported_iff check_69a74300a38c_39 x
example : tests check_69a74300a38c_39 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_896bd4a8338d_56 : Rule := ⟨"896bd4a8338d_56", .criminal, "构成犯罪的"⟩
theorem rule_896bd4a8338d_56 (x : Evidence) :
    review check_896bd4a8338d_56 x = .criminal ↔ supported check_896bd4a8338d_56 x :=
  supported_iff check_896bd4a8338d_56 x
example : tests check_896bd4a8338d_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51c709f4ad2e_43 : Rule := ⟨"51c709f4ad2e_43", .criminal, "构成犯罪的"⟩
theorem rule_51c709f4ad2e_43 (x : Evidence) :
    review check_51c709f4ad2e_43 x = .criminal ↔ supported check_51c709f4ad2e_43 x :=
  supported_iff check_51c709f4ad2e_43 x
example : tests check_51c709f4ad2e_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51c709f4ad2e_44 : Rule := ⟨"51c709f4ad2e_44", .criminal, "构成犯罪的"⟩
theorem rule_51c709f4ad2e_44 (x : Evidence) :
    review check_51c709f4ad2e_44 x = .criminal ↔ supported check_51c709f4ad2e_44 x :=
  supported_iff check_51c709f4ad2e_44 x
example : tests check_51c709f4ad2e_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_51c709f4ad2e_45 : Rule := ⟨"51c709f4ad2e_45", .criminal, "构成犯罪的"⟩
theorem rule_51c709f4ad2e_45 (x : Evidence) :
    review check_51c709f4ad2e_45 x = .criminal ↔ supported check_51c709f4ad2e_45 x :=
  supported_iff check_51c709f4ad2e_45 x
example : tests check_51c709f4ad2e_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第四十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_fbddfb168f8a_46 : Rule := ⟨"fbddfb168f8a_46", .criminal, "构成犯罪的"⟩
theorem rule_fbddfb168f8a_46 (x : Evidence) :
    review check_fbddfb168f8a_46 x = .criminal ↔ supported check_fbddfb168f8a_46 x :=
  supported_iff check_fbddfb168f8a_46 x
example : tests check_fbddfb168f8a_46 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47f0f1481999_42 : Rule := ⟨"47f0f1481999_42", .criminal, "构成犯罪的"⟩
theorem rule_47f0f1481999_42 (x : Evidence) :
    review check_47f0f1481999_42 x = .criminal ↔ supported check_47f0f1481999_42 x :=
  supported_iff check_47f0f1481999_42 x
example : tests check_47f0f1481999_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第四十三条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_47f0f1481999_43 : Rule := ⟨"47f0f1481999_43", .criminal, "构成犯罪的"⟩
theorem rule_47f0f1481999_43 (x : Evidence) :
    review check_47f0f1481999_43 x = .criminal ↔ supported check_47f0f1481999_43 x :=
  supported_iff check_47f0f1481999_43 x
example : tests check_47f0f1481999_43 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第五十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_82a418a2be96_51 : Rule := ⟨"82a418a2be96_51", .criminal, "构成犯罪的"⟩
theorem rule_82a418a2be96_51 (x : Evidence) :
    review check_82a418a2be96_51 x = .criminal ↔ supported check_82a418a2be96_51 x :=
  supported_iff check_82a418a2be96_51 x
example : tests check_82a418a2be96_51 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第五十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89b9dfa76827_52 : Rule := ⟨"89b9dfa76827_52", .criminal, "构成犯罪的"⟩
theorem rule_89b9dfa76827_52 (x : Evidence) :
    review check_89b9dfa76827_52 x = .criminal ↔ supported check_89b9dfa76827_52 x :=
  supported_iff check_89b9dfa76827_52 x
example : tests check_89b9dfa76827_52 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第五十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_89b9dfa76827_56 : Rule := ⟨"89b9dfa76827_56", .criminal, "构成犯罪的"⟩
theorem rule_89b9dfa76827_56 (x : Evidence) :
    review check_89b9dfa76827_56 x = .criminal ↔ supported check_89b9dfa76827_56 x :=
  supported_iff check_89b9dfa76827_56 x
example : tests check_89b9dfa76827_56 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_48e95e2d42da_58 : Rule := ⟨"48e95e2d42da_58", .criminal, "构成犯罪的"⟩
theorem rule_48e95e2d42da_58 (x : Evidence) :
    review check_48e95e2d42da_58 x = .criminal ↔ supported check_48e95e2d42da_58 x :=
  supported_iff check_48e95e2d42da_58 x
example : tests check_48e95e2d42da_58 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6cfade724379_25 : Rule := ⟨"6cfade724379_25", .criminal, "构成犯罪的"⟩
theorem rule_6cfade724379_25 (x : Evidence) :
    review check_6cfade724379_25 x = .criminal ↔ supported check_6cfade724379_25 x :=
  supported_iff check_6cfade724379_25 x
example : tests check_6cfade724379_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第四十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_b0b9e1d36b95_40 : Rule := ⟨"b0b9e1d36b95_40", .criminal, "构成犯罪的"⟩
theorem rule_b0b9e1d36b95_40 (x : Evidence) :
    review check_b0b9e1d36b95_40 x = .criminal ↔ supported check_b0b9e1d36b95_40 x :=
  supported_iff check_b0b9e1d36b95_40 x
example : tests check_b0b9e1d36b95_40 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
