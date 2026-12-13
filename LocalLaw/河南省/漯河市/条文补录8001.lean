import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第五十四条（节选）　接到市、县人民政府查处违法建设行为的协助通知后，供水、供电、供气等单位应当停止为违法建筑物、构筑物、设施提供相关服务,法律、法规另有规定的除外；
另有规定例外核对
-/
def check_a828623c4362_54 : Rule :=
  ⟨"接到市、县人民政府查处违法建设行为的协助通知后，供水、供电、供气等单位应当停止为违法建筑物、构筑物、设施提供相关服务,", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_a828623c4362_54 (e : Evidence) :
    review check_a828623c4362_54 e = branch check_a828623c4362_54 ↔ matched check_a828623c4362_54 e :=
  branch_iff check_a828623c4362_54 e
example : tests check_a828623c4362_54 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
