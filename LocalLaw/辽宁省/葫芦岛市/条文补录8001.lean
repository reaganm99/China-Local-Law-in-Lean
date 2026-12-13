import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第十六条（节选）　本市行政区域内均为火葬区，禁止土葬，国家另有规定的除外。
另有规定例外核对
-/
def check_2973d5493536_16 : Rule :=
  ⟨"本市行政区域内均为火葬区，禁止土葬，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_2973d5493536_16 (e : Evidence) :
    review check_2973d5493536_16 e = branch check_2973d5493536_16 ↔ matched check_2973d5493536_16 e :=
  branch_iff check_2973d5493536_16 e
example : tests check_2973d5493536_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
