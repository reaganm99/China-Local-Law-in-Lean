import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第二十二条（节选）　对违反本条例规定的行为，法律、法规已有规定的，从其规定。
法律法规转致
-/
def check_e9d04fe8975e_22 : Rule := ⟨"e9d04fe8975e_22", .regulations, "对违反本条例规定的行为，法律、法规已有规定的"⟩
theorem rule_e9d04fe8975e_22 (x : Evidence) :
    review check_e9d04fe8975e_22 x = .follow ↔ supported check_e9d04fe8975e_22 x :=
  supported_iff check_e9d04fe8975e_22 x
example : tests check_e9d04fe8975e_22 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_e9d04fe8975e_28 : Rule := ⟨"e9d04fe8975e_28", .criminal, "构成犯罪的"⟩
theorem rule_e9d04fe8975e_28 (x : Evidence) :
    review check_e9d04fe8975e_28 x = .criminal ↔ supported check_e9d04fe8975e_28 x :=
  supported_iff check_e9d04fe8975e_28 x
example : tests check_e9d04fe8975e_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第六十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2fd93f15a258_62 : Rule := ⟨"2fd93f15a258_62", .criminal, "构成犯罪的"⟩
theorem rule_2fd93f15a258_62 (x : Evidence) :
    review check_2fd93f15a258_62 x = .criminal ↔ supported check_2fd93f15a258_62 x :=
  supported_iff check_2fd93f15a258_62 x
example : tests check_2fd93f15a258_62 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第二十八条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_0a9fe1ffa936_28 : Rule := ⟨"0a9fe1ffa936_28", .criminal, "构成犯罪的"⟩
theorem rule_0a9fe1ffa936_28 (x : Evidence) :
    review check_0a9fe1ffa936_28 x = .criminal ↔ supported check_0a9fe1ffa936_28 x :=
  supported_iff check_0a9fe1ffa936_28 x
example : tests check_0a9fe1ffa936_28 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第四十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_828faf43a59b_47 : Rule := ⟨"828faf43a59b_47", .criminal, "构成犯罪的"⟩
theorem rule_828faf43a59b_47 (x : Evidence) :
    review check_828faf43a59b_47 x = .criminal ↔ supported check_828faf43a59b_47 x :=
  supported_iff check_828faf43a59b_47 x
example : tests check_828faf43a59b_47 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第三十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4a8c5ce4c918_37 : Rule := ⟨"4a8c5ce4c918_37", .criminal, "构成犯罪的"⟩
theorem rule_4a8c5ce4c918_37 (x : Evidence) :
    review check_4a8c5ce4c918_37 x = .criminal ↔ supported check_4a8c5ce4c918_37 x :=
  supported_iff check_4a8c5ce4c918_37 x
example : tests check_4a8c5ce4c918_37 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_32969c8180e7_42 : Rule := ⟨"32969c8180e7_42", .criminal, "构成犯罪的"⟩
theorem rule_32969c8180e7_42 (x : Evidence) :
    review check_32969c8180e7_42 x = .criminal ↔ supported check_32969c8180e7_42 x :=
  supported_iff check_32969c8180e7_42 x
example : tests check_32969c8180e7_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0
原文节选
第三十条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_9b64ef0f7cd7_30 : Rule := ⟨"9b64ef0f7cd7_30", .criminal, "构成犯罪的"⟩
theorem rule_9b64ef0f7cd7_30 (x : Evidence) :
    review check_9b64ef0f7cd7_30 x = .criminal ↔ supported check_9b64ef0f7cd7_30 x :=
  supported_iff check_9b64ef0f7cd7_30 x
example : tests check_9b64ef0f7cd7_30 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6d3924ce6023_34 : Rule := ⟨"6d3924ce6023_34", .criminal, "构成犯罪的"⟩
theorem rule_6d3924ce6023_34 (x : Evidence) :
    review check_6d3924ce6023_34 x = .criminal ↔ supported check_6d3924ce6023_34 x :=
  supported_iff check_6d3924ce6023_34 x
example : tests check_6d3924ce6023_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市白莲河库区水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb
原文节选
第三十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4d5783b3d225_34 : Rule := ⟨"4d5783b3d225_34", .criminal, "构成犯罪的"⟩
theorem rule_4d5783b3d225_34 (x : Evidence) :
    review check_4d5783b3d225_34 x = .criminal ↔ supported check_4d5783b3d225_34 x :=
  supported_iff check_4d5783b3d225_34 x
example : tests check_4d5783b3d225_34 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《黄冈市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709
原文节选
第二十四条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_4b8fcd4debff_24 : Rule := ⟨"4b8fcd4debff_24", .criminal, "构成犯罪的"⟩
theorem rule_4b8fcd4debff_24 (x : Evidence) :
    review check_4b8fcd4debff_24 x = .criminal ↔ supported check_4b8fcd4debff_24 x :=
  supported_iff check_4b8fcd4debff_24 x
example : tests check_4b8fcd4debff_24 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
