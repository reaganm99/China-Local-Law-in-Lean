import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第二十七条（节选）　公民、法人和其他组织，违反本条例规定的行为，有关法律法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_7b9782f5cf34_27 : Rule :=
  ⟨"公民、法人和其他组织，违反本条例规定的行为，有关法律法规规定处罚的", "从其规定", .refer⟩
theorem rule_7b9782f5cf34_27 (e : Evidence) :
    inspectCase check_7b9782f5cf34_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b9782f5cf34_27.situation = .yes ∧ e.responseScope check_7b9782f5cf34_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b9782f5cf34_27.branch e = .yes ∧
    e.record check_7b9782f5cf34_27.branch check_7b9782f5cf34_27.response = .yes :=
  documented_iff check_7b9782f5cf34_27 e
example : tests check_7b9782f5cf34_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第二十五条（节选）　各级人民政府及其有关部门在生活垃圾分类管理工作中不履行或者不正确履行职责的，对责任单位和相关责任人员依照法律法规和国家有关规定追究责任。
追责前提及认定核对
-/
def check_6b431ce82e03_25 : Rule :=
  ⟨"各级人民政府及其有关部门在生活垃圾分类管理工作中不履行或者不正确履行职责的", "对责任单位和相关责任人员依照法律法规和国家有关规定追究责任", .liability⟩
theorem rule_6b431ce82e03_25 (e : Evidence) :
    inspectCase check_6b431ce82e03_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6b431ce82e03_25.situation = .yes ∧ e.responseScope check_6b431ce82e03_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6b431ce82e03_25.branch e = .yes ∧
    e.record check_6b431ce82e03_25.branch check_6b431ce82e03_25.response = .yes :=
  documented_iff check_6b431ce82e03_25 e
example : tests check_6b431ce82e03_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
