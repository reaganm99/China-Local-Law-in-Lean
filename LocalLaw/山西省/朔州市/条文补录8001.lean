import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第二十九条（节选）　委托他人处置建筑垃圾的，应当承担处置费用，双方另有约定的除外。
另有约定例外核对
-/
def check_ed87aab0dcb2_29 : Rule :=
  ⟨"委托他人处置建筑垃圾的，应当承担处置费用，", "双方另有约定", "的除外", .agreement, [], false⟩
theorem rule_ed87aab0dcb2_29 (e : Evidence) :
    review check_ed87aab0dcb2_29 e = branch check_ed87aab0dcb2_29 ↔ matched check_ed87aab0dcb2_29 e :=
  branch_iff check_ed87aab0dcb2_29 e
example : tests check_ed87aab0dcb2_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
