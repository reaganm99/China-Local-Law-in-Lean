import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第十四条（节选）　交通运输综合行政执法机构开展行政检查，应当经单位负责人批准，
必经手续要求
-/
def check_8c9d85b768dd_14 : Rule := ⟨"交通运输综合行政执法机构开展行政检查，", .duty, "单位负责人批准", .approval, ""⟩
theorem rule_8c9d85b768dd_14 (e : Evidence) :
    review check_8c9d85b768dd_14 e = .satisfied ↔ completed check_8c9d85b768dd_14 e :=
  completed_iff check_8c9d85b768dd_14 e
example : tests check_8c9d85b768dd_14 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第十条（节选）　动用储备粮应当经县级以上人民政府批准，
必经手续要求
-/
def check_1fdda9137c3d_10 : Rule := ⟨"动用储备粮", .duty, "县级以上人民政府批准", .approval, ""⟩
theorem rule_1fdda9137c3d_10 (e : Evidence) :
    review check_1fdda9137c3d_10 e = .satisfied ↔ completed check_1fdda9137c3d_10 e :=
  completed_iff check_1fdda9137c3d_10 e
example : tests check_1fdda9137c3d_10 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第十五条（节选）　申请取水的单位或者个人应当依据取水许可规定的条件和程序向有管辖权的水行政主管部门提出取水申请，经批准后方可兴建取水工程或者设施。
事前手续条件分支
-/
def check_6c459d7cdb52_15 : Rule := ⟨"申请取水的单位或者个人应当依据取水许可规定的条件和程序向有管辖权的水行政主管部门提出取水申请，", .prerequisite, "批准", .approval, "兴建取水工程或者设施"⟩
theorem rule_6c459d7cdb52_15 (e : Evidence) :
    review check_6c459d7cdb52_15 e = .satisfied ↔ completed check_6c459d7cdb52_15 e :=
  completed_iff check_6c459d7cdb52_15 e
example : tests check_6c459d7cdb52_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
