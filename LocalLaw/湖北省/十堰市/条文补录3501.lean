import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第十五条（节选）　工程设计方案经依法批准后方可实施。
事前手续条件分支
-/
def check_9e6c0abf6ecb_15 : Rule := ⟨"工程设计方案", .prerequisite, "依法批准", .approval, "实施"⟩
theorem rule_9e6c0abf6ecb_15 (e : Evidence) :
    review check_9e6c0abf6ecb_15 e = .satisfied ↔ completed check_9e6c0abf6ecb_15 e :=
  completed_iff check_9e6c0abf6ecb_15 e
example : tests check_9e6c0abf6ecb_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第二十二条（节选）　武当山古建筑及建筑遗址的名称，未经法定程序批准，不得擅自更改。
未办手续禁止分支
-/
def check_9e6c0abf6ecb_22 : Rule := ⟨"武当山古建筑及建筑遗址的名称，", .prohibition, "法定程序批准", .approval, "擅自更改"⟩
theorem rule_9e6c0abf6ecb_22 (e : Evidence) :
    review check_9e6c0abf6ecb_22 e = .satisfied ↔ completed check_9e6c0abf6ecb_22 e :=
  completed_iff check_9e6c0abf6ecb_22 e
example : tests check_9e6c0abf6ecb_22 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第二十九条（节选）　燃气经营者停业、歇业的，应当事先对其供气范围内用户的正常用气制定安排方案，并在九十个工作日前向市或者县（市、区）燃气主管部门报告，经批准方可停业、歇业。
事前手续条件分支
-/
def check_0a8b83b4af27_29 : Rule := ⟨"燃气经营者停业、歇业的，应当事先对其供气范围内用户的正常用气制定安排方案，并在九十个工作日前向市或者县（市、区）燃气主管部门报告，", .prerequisite, "批准", .approval, "停业、歇业"⟩
theorem rule_0a8b83b4af27_29 (e : Evidence) :
    review check_0a8b83b4af27_29 e = .satisfied ↔ completed check_0a8b83b4af27_29 e :=
  completed_iff check_0a8b83b4af27_29 e
example : tests check_0a8b83b4af27_29 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
