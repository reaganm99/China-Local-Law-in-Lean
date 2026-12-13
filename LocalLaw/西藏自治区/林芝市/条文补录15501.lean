import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《林芝市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2032c4dc6869
原文节选
第二十七条（节选）　文化和旅游、公安、市场监督管理、消防救援等有关部门不履行法定职责，或者滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_1a0c1522651b_27 : Rule :=
  ⟨"文化和旅游、公安、市场监督管理、消防救援等有关部门不履行法定职责，或者滥用职权、玩忽职守、徇私舞弊的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_1a0c1522651b_27 (e : Evidence) :
    inspectCase check_1a0c1522651b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1a0c1522651b_27.situation = .yes ∧ e.responseScope check_1a0c1522651b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1a0c1522651b_27.branch e = .yes ∧
    e.record check_1a0c1522651b_27.branch check_1a0c1522651b_27.response = .yes :=
  documented_iff check_1a0c1522651b_27 e
example : tests check_1a0c1522651b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
