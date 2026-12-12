import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第二十七条（节选）　设置大型户外广告应当经市容环境卫生行政主管部门同意，
必经手续要求
-/
def check_97d3876da6a5_27 : Rule := ⟨"设置大型户外广告", .duty, "市容环境卫生行政主管部门同意", .consent, ""⟩
theorem rule_97d3876da6a5_27 (e : Evidence) :
    review check_97d3876da6a5_27 e = .satisfied ↔ completed check_97d3876da6a5_27 e :=
  completed_iff check_97d3876da6a5_27 e
example : tests check_97d3876da6a5_27 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
