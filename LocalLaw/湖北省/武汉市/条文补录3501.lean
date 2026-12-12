import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十六条（节选）　因管理养护或者其他需要通行的机动车、电动自行车，经运营单位同意后方可通行。
事前手续条件分支
-/
def check_423e666bec29_46 : Rule := ⟨"因管理养护或者其他需要通行的机动车、电动自行车，", .prerequisite, "运营单位同意", .consent, "通行"⟩
theorem rule_423e666bec29_46 (e : Evidence) :
    review check_423e666bec29_46 e = .satisfied ↔ completed check_423e666bec29_46 e :=
  completed_iff check_423e666bec29_46 e
example : tests check_423e666bec29_46 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
