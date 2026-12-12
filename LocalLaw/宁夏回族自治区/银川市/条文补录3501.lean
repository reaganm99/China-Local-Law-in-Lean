import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二十四条（节选）　建设乡（镇）村企业或者村庄基础设施、公共设施，需要使用农民集体所有的土地，须经村民会议或者村民代表会议讨论同意，
必经手续要求
-/
def check_1b8f1ea5abd0_24 : Rule := ⟨"建设乡（镇）村企业或者村庄基础设施、公共设施，需要使用农民集体所有的土地，", .duty, "村民会议或者村民代表会议讨论同意", .consent, ""⟩
theorem rule_1b8f1ea5abd0_24 (e : Evidence) :
    review check_1b8f1ea5abd0_24 e = .satisfied ↔ completed check_1b8f1ea5abd0_24 e :=
  completed_iff check_1b8f1ea5abd0_24 e
example : tests check_1b8f1ea5abd0_24 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第二十条（节选）　燃气经营企业停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地燃气管理部门报告，经批准方可停业、歇业。
事前手续条件分支
-/
def check_874ad26f884a_20 : Rule := ⟨"燃气经营企业停业、歇业的，应当事先对其供气范围内的燃气用户的正常用气作出妥善安排，并在九十个工作日前向所在地燃气管理部门报告，", .prerequisite, "批准", .approval, "停业、歇业"⟩
theorem rule_874ad26f884a_20 (e : Evidence) :
    review check_874ad26f884a_20 e = .satisfied ↔ completed check_874ad26f884a_20 e :=
  completed_iff check_874ad26f884a_20 e
example : tests check_874ad26f884a_20 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
