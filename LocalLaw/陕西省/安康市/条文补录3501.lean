import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第十条（节选）　在城市建筑物、设施上张挂、张贴宣传品等，须经县（市、区）城市管理行政主管部门或者其他有关部门批准。
必经手续要求
-/
def check_551502af1f56_10 : Rule := ⟨"在城市建筑物、设施上张挂、张贴宣传品等，", .duty, "县（市、区）城市管理行政主管部门或者其他有关部门批准", .approval, ""⟩
theorem rule_551502af1f56_10 (e : Evidence) :
    review check_551502af1f56_10 e = .satisfied ↔ completed check_551502af1f56_10 e :=
  completed_iff check_551502af1f56_10 e
example : tests check_551502af1f56_10 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
