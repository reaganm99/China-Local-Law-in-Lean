import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第二十三条（节选）　因建设或者其他特殊需要临时占用城市绿化用地，应当经市、县（区）人民政府绿化主管部门同意，
必经手续要求
-/
def check_97f37fe3d4c7_23 : Rule := ⟨"因建设或者其他特殊需要临时占用城市绿化用地，", .duty, "市、县（区）人民政府绿化主管部门同意", .consent, ""⟩
theorem rule_97f37fe3d4c7_23 (e : Evidence) :
    review check_97f37fe3d4c7_23 e = .satisfied ↔ completed check_97f37fe3d4c7_23 e :=
  completed_iff check_97f37fe3d4c7_23 e
example : tests check_97f37fe3d4c7_23 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
