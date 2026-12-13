import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《洛阳市专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f123b730ea
原文节选
第二十八条（节选）　当事人另有约定的除外。
另有约定例外核对
-/
def check_a1bbd7e17e95_28 : Rule :=
  ⟨"", "当事人另有约定", "的除外", .agreement, [], false⟩
theorem rule_a1bbd7e17e95_28 (e : Evidence) :
    review check_a1bbd7e17e95_28 e = branch check_a1bbd7e17e95_28 ↔ matched check_a1bbd7e17e95_28 e :=
  branch_iff check_a1bbd7e17e95_28 e
example : tests check_a1bbd7e17e95_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第二十七条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_2c8faa8e105d_27 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_2c8faa8e105d_27 (e : Evidence) :
    review check_2c8faa8e105d_27 e = branch check_2c8faa8e105d_27 ↔ matched check_2c8faa8e105d_27 e :=
  branch_iff check_2c8faa8e105d_27 e
example : tests check_2c8faa8e105d_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
