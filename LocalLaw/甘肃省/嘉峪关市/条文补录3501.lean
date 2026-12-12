import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文节选
第二十一条（节选）　在主要道路及其他公共场所设置建筑小品、雕塑等建筑景观，应当经规划、建设主管部门同意，
必经手续要求
-/
def check_67478a49b90c_21 : Rule := ⟨"在主要道路及其他公共场所设置建筑小品、雕塑等建筑景观，", .duty, "规划、建设主管部门同意", .consent, ""⟩
theorem rule_67478a49b90c_21 (e : Evidence) :
    review check_67478a49b90c_21 e = .satisfied ↔ completed check_67478a49b90c_21 e :=
  completed_iff check_67478a49b90c_21 e
example : tests check_67478a49b90c_21 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
