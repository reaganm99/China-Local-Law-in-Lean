import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《石嘴山市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8425e2687
原文节选
第八条（节选）　环境影响评价备案或者审批后，应当按环境影响评价要求建设大气污染防治设施，经验收合格后方可投入生产或使用，
事前手续条件分支
-/
def check_cf4631e12b72_8 : Rule := ⟨"环境影响评价备案或者审批后，应当按环境影响评价要求建设大气污染防治设施，", .prerequisite, "验收合格", .acceptance, "投入生产或使用"⟩
theorem rule_cf4631e12b72_8 (e : Evidence) :
    review check_cf4631e12b72_8 e = .satisfied ↔ completed check_cf4631e12b72_8 e :=
  completed_iff check_cf4631e12b72_8 e
example : tests check_cf4631e12b72_8 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第十一条（节选）　在饮用水水源保护区内凿井取水，应当经市、县（区）人民政府水行政主管部门批准，
必经手续要求
-/
def check_ee218804171f_11 : Rule := ⟨"在饮用水水源保护区内凿井取水，", .duty, "市、县（区）人民政府水行政主管部门批准", .approval, ""⟩
theorem rule_ee218804171f_11 (e : Evidence) :
    review check_ee218804171f_11 e = .satisfied ↔ completed check_ee218804171f_11 e :=
  completed_iff check_ee218804171f_11 e
example : tests check_ee218804171f_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
