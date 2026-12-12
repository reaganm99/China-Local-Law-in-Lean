import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第九条（节选）　公民、法人和其他组织进行市政设施建设和影响市政设施安全及其使用的施工，应当经市政设施行政主管部门批准。
必经手续要求
-/
def check_d42ab9f75bbe_9 : Rule := ⟨"公民、法人和其他组织进行市政设施建设和影响市政设施安全及其使用的施工，", .duty, "市政设施行政主管部门批准", .approval, ""⟩
theorem rule_d42ab9f75bbe_9 (e : Evidence) :
    review check_d42ab9f75bbe_9 e = .satisfied ↔ completed check_d42ab9f75bbe_9 e :=
  completed_iff check_d42ab9f75bbe_9 e
example : tests check_d42ab9f75bbe_9 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
