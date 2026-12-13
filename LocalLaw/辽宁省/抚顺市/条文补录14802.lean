import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第二十四条（节选）　体育行政部门及其工作人员在体育市场管理工作中玩忽职守，滥用职权，徇私舞弊的，由其上级主管部门或者工作人员所在单位给予行政处分；造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_cb23beb2c0ac_24 : Rule :=
  ⟨"体育行政部门及其工作人员在体育市场管理工作中玩忽职守，滥用职权，徇私舞弊的", "由其上级主管部门或者工作人员所在单位给予行政处分", .discipline⟩
theorem rule_cb23beb2c0ac_24 (e : Evidence) :
    inspectCase check_cb23beb2c0ac_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb23beb2c0ac_24.situation = .yes ∧ e.responseScope check_cb23beb2c0ac_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb23beb2c0ac_24.branch e = .yes ∧
    e.record check_cb23beb2c0ac_24.branch check_cb23beb2c0ac_24.response = .yes :=
  documented_iff check_cb23beb2c0ac_24 e
example : tests check_cb23beb2c0ac_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
