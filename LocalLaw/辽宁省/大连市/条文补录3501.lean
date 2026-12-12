import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十六条（节选）　供热单位转让供热设施经营权的，应当向市供热行政主管部门提出申请，经批准后，方可按照法律法规有关规定办理转让手续；
事前手续条件分支
-/
def check_374104cb7bb5_16 : Rule := ⟨"供热单位转让供热设施经营权的，应当向市供热行政主管部门提出申请，", .prerequisite, "批准", .approval, "按照法律法规有关规定办理转让手续"⟩
theorem rule_374104cb7bb5_16 (e : Evidence) :
    review check_374104cb7bb5_16 e = .satisfied ↔ completed check_374104cb7bb5_16 e :=
  completed_iff check_374104cb7bb5_16 e
example : tests check_374104cb7bb5_16 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第三十五条（节选）　严格保护山系和独立山体原貌，未经依法批准，不得开挖山体。
未办手续禁止分支
-/
def check_320925f3caed_35 : Rule := ⟨"严格保护山系和独立山体原貌，", .prohibition, "依法批准", .approval, "开挖山体"⟩
theorem rule_320925f3caed_35 (e : Evidence) :
    review check_320925f3caed_35 e = .satisfied ↔ completed check_320925f3caed_35 e :=
  completed_iff check_320925f3caed_35 e
example : tests check_320925f3caed_35 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十一条（节选）　城乡规划确定的轨道交通设施用地，未经法定程序批准，不得改变其用途。
未办手续禁止分支
-/
def check_146540e08c10_11 : Rule := ⟨"城乡规划确定的轨道交通设施用地，", .prohibition, "法定程序批准", .approval, "改变其用途"⟩
theorem rule_146540e08c10_11 (e : Evidence) :
    review check_146540e08c10_11 e = .satisfied ↔ completed check_146540e08c10_11 e :=
  completed_iff check_146540e08c10_11 e
example : tests check_146540e08c10_11 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
