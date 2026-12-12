import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第二十九条（节选）　依附桥涵架设管线的，应当向市政行政主管部门申请，经批准后，方可施工；
事前手续条件分支
-/
def check_18b1a9e58074_29 : Rule := ⟨"依附桥涵架设管线的，应当向市政行政主管部门申请，", .prerequisite, "批准", .approval, "施工"⟩
theorem rule_18b1a9e58074_29 (e : Evidence) :
    review check_18b1a9e58074_29 e = .satisfied ↔ completed check_18b1a9e58074_29 e :=
  completed_iff check_18b1a9e58074_29 e
example : tests check_18b1a9e58074_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第三十二条（节选）　因建设和其它原因需要临时向城市排水设施排水的，必须经市政行政主管部门核准，
必经手续要求
-/
def check_18b1a9e58074_32 : Rule := ⟨"因建设和其它原因需要临时向城市排水设施排水的，", .duty, "市政行政主管部门核准", .confirmation, ""⟩
theorem rule_18b1a9e58074_32 (e : Evidence) :
    review check_18b1a9e58074_32 e = .satisfied ↔ completed check_18b1a9e58074_32 e :=
  completed_iff check_18b1a9e58074_32 e
example : tests check_18b1a9e58074_32 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第四十二条（节选）　凡需在城区排洪沟渠、湖堤、海堤、堤岸上立杆架线、埋设管道或者进行建筑的，须经市政行政主管部门批准，
必经手续要求
-/
def check_18b1a9e58074_42 : Rule := ⟨"凡需在城区排洪沟渠、湖堤、海堤、堤岸上立杆架线、埋设管道或者进行建筑的，", .duty, "市政行政主管部门批准", .approval, ""⟩
theorem rule_18b1a9e58074_42 (e : Evidence) :
    review check_18b1a9e58074_42 e = .satisfied ↔ completed check_18b1a9e58074_42 e :=
  completed_iff check_18b1a9e58074_42 e
example : tests check_18b1a9e58074_42 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
