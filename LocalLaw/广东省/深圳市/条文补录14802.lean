import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第三十八条（节选）　造成不良后果的，对有关责任人员应当给予行政处分；构成犯罪的，依法追究刑事责任；给当事人造成损失的，委托机关应当予以赔偿。
处分对象及认定核对
-/
def check_ea2de79a9e9e_38 : Rule :=
  ⟨"造成不良后果的", "对有关责任人员应当给予行政处分", .discipline⟩
theorem rule_ea2de79a9e9e_38 (e : Evidence) :
    inspectCase check_ea2de79a9e9e_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea2de79a9e9e_38.situation = .yes ∧ e.responseScope check_ea2de79a9e9e_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea2de79a9e9e_38.branch e = .yes ∧
    e.record check_ea2de79a9e9e_38.branch check_ea2de79a9e9e_38.response = .yes :=
  documented_iff check_ea2de79a9e9e_38 e
example : tests check_ea2de79a9e9e_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
