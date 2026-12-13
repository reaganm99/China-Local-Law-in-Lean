import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《海口市城市供水排水节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb
原文节选
第五十九条（节选）　排水户因特殊情况向城市排水设施加压排水的，须经市政设施行政主管部门同意。
必经手续要求
-/
def check_e7d249ff2f7c_59 : Rule := ⟨"排水户因特殊情况向城市排水设施加压排水的，", .duty, "市政设施行政主管部门同意", .consent, ""⟩
theorem rule_e7d249ff2f7c_59 (e : Evidence) :
    review check_e7d249ff2f7c_59 e = .satisfied ↔ completed check_e7d249ff2f7c_59 e :=
  completed_iff check_e7d249ff2f7c_59 e
example : tests check_e7d249ff2f7c_59 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
