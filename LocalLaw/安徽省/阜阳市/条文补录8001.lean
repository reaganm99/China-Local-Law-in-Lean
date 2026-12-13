import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第十五条（节选）　除法律、法规另有规定外，市场主体有权自主决定加入或者退出行业协会商会等社会组织，任何单位和个人不得干预。
另有规定例外核对
-/
def check_3c6a2eefc720_15 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，市场主体有权自主决定加入或者退出行业协会商会等社会组织，任何单位和个人不得干预", .law, [.regulation], false⟩
theorem rule_3c6a2eefc720_15 (e : Evidence) :
    review check_3c6a2eefc720_15 e = branch check_3c6a2eefc720_15 ↔ matched check_3c6a2eefc720_15 e :=
  branch_iff check_3c6a2eefc720_15 e
example : tests check_3c6a2eefc720_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
