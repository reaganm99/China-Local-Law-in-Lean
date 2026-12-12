import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_556298360920_29 : Rule := ⟨"556298360920_29", .criminal, "构成犯罪的"⟩
theorem rule_556298360920_29 (x : Evidence) :
    review check_556298360920_29 x = .criminal ↔ supported check_556298360920_29 x :=
  supported_iff check_556298360920_29 x
example : tests check_556298360920_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_556298360920_34 : Rule := ⟨"556298360920_34", .regulations, "违反本条例规定的行为，法律、法规另有规定的"⟩
theorem rule_556298360920_34 (x : Evidence) :
    review check_556298360920_34 x = .follow ↔ supported check_556298360920_34 x :=
  supported_iff check_556298360920_34 x
example : tests check_556298360920_34 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第二十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_aa080c3b1eb4_22 : Rule := ⟨"aa080c3b1eb4_22", .criminal, "构成犯罪的"⟩
theorem rule_aa080c3b1eb4_22 (x : Evidence) :
    review check_aa080c3b1eb4_22 x = .criminal ↔ supported check_aa080c3b1eb4_22 x :=
  supported_iff check_aa080c3b1eb4_22 x
example : tests check_aa080c3b1eb4_22 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adb7afb56c52_28 : Rule := ⟨"adb7afb56c52_28", .criminal, "构成犯罪的"⟩
theorem rule_adb7afb56c52_28 (x : Evidence) :
    review check_adb7afb56c52_28 x = .criminal ↔ supported check_adb7afb56c52_28 x :=
  supported_iff check_adb7afb56c52_28 x
example : tests check_adb7afb56c52_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第三十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_adb7afb56c52_32 : Rule := ⟨"adb7afb56c52_32", .criminal, "构成犯罪的"⟩
theorem rule_adb7afb56c52_32 (x : Evidence) :
    review check_adb7afb56c52_32 x = .criminal ↔ supported check_adb7afb56c52_32 x :=
  supported_iff check_adb7afb56c52_32 x
example : tests check_adb7afb56c52_32 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第二十六条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_d72094e7abe1_26 : Rule := ⟨"d72094e7abe1_26", .criminal, "构成犯罪的"⟩
theorem rule_d72094e7abe1_26 (x : Evidence) :
    review check_d72094e7abe1_26 x = .criminal ↔ supported check_d72094e7abe1_26 x :=
  supported_iff check_d72094e7abe1_26 x
example : tests check_d72094e7abe1_26 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_f9df0532b0de_35 : Rule := ⟨"f9df0532b0de_35", .criminal, "构成犯罪的"⟩
theorem rule_f9df0532b0de_35 (x : Evidence) :
    review check_f9df0532b0de_35 x = .criminal ↔ supported check_f9df0532b0de_35 x :=
  supported_iff check_f9df0532b0de_35 x
example : tests check_f9df0532b0de_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市水产养殖尾水污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194ded876aa037b
原文节选
第二十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9c88f3b46281_25 : Rule := ⟨"9c88f3b46281_25", .criminal, "构成犯罪的"⟩
theorem rule_9c88f3b46281_25 (x : Evidence) :
    review check_9c88f3b46281_25 x = .criminal ↔ supported check_9c88f3b46281_25 x :=
  supported_iff check_9c88f3b46281_25 x
example : tests check_9c88f3b46281_25 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市漠阳江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9212f8b6946
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_324fa73f4996_45 : Rule := ⟨"324fa73f4996_45", .criminal, "构成犯罪的"⟩
theorem rule_324fa73f4996_45 (x : Evidence) :
    review check_324fa73f4996_45 x = .criminal ↔ supported check_324fa73f4996_45 x :=
  supported_iff check_324fa73f4996_45 x
example : tests check_324fa73f4996_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第二十九条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_7819ce498627_29 : Rule := ⟨"7819ce498627_29", .criminal, "构成犯罪的"⟩
theorem rule_7819ce498627_29 (x : Evidence) :
    review check_7819ce498627_29 x = .criminal ↔ supported check_7819ce498627_29 x :=
  supported_iff check_7819ce498627_29 x
example : tests check_7819ce498627_29 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
