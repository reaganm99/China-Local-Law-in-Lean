import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《肇庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c91b766785e
原文节选
第八条（节选）　法律、法规另有规定的，从其规定。
法律法规转致
-/
def check_6712f5221ae7_8 : Rule := ⟨"6712f5221ae7_8", .regulations, "法律、法规另有规定的"⟩
theorem rule_6712f5221ae7_8 (x : Evidence) :
    review check_6712f5221ae7_8 x = .follow ↔ supported check_6712f5221ae7_8 x :=
  supported_iff check_6712f5221ae7_8 x
example : tests check_6712f5221ae7_8 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十七条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_2049b3595901_57 : Rule := ⟨"2049b3595901_57", .criminal, "构成犯罪的"⟩
theorem rule_2049b3595901_57 (x : Evidence) :
    review check_2049b3595901_57 x = .criminal ↔ supported check_2049b3595901_57 x :=
  supported_iff check_2049b3595901_57 x
example : tests check_2049b3595901_57 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067d7e6e4966
原文节选
第四十一条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_6b16d6615c3e_41 : Rule := ⟨"6b16d6615c3e_41", .criminal, "构成犯罪的"⟩
theorem rule_6b16d6615c3e_41 (x : Evidence) :
    review check_6b16d6615c3e_41 x = .criminal ↔ supported check_6b16d6615c3e_41 x :=
  supported_iff check_6b16d6615c3e_41 x
example : tests check_6b16d6615c3e_41 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第四十二条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_72aa8655c830_42 : Rule := ⟨"72aa8655c830_42", .criminal, "构成犯罪的"⟩
theorem rule_72aa8655c830_42 (x : Evidence) :
    review check_72aa8655c830_42 x = .criminal ↔ supported check_72aa8655c830_42 x :=
  supported_iff check_72aa8655c830_42 x
example : tests check_72aa8655c830_42 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《肇庆市星湖风景名胜区七星岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178435f2d625ec6
原文节选
第三十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_ee056cda4e03_35 : Rule := ⟨"ee056cda4e03_35", .criminal, "构成犯罪的"⟩
theorem rule_ee056cda4e03_35 (x : Evidence) :
    review check_ee056cda4e03_35 x = .criminal ↔ supported check_ee056cda4e03_35 x :=
  supported_iff check_ee056cda4e03_35 x
example : tests check_ee056cda4e03_35 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
