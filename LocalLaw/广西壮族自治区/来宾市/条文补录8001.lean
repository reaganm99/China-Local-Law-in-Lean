import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第三十八条（节选）　法律另有规定的除外。
另有规定例外核对
-/
def check_657404751534_38 : Rule :=
  ⟨"", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_657404751534_38 (e : Evidence) :
    review check_657404751534_38 e = branch check_657404751534_38 ↔ matched check_657404751534_38 e :=
  branch_iff check_657404751534_38 e
example : tests check_657404751534_38 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
