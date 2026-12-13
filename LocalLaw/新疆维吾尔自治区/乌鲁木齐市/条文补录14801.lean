import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第十三条（节选）　因特殊情况确需挖掘的，须经市人民政府批准，
必经手续要求
-/
def check_5263dfcf94ea_13 : Rule := ⟨"因特殊情况确需挖掘的，", .duty, "市人民政府批准", .approval, ""⟩
theorem rule_5263dfcf94ea_13 (e : Evidence) :
    review check_5263dfcf94ea_13 e = .satisfied ↔ completed check_5263dfcf94ea_13 e :=
  completed_iff check_5263dfcf94ea_13 e
example : tests check_5263dfcf94ea_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
