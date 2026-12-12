import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三十三条（节选）　改变历史建筑的使用性质，应当经市、区建设主管部门会同同级自然资源主管部门、文物主管部门批准，
必经手续要求
-/
def check_998ca2410280_33 : Rule := ⟨"改变历史建筑的使用性质，", .duty, "市、区建设主管部门会同同级自然资源主管部门、文物主管部门批准", .approval, ""⟩
theorem rule_998ca2410280_33 (e : Evidence) :
    review check_998ca2410280_33 e = .satisfied ↔ completed check_998ca2410280_33 e :=
  completed_iff check_998ca2410280_33 e
example : tests check_998ca2410280_33 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
