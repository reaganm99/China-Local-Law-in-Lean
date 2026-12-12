import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二十三条（节选）　因重大会议会展或者重要庆典活动确需在公共场所临时张贴、悬挂、设置标语等宣传品的，应当经所在地的市、县（区）市容环境卫生主管部门批准，
必经手续要求
-/
def check_aca150766727_23 : Rule := ⟨"因重大会议会展或者重要庆典活动确需在公共场所临时张贴、悬挂、设置标语等宣传品的，", .duty, "所在地的市、县（区）市容环境卫生主管部门批准", .approval, ""⟩
theorem rule_aca150766727_23 (e : Evidence) :
    review check_aca150766727_23 e = .satisfied ↔ completed check_aca150766727_23 e :=
  completed_iff check_aca150766727_23 e
example : tests check_aca150766727_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
