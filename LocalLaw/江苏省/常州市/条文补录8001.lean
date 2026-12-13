import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第二十条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_1b1079f1390b_20 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_1b1079f1390b_20 (e : Evidence) :
    review check_1b1079f1390b_20 e = branch check_1b1079f1390b_20 ↔ matched check_1b1079f1390b_20 e :=
  branch_iff check_1b1079f1390b_20 e
example : tests check_1b1079f1390b_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第二条（节选）　法律、法规对森林、湿地、自然保护区、风景名胜区等另有规定的，适用其规定。
另有规定援引核对
-/
def check_262b98132db9_2 : Rule :=
  ⟨"", "法律、法规对森林、湿地、自然保护区、风景名胜区等另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_262b98132db9_2 (e : Evidence) :
    review check_262b98132db9_2 e = branch check_262b98132db9_2 ↔ matched check_262b98132db9_2 e :=
  branch_iff check_262b98132db9_2 e
example : tests check_262b98132db9_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
