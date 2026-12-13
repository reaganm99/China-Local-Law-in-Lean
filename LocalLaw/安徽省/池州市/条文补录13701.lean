import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第三十八条（节选）　文化旅游主管部门和其他有关部门及其工作人员在古建筑保护工作中滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_d8df5b731ae0_38 : Rule :=
  ⟨"文化旅游主管部门和其他有关部门及其工作人员在古建筑保护工作中滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_d8df5b731ae0_38 (e : Evidence) :
    inspectCase check_d8df5b731ae0_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8df5b731ae0_38.situation = .yes ∧ e.responseScope check_d8df5b731ae0_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8df5b731ae0_38.branch e = .yes ∧
    e.record check_d8df5b731ae0_38.branch check_d8df5b731ae0_38.response = .yes :=
  documented_iff check_d8df5b731ae0_38 e
example : tests check_d8df5b731ae0_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
