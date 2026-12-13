import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第二条（节选）　导盲犬、搜救犬和科研机构、动物园、专业表演团队等单位因特殊需要饲养犬只的管理，法律、法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_9ff6b7dfdd39_2 : Rule :=
  ⟨"导盲犬、搜救犬和科研机构、动物园、专业表演团队等单位因特殊需要饲养犬只的管理，", "法律、法规另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_9ff6b7dfdd39_2 (e : Evidence) :
    review check_9ff6b7dfdd39_2 e = branch check_9ff6b7dfdd39_2 ↔ matched check_9ff6b7dfdd39_2 e :=
  branch_iff check_9ff6b7dfdd39_2 e
example : tests check_9ff6b7dfdd39_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四十二条（节选）　违反本条例规定的行为，法律法规对其法律责任已有规定的，适用其规定。
另有规定援引核对
-/
def check_fe26c23acc48_42 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规对其法律责任已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_fe26c23acc48_42 (e : Evidence) :
    review check_fe26c23acc48_42 e = branch check_fe26c23acc48_42 ↔ matched check_fe26c23acc48_42 e :=
  branch_iff check_fe26c23acc48_42 e
example : tests check_fe26c23acc48_42 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
