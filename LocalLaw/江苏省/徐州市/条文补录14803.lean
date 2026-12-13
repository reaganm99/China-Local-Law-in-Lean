import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
原文节选
第五十条（节选）　房屋安全行政主管部门和相关主管部门工作人员在房屋使用安全管理过程中玩忽职守、滥用职权、徇私舞弊、索贿受贿的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_63d14417e4a3_50 : Rule :=
  ⟨"房屋安全行政主管部门和相关主管部门工作人员在房屋使用安全管理过程中玩忽职守、滥用职权、徇私舞弊、索贿受贿的", "依法给予处分", .discipline⟩
theorem rule_63d14417e4a3_50 (e : Evidence) :
    inspectCase check_63d14417e4a3_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_63d14417e4a3_50.situation = .yes ∧ e.responseScope check_63d14417e4a3_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_63d14417e4a3_50.branch e = .yes ∧
    e.record check_63d14417e4a3_50.branch check_63d14417e4a3_50.response = .yes :=
  documented_iff check_63d14417e4a3_50 e
example : tests check_63d14417e4a3_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
