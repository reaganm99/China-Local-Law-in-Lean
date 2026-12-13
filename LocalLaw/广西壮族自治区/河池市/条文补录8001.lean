import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第十三条（节选）　天然优质饮用水资源开采实行取水许可和有偿使用制度，法律法规另有规定的除外。
另有规定例外核对
-/
def check_74554da5cc20_13 : Rule :=
  ⟨"天然优质饮用水资源开采实行取水许可和有偿使用制度，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_74554da5cc20_13 (e : Evidence) :
    review check_74554da5cc20_13 e = branch check_74554da5cc20_13 ↔ matched check_74554da5cc20_13 e :=
  branch_iff check_74554da5cc20_13 e
example : tests check_74554da5cc20_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
