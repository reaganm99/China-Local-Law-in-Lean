import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第二十七条（节选）　节约用水管理工作人员违反本条例违法行政的，由其所在单位或上级主管部门给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_e2be91c522d3_27 : Rule :=
  ⟨"节约用水管理工作人员违反本条例违法行政的", "由其所在单位或上级主管部门给予行政处分", .discipline⟩
theorem rule_e2be91c522d3_27 (e : Evidence) :
    inspectCase check_e2be91c522d3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2be91c522d3_27.situation = .yes ∧ e.responseScope check_e2be91c522d3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2be91c522d3_27.branch e = .yes ∧
    e.record check_e2be91c522d3_27.branch check_e2be91c522d3_27.response = .yes :=
  documented_iff check_e2be91c522d3_27 e
example : tests check_e2be91c522d3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
