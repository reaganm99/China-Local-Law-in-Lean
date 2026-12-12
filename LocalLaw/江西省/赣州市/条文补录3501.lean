import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十一条（节选）　临街门店的经营者或者产权人应当保持门前干净整洁，协助维护市容秩序，爱护花草树木和市政公用设施，未经批准不得占道经营。
未办手续禁止分支
-/
def check_cbe634df6daf_31 : Rule := ⟨"临街门店的经营者或者产权人应当保持门前干净整洁，协助维护市容秩序，爱护花草树木和市政公用设施，", .prohibition, "批准", .approval, "占道经营"⟩
theorem rule_cbe634df6daf_31 (e : Evidence) :
    review check_cbe634df6daf_31 e = .satisfied ↔ completed check_cbe634df6daf_31 e :=
  completed_iff check_cbe634df6daf_31 e
example : tests check_cbe634df6daf_31 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第八条（节选）　预留的燃气设施建设用地，未经依法批准不得改变用途。
未办手续禁止分支
-/
def check_0193af348d4b_8 : Rule := ⟨"预留的燃气设施建设用地，", .prohibition, "依法批准", .approval, "改变用途"⟩
theorem rule_0193af348d4b_8 (e : Evidence) :
    review check_0193af348d4b_8 e = .satisfied ↔ completed check_0193af348d4b_8 e :=
  completed_iff check_0193af348d4b_8 e
example : tests check_0193af348d4b_8 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
