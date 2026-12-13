import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第五十五条（节选）　对物业服务人违反第三十一条规定，将物业管理区域全部物业服务一并委托给其他单位或者个人，或者将全部物业服务支解后分别转委托给第三人的，处委托合同价款百分之三十以上百分之五十以下的罚款。
处罚条件及认定核对
-/
def check_964f80f2700f_55 : Rule :=
  ⟨"对物业服务人违反第三十一条规定，将物业管理区域全部物业服务一并委托给其他单位或者个人，或者将全部物业服务支解后分别转委托给第三人的", "处委托合同价款百分之三十以上百分之五十以下的罚款", .impose⟩
theorem rule_964f80f2700f_55 (e : Evidence) :
    inspectCase check_964f80f2700f_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_964f80f2700f_55.situation = .yes ∧ e.responseScope check_964f80f2700f_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_964f80f2700f_55.branch e = .yes ∧
    e.record check_964f80f2700f_55.branch check_964f80f2700f_55.response = .yes :=
  documented_iff check_964f80f2700f_55 e
example : tests check_964f80f2700f_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
