import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第五十三条（节选）　市、县（区）供热用热行政主管部门和市供热用热管理机构以及其他从事与供热管理工作有关的国家工作人员在供热管理工作中玩忽职守、滥用职权、徇私舞弊的，由其所在单位或上级机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_196f303b1151_53 : Rule :=
  ⟨"市、县（区）供热用热行政主管部门和市供热用热管理机构以及其他从事与供热管理工作有关的国家工作人员在供热管理工作中玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或上级机关给予行政处分", .discipline⟩
theorem rule_196f303b1151_53 (e : Evidence) :
    inspectCase check_196f303b1151_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_196f303b1151_53.situation = .yes ∧ e.responseScope check_196f303b1151_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_196f303b1151_53.branch e = .yes ∧
    e.record check_196f303b1151_53.branch check_196f303b1151_53.response = .yes :=
  documented_iff check_196f303b1151_53 e
example : tests check_196f303b1151_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
