import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第八条（节选）　因穿越施工造成相关建筑或者设施损坏的，建设单位应当及时修复，
履行时间限定核对
-/
def check_80c65d310abd_8 : Rule :=
  ⟨"因穿越施工造成相关建筑或者设施损坏的，建设单位应当", "修复", .timely, none⟩
theorem rule_80c65d310abd_8 (e : Evidence) :
    review check_80c65d310abd_8 e = .met ↔ fulfilled check_80c65d310abd_8 e :=
  met_iff check_80c65d310abd_8 e
example : tests check_80c65d310abd_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第四十五条（节选）　因道路维修、窨井清理、公用设施维护、绿植栽培或修剪等作业遗留的渣土、淤泥、枝叶等杂物、废弃物，管理单位、个人或者作业者应当及时清除，
履行时间限定核对
-/
def check_b29cbe1416e3_45 : Rule :=
  ⟨"因道路维修、窨井清理、公用设施维护、绿植栽培或修剪等作业遗留的渣土、淤泥、枝叶等杂物、废弃物，管理单位、个人或者作业者应当", "清除", .timely, none⟩
theorem rule_b29cbe1416e3_45 (e : Evidence) :
    review check_b29cbe1416e3_45 e = .met ↔ fulfilled check_b29cbe1416e3_45 e :=
  met_iff check_b29cbe1416e3_45 e
example : tests check_b29cbe1416e3_45 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第三十四条（节选）　矿产资源开采、地下工程建设疏干排水应当优先利用，
履行方式限定核对
-/
def check_256c269c871b_34 : Rule :=
  ⟨"矿产资源开采、地下工程建设疏干排水应当", "利用", .priority, none⟩
theorem rule_256c269c871b_34 (e : Evidence) :
    review check_256c269c871b_34 e = .met ↔ fulfilled check_256c269c871b_34 e :=
  met_iff check_256c269c871b_34 e
example : tests check_256c269c871b_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
