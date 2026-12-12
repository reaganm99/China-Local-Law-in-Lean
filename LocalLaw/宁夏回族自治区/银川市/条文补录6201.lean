import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第十二条（节选）　城市主干道或者按照城市总体规划需要布设主干管线的道路，应当优先设计建设地下管线综合管廊。
履行方式限定核对
-/
def check_42b2fb308f78_12 : Rule :=
  ⟨"城市主干道或者按照城市总体规划需要布设主干管线的道路，应当", "设计建设地下管线综合管廊", .priority, none⟩
theorem rule_42b2fb308f78_12 (e : Evidence) :
    review check_42b2fb308f78_12 e = .met ↔ fulfilled check_42b2fb308f78_12 e :=
  met_iff check_42b2fb308f78_12 e
example : tests check_42b2fb308f78_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第十四条（节选）　栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者应当及时清除。
履行时间限定核对
-/
def check_0375b653bad7_14 : Rule :=
  ⟨"栽培、整修或者其他作业留下的渣土、枝叶等，管理单位、个人或者作业者应当", "清除", .timely, none⟩
theorem rule_0375b653bad7_14 (e : Evidence) :
    review check_0375b653bad7_14 e = .met ↔ fulfilled check_0375b653bad7_14 e :=
  met_iff check_0375b653bad7_14 e
example : tests check_0375b653bad7_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第二十条（节选）　因修缮或者装修房屋、疏通排水设施，进行水、电、通讯等施工作业产生的污泥、渣土等废弃物，作业单位应当及时清除，
履行时间限定核对
-/
def check_0375b653bad7_20 : Rule :=
  ⟨"因修缮或者装修房屋、疏通排水设施，进行水、电、通讯等施工作业产生的污泥、渣土等废弃物，作业单位应当", "清除", .timely, none⟩
theorem rule_0375b653bad7_20 (e : Evidence) :
    review check_0375b653bad7_20 e = .met ↔ fulfilled check_0375b653bad7_20 e :=
  met_iff check_0375b653bad7_20 e
example : tests check_0375b653bad7_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
