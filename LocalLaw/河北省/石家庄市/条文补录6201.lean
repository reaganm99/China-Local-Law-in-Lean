import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第二十六条（节选）　栽培、整修或者其他作业留下的渣土、枝叶等，管理养护单位应当及时清除。
履行时间限定核对
-/
def check_8483990dde02_26 : Rule :=
  ⟨"栽培、整修或者其他作业留下的渣土、枝叶等，管理养护单位应当", "清除", .timely, none⟩
theorem rule_8483990dde02_26 (e : Evidence) :
    review check_8483990dde02_26 e = .met ↔ fulfilled check_8483990dde02_26 e :=
  met_iff check_8483990dde02_26 e
example : tests check_8483990dde02_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第二十四条（节选）　机关、企业事业单位、社会团体等应当优先采购可循环利用、有利于保护环境的产品、设备和设施，
履行方式限定核对
-/
def check_675c1008128c_24 : Rule :=
  ⟨"机关、企业事业单位、社会团体等应当", "采购可循环利用、有利于保护环境的产品、设备和设施", .priority, none⟩
theorem rule_675c1008128c_24 (e : Evidence) :
    review check_675c1008128c_24 e = .met ↔ fulfilled check_675c1008128c_24 e :=
  met_iff check_675c1008128c_24 e
example : tests check_675c1008128c_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第三十三条（节选）　轨道交通控制保护区内地下管线，其所有权人或者管理人应当定期巡查和维护，
履行时间限定核对
-/
def check_a4c2352d23d0_33 : Rule :=
  ⟨"轨道交通控制保护区内地下管线，其所有权人或者管理人应当", "巡查和维护", .periodic, none⟩
theorem rule_a4c2352d23d0_33 (e : Evidence) :
    review check_a4c2352d23d0_33 e = .met ↔ fulfilled check_a4c2352d23d0_33 e :=
  met_iff check_a4c2352d23d0_33 e
example : tests check_a4c2352d23d0_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

end LocalLaw.Supplement
