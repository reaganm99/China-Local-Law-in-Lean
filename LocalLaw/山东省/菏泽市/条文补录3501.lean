import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第三十三条（节选）　建设单位和个人申请在控制性详细规划规定的容积率指标范围之外调整容积率，或者以出让方式取得土地使用权后在控制性详细规划规定的可兼容用地性质之外调整用地性质的，应当先按照法定程序修改控制性详细规划，控制性详细规划经批准后，方可按照本条例第三十一条规定程序办理其他事项。
事前手续条件分支
-/
def check_9565b474d907_33 : Rule := ⟨"建设单位和个人申请在控制性详细规划规定的容积率指标范围之外调整容积率，或者以出让方式取得土地使用权后在控制性详细规划规定的可兼容用地性质之外调整用地性质的，应当先按照法定程序修改控制性详细规划，控制性详细规划", .prerequisite, "批准", .approval, "按照本条例第三十一条规定程序办理其他事项"⟩
theorem rule_9565b474d907_33 (e : Evidence) :
    review check_9565b474d907_33 e = .satisfied ↔ completed check_9565b474d907_33 e :=
  completed_iff check_9565b474d907_33 e
example : tests check_9565b474d907_33 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
