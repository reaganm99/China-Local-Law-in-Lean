import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第四十八条（节选）　违反本条例第三十条规定，砍伐或者移植古树名木的，责令停止违法行为，没收违法所得，处古树名木价值三倍以上五倍以下罚款。
责令事项及前提核对
-/
def check_3b4c1bf9b062_48 : Rule :=
  ⟨"违反本条例第三十条规定，砍伐或者移植古树名木的", "责令停止违法行为，没收违法所得，处古树名木价值三倍以上五倍以下罚款", .rectify⟩
theorem rule_3b4c1bf9b062_48 (e : Evidence) :
    inspectCase check_3b4c1bf9b062_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b4c1bf9b062_48.situation = .yes ∧ e.responseScope check_3b4c1bf9b062_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b4c1bf9b062_48.branch e = .yes ∧
    e.record check_3b4c1bf9b062_48.branch check_3b4c1bf9b062_48.response = .yes :=
  documented_iff check_3b4c1bf9b062_48 e
example : tests check_3b4c1bf9b062_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
