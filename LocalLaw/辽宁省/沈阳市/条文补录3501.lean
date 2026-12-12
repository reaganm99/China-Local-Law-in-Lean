import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第十六条（节选）　公共体育设施管理单位在提供服务过程中有服务成本的，可以适当收取成本费用，收费项目和标准应当经物价主管部门批准。
必经手续要求
-/
def check_e2642e249346_16 : Rule := ⟨"公共体育设施管理单位在提供服务过程中有服务成本的，可以适当收取成本费用，收费项目和标准", .duty, "物价主管部门批准", .approval, ""⟩
theorem rule_e2642e249346_16 (e : Evidence) :
    review check_e2642e249346_16 e = .satisfied ↔ completed check_e2642e249346_16 e :=
  completed_iff check_e2642e249346_16 e
example : tests check_e2642e249346_16 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第二十四条（节选）　在安全保护区实施非地铁工程项目作业时，施工单位应当经地铁建设单位、运营单位书面同意后方可进行施工，
事前手续条件分支
-/
def check_7cf88e5d32b3_24 : Rule := ⟨"在安全保护区实施非地铁工程项目作业时，施工单位", .prerequisite, "地铁建设单位、运营单位书面同意", .consent, "进行施工"⟩
theorem rule_7cf88e5d32b3_24 (e : Evidence) :
    review check_7cf88e5d32b3_24 e = .satisfied ↔ completed check_7cf88e5d32b3_24 e :=
  completed_iff check_7cf88e5d32b3_24 e
example : tests check_7cf88e5d32b3_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二十九条（节选）　依附于城市道路建设各种管线、杆线等设施的，应当经市政设施行政主管部门批准，方可建设。
事前手续条件分支
-/
def check_986a460e49dd_29 : Rule := ⟨"依附于城市道路建设各种管线、杆线等设施的，", .prerequisite, "市政设施行政主管部门批准", .approval, "建设"⟩
theorem rule_986a460e49dd_29 (e : Evidence) :
    review check_986a460e49dd_29 e = .satisfied ↔ completed check_986a460e49dd_29 e :=
  completed_iff check_986a460e49dd_29 e
example : tests check_986a460e49dd_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《沈阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170eb4b05d43de0
原文节选
第十五条（节选）　政府投资的居家养老服务设施未经市或者区、县（市）人民政府批准，不得擅自拆除或者改变用途。
未办手续禁止分支
-/
def check_cc39fc899056_15 : Rule := ⟨"政府投资的居家养老服务设施", .prohibition, "市或者区、县（市）人民政府批准", .approval, "擅自拆除或者改变用途"⟩
theorem rule_cc39fc899056_15 (e : Evidence) :
    review check_cc39fc899056_15 e = .satisfied ↔ completed check_cc39fc899056_15 e :=
  completed_iff check_cc39fc899056_15 e
example : tests check_cc39fc899056_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《沈阳市民用建筑供热用热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f198bc3167
原文节选
第二十二条（节选）　因工程建设确需改建、拆除、迁移供热设施的，建设单位应当向供热管理机构提出申请，经批准后方可实施。
事前手续条件分支
-/
def check_8bc4ec1029c8_22 : Rule := ⟨"因工程建设确需改建、拆除、迁移供热设施的，建设单位应当向供热管理机构提出申请，", .prerequisite, "批准", .approval, "实施"⟩
theorem rule_8bc4ec1029c8_22 (e : Evidence) :
    review check_8bc4ec1029c8_22 e = .satisfied ↔ completed check_8bc4ec1029c8_22 e :=
  completed_iff check_8bc4ec1029c8_22 e
example : tests check_8bc4ec1029c8_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
