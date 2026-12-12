import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第十一条（节选）　单位和个人在城市建筑物、设施上张挂、张贴宣传品等，须经市容环境卫生行政主管部门或者其他有关部门批准。
必经手续要求
-/
def check_2aaf9b5d74ea_11 : Rule := ⟨"单位和个人在城市建筑物、设施上张挂、张贴宣传品等，", .duty, "市容环境卫生行政主管部门或者其他有关部门批准", .approval, ""⟩
theorem rule_2aaf9b5d74ea_11 (e : Evidence) :
    review check_2aaf9b5d74ea_11 e = .satisfied ↔ completed check_2aaf9b5d74ea_11 e :=
  completed_iff check_2aaf9b5d74ea_11 e
example : tests check_2aaf9b5d74ea_11 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
