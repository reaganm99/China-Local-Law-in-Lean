import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《六安市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
原文节选
第二十五条（节选）　除法律、法规和规章另有规定外，同一行政执法部门对市场主体实施的多项检查能够合并进行的，应当合并进行；
另有规定例外核对
-/
def check_48e94eece620_25 : Rule :=
  ⟨"除", "法律、法规和规章另有规定", "外，同一行政执法部门对市场主体实施的多项检查能够合并进行的，应当合并进行", .law, [.regulation, .rules], false⟩
theorem rule_48e94eece620_25 (e : Evidence) :
    review check_48e94eece620_25 e = branch check_48e94eece620_25 ↔ matched check_48e94eece620_25 e :=
  branch_iff check_48e94eece620_25 e
example : tests check_48e94eece620_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
