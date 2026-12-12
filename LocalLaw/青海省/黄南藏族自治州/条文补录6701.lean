import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第五条（节选）　禁止、限制不可降解一次性塑料制品工作应当遵循源头管控、综合治理、宣教并重、公众参与、有序推进的原则。
同一记录办理事项核对
-/
def check_1eb94c265baf_5 : Rule :=
  ⟨"禁止、限制不可降解一次性塑料制品工作应当", false, .actFollow, "源头管控、综合治理、宣教并重、公众参与、有序推进的原则"⟩
theorem rule_1eb94c265baf_5 (e : Evidence) :
    review check_1eb94c265baf_5 e = .matched ↔ backed check_1eb94c265baf_5 e :=
  matched_iff check_1eb94c265baf_5 e
example : tests check_1eb94c265baf_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第十六条（节选）　州、县（市）人民政府应当建立不可降解一次性塑料制品废弃物回收、利用、处理机制，
同一记录办理事项核对
-/
def check_1eb94c265baf_16 : Rule :=
  ⟨"州、县（市）人民政府应当", false, .actBuild, "不可降解一次性塑料制品废弃物回收、利用、处理机制"⟩
theorem rule_1eb94c265baf_16 (e : Evidence) :
    review check_1eb94c265baf_16 e = .matched ↔ backed check_1eb94c265baf_16 e :=
  matched_iff check_1eb94c265baf_16 e
example : tests check_1eb94c265baf_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第十五条（节选）　城乡社区应当建立健全议事决策、村（居）务公开和民主监督制度，
同一记录办理事项核对
-/
def check_d296dc6e4d52_15 : Rule :=
  ⟨"城乡社区应当", false, .actBuildAndImprove, "议事决策、村（居）务公开和民主监督制度"⟩
theorem rule_d296dc6e4d52_15 (e : Evidence) :
    review check_d296dc6e4d52_15 e = .matched ↔ backed check_d296dc6e4d52_15 e :=
  matched_iff check_d296dc6e4d52_15 e
example : tests check_d296dc6e4d52_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
