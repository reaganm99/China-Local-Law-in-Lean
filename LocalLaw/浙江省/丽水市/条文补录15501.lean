import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第二十七条（节选）　违反本条例第十三条第一项规定，机动车不按停车位的指示方向停放的，由公安机关交通管理部门或者综合行政执法部门按照规定职责处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7526da03158f_27 : Rule :=
  ⟨"违反本条例第十三条第一项规定，机动车不按停车位的指示方向停放的", "由公安机关交通管理部门或者综合行政执法部门按照规定职责处五十元罚款", .impose⟩
theorem rule_7526da03158f_27 (e : Evidence) :
    inspectCase check_7526da03158f_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7526da03158f_27.situation = .yes ∧ e.responseScope check_7526da03158f_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7526da03158f_27.branch e = .yes ∧
    e.record check_7526da03158f_27.branch check_7526da03158f_27.response = .yes :=
  documented_iff check_7526da03158f_27 e
example : tests check_7526da03158f_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
