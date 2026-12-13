import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第三十三条（节选）　阻碍市容环境卫生主管部门、综合行政执法部门和其他有关主管部门工作人员依法执行职务，或者侮辱、伤害正在执行公务的工作人员，构成违反治安管理行为的，由公安机关依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_982e4f2c8726_33 : Rule :=
  ⟨"阻碍市容环境卫生主管部门、综合行政执法部门和其他有关主管部门工作人员依法执行职务，或者侮辱、伤害正在执行公务的工作人员，构成违反治安管理行为的", "由公安机关依法予以处罚", .impose⟩
theorem rule_982e4f2c8726_33 (e : Evidence) :
    inspectCase check_982e4f2c8726_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_982e4f2c8726_33.situation = .yes ∧ e.responseScope check_982e4f2c8726_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_982e4f2c8726_33.branch e = .yes ∧
    e.record check_982e4f2c8726_33.branch check_982e4f2c8726_33.response = .yes :=
  documented_iff check_982e4f2c8726_33 e
example : tests check_982e4f2c8726_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
