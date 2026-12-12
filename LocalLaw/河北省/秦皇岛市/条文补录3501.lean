import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第十五条（节选）　任何单位和个人在电力线路保护区内进行《电力设施保护条例》第十七条规定的作业或者活动，应当经市、县（区）电力行政主管部门批准，
必经手续要求
-/
def check_c52397c7c526_15 : Rule := ⟨"任何单位和个人在电力线路保护区内进行《电力设施保护条例》第十七条规定的作业或者活动，", .duty, "市、县（区）电力行政主管部门批准", .approval, ""⟩
theorem rule_c52397c7c526_15 (e : Evidence) :
    review check_c52397c7c526_15 e = .satisfied ↔ completed check_c52397c7c526_15 e :=
  completed_iff check_c52397c7c526_15 e
example : tests check_c52397c7c526_15 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
