import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第十二条（节选）　主要街路两侧建（构）筑物临街立面进行门窗改建、外部装修、阳台搭建或封闭、平台和外走廊改造等工程建设，应当经自然资源行政主管部门批准。
必经手续要求
-/
def check_210b5451dcb0_12 : Rule := ⟨"主要街路两侧建（构）筑物临街立面进行门窗改建、外部装修、阳台搭建或封闭、平台和外走廊改造等工程建设，", .duty, "自然资源行政主管部门批准", .approval, ""⟩
theorem rule_210b5451dcb0_12 (e : Evidence) :
    review check_210b5451dcb0_12 e = .satisfied ↔ completed check_210b5451dcb0_12 e :=
  completed_iff check_210b5451dcb0_12 e
example : tests check_210b5451dcb0_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
