import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第四十七条（节选）　市人民政府及交通运输主管部门、其他有关部门和城市公共交通企业的工作人员在城市公共交通工作中滥用职权、玩忽职守、徇私舞弊的，依法追究法律责任。
追责前提及认定核对
-/
def check_9eb9a0c108b6_47 : Rule :=
  ⟨"市人民政府及交通运输主管部门、其他有关部门和城市公共交通企业的工作人员在城市公共交通工作中滥用职权、玩忽职守、徇私舞弊的", "依法追究法律责任", .liability⟩
theorem rule_9eb9a0c108b6_47 (e : Evidence) :
    inspectCase check_9eb9a0c108b6_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9eb9a0c108b6_47.situation = .yes ∧ e.responseScope check_9eb9a0c108b6_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9eb9a0c108b6_47.branch e = .yes ∧
    e.record check_9eb9a0c108b6_47.branch check_9eb9a0c108b6_47.response = .yes :=
  documented_iff check_9eb9a0c108b6_47 e
example : tests check_9eb9a0c108b6_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第二十六条（节选）　对违反本条例规定的行为，依据有关法律、法规追究其责任。
处理依据转引核对
-/
def check_9ccd462ab41d_26 : Rule :=
  ⟨"对违反本条例规定的行为", "依据有关法律、法规追究其责任", .refer⟩
theorem rule_9ccd462ab41d_26 (e : Evidence) :
    inspectCase check_9ccd462ab41d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ccd462ab41d_26.situation = .yes ∧ e.responseScope check_9ccd462ab41d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ccd462ab41d_26.branch e = .yes ∧
    e.record check_9ccd462ab41d_26.branch check_9ccd462ab41d_26.response = .yes :=
  documented_iff check_9ccd462ab41d_26 e
example : tests check_9ccd462ab41d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
