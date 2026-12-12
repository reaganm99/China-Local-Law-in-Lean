import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第十七条（节选）　因教学、科研需要采集物种标本的，应当经三山南山风景区管理机构同意，
必经手续要求
-/
def check_16454eef4f5d_17 : Rule := ⟨"因教学、科研需要采集物种标本的，", .duty, "三山南山风景区管理机构同意", .consent, ""⟩
theorem rule_16454eef4f5d_17 (e : Evidence) :
    review check_16454eef4f5d_17 e = .satisfied ↔ completed check_16454eef4f5d_17 e :=
  completed_iff check_16454eef4f5d_17 e
example : tests check_16454eef4f5d_17 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
