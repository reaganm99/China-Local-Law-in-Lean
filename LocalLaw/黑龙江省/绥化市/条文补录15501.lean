import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第四十四条（节选）　任何单位和个人阻碍市容环境主管部门或者有关部门工作人员依法执行公务，侮辱、围攻、殴打执法人员或者破坏、损毁执法设备的，由公安部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_210b5451dcb0_44 : Rule :=
  ⟨"任何单位和个人阻碍市容环境主管部门或者有关部门工作人员依法执行公务，侮辱、围攻、殴打执法人员或者破坏、损毁执法设备的", "由公安部门依法予以处罚", .impose⟩
theorem rule_210b5451dcb0_44 (e : Evidence) :
    inspectCase check_210b5451dcb0_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_210b5451dcb0_44.situation = .yes ∧ e.responseScope check_210b5451dcb0_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_210b5451dcb0_44.branch e = .yes ∧
    e.record check_210b5451dcb0_44.branch check_210b5451dcb0_44.response = .yes :=
  documented_iff check_210b5451dcb0_44 e
example : tests check_210b5451dcb0_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
