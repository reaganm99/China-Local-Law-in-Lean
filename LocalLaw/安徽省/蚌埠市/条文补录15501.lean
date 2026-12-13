import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《蚌埠市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6ffca5a80b39
原文节选
第三十一条（节选）　城市管理行政执法、公安机关交通管理等有关管理部门及其工作人员违反本条例规定，在停车设施规划、建设、管理和停车行为管理等活动中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_ee42c72bc1f9_31 : Rule :=
  ⟨"城市管理行政执法、公安机关交通管理等有关管理部门及其工作人员违反本条例规定，在停车设施规划、建设、管理和停车行为管理等活动中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ee42c72bc1f9_31 (e : Evidence) :
    inspectCase check_ee42c72bc1f9_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee42c72bc1f9_31.situation = .yes ∧ e.responseScope check_ee42c72bc1f9_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee42c72bc1f9_31.branch e = .yes ∧
    e.record check_ee42c72bc1f9_31.branch check_ee42c72bc1f9_31.response = .yes :=
  documented_iff check_ee42c72bc1f9_31 e
example : tests check_ee42c72bc1f9_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
