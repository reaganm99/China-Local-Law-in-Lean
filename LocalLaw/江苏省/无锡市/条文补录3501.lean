import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第三十七条（节选）　需要依附于城市桥梁设置各种管（杆）线、声屏障等设施的，应当提供原桥梁设计单位的技术安全意见，经市政行政主管部门批准后，方可设置。
事前手续条件分支
-/
def check_c208b48f7dc5_37 : Rule := ⟨"需要依附于城市桥梁设置各种管（杆）线、声屏障等设施的，应当提供原桥梁设计单位的技术安全意见，", .prerequisite, "市政行政主管部门批准", .approval, "设置"⟩
theorem rule_c208b48f7dc5_37 (e : Evidence) :
    review check_c208b48f7dc5_37 e = .satisfied ↔ completed check_c208b48f7dc5_37 e :=
  completed_iff check_c208b48f7dc5_37 e
example : tests check_c208b48f7dc5_37 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
