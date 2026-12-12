import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第三十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ca3df2e419b8_31 : Rule := ⟨"ca3df2e419b8_31", .criminal, "构成犯罪的"⟩
theorem rule_ca3df2e419b8_31 (x : Evidence) :
    review check_ca3df2e419b8_31 x = .criminal ↔ supported check_ca3df2e419b8_31 x :=
  supported_iff check_ca3df2e419b8_31 x
example : tests check_ca3df2e419b8_31 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第四十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00d8551127d1_44 : Rule := ⟨"00d8551127d1_44", .criminal, "构成犯罪的"⟩
theorem rule_00d8551127d1_44 (x : Evidence) :
    review check_00d8551127d1_44 x = .criminal ↔ supported check_00d8551127d1_44 x :=
  supported_iff check_00d8551127d1_44 x
example : tests check_00d8551127d1_44 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天水市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_00d8551127d1_45 : Rule := ⟨"00d8551127d1_45", .criminal, "构成犯罪的"⟩
theorem rule_00d8551127d1_45 (x : Evidence) :
    review check_00d8551127d1_45 x = .criminal ↔ supported check_00d8551127d1_45 x :=
  supported_iff check_00d8551127d1_45 x
example : tests check_00d8551127d1_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第二十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_218e73942c8d_21 : Rule := ⟨"218e73942c8d_21", .criminal, "构成犯罪的"⟩
theorem rule_218e73942c8d_21 (x : Evidence) :
    review check_218e73942c8d_21 x = .criminal ↔ supported check_218e73942c8d_21 x :=
  supported_iff check_218e73942c8d_21 x
example : tests check_218e73942c8d_21 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_404384988d46_14 : Rule := ⟨"404384988d46_14", .criminal, "构成犯罪的"⟩
theorem rule_404384988d46_14 (x : Evidence) :
    review check_404384988d46_14 x = .criminal ↔ supported check_404384988d46_14 x :=
  supported_iff check_404384988d46_14 x
example : tests check_404384988d46_14 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_404384988d46_15 : Rule := ⟨"404384988d46_15", .criminal, "构成犯罪的"⟩
theorem rule_404384988d46_15 (x : Evidence) :
    review check_404384988d46_15 x = .criminal ↔ supported check_404384988d46_15 x :=
  supported_iff check_404384988d46_15 x
example : tests check_404384988d46_15 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0deb042d1e21_64 : Rule := ⟨"0deb042d1e21_64", .criminal, "构成犯罪的"⟩
theorem rule_0deb042d1e21_64 (x : Evidence) :
    review check_0deb042d1e21_64 x = .criminal ↔ supported check_0deb042d1e21_64 x :=
  supported_iff check_0deb042d1e21_64 x
example : tests check_0deb042d1e21_64 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_355c0388731a_24 : Rule := ⟨"355c0388731a_24", .criminal, "构成犯罪的"⟩
theorem rule_355c0388731a_24 (x : Evidence) :
    review check_355c0388731a_24 x = .criminal ↔ supported check_355c0388731a_24 x :=
  supported_iff check_355c0388731a_24 x
example : tests check_355c0388731a_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
