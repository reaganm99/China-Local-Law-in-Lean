import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《延安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118
原文节选
第十一条（节选）　委托人使用财政性资金购买中介服务事项清单内、政府集中采购目录以外且未达到采购限额标准的中介服务项目的，应当通过网上中介服务平台公开选取与其无利害关系的中介服务机构，法律法规另有规定的除外。
另有规定例外核对
-/
def check_46148f3ee559_11 : Rule :=
  ⟨"委托人使用财政性资金购买中介服务事项清单内、政府集中采购目录以外且未达到采购限额标准的中介服务项目的，应当通过网上中介服务平台公开选取与其无利害关系的中介服务机构，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_46148f3ee559_11 (e : Evidence) :
    review check_46148f3ee559_11 e = branch check_46148f3ee559_11 ↔ matched check_46148f3ee559_11 e :=
  branch_iff check_46148f3ee559_11 e
example : tests check_46148f3ee559_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
