import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第三十五条（节选）　阻碍养犬管理相关部门工作人员依法执行职务，构成违反治安管理行为的，依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_4442d830991b_35 : Rule :=
  ⟨"阻碍养犬管理相关部门工作人员依法执行职务，构成违反治安管理行为的", "依法给予治安管理处罚", .impose⟩
theorem rule_4442d830991b_35 (e : Evidence) :
    inspectCase check_4442d830991b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4442d830991b_35.situation = .yes ∧ e.responseScope check_4442d830991b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4442d830991b_35.branch e = .yes ∧
    e.record check_4442d830991b_35.branch check_4442d830991b_35.response = .yes :=
  documented_iff check_4442d830991b_35 e
example : tests check_4442d830991b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
