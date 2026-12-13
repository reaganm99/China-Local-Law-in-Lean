import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第十七条（节选）　除法律另有规定外，召开村民会议，应当有本村十八周岁以上村民的过半数或者本村三分之二以上的户的代表参加，并且应当经到会人员的过半数通过。
另有规定例外核对
-/
def check_598401ebae92_17 : Rule :=
  ⟨"除", "法律另有规定", "外，召开村民会议，应当有本村十八周岁以上村民的过半数或者本村三分之二以上的户的代表参加，并且应当经到会人员的过半数通过", .law, [], false⟩
theorem rule_598401ebae92_17 (e : Evidence) :
    review check_598401ebae92_17 e = branch check_598401ebae92_17 ↔ matched check_598401ebae92_17 e :=
  branch_iff check_598401ebae92_17 e
example : tests check_598401ebae92_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
