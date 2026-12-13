import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第二十六条（节选）　市场主体和公民个人有权自主选择政务服务办理渠道，行政机关不得限定申请方式和办理渠道，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_7cdc6358b6c6_26 : Rule :=
  ⟨"市场主体和公民个人有权自主选择政务服务办理渠道，行政机关不得限定申请方式和办理渠道，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_7cdc6358b6c6_26 (e : Evidence) :
    review check_7cdc6358b6c6_26 e = branch check_7cdc6358b6c6_26 ↔ matched check_7cdc6358b6c6_26 e :=
  branch_iff check_7cdc6358b6c6_26 e
example : tests check_7cdc6358b6c6_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
