import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第三十条（节选）　城市绿化行政主管部门和城市绿地管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_ccc165c7283c_30 : Rule :=
  ⟨"城市绿化行政主管部门和城市绿地管理单位的工作人员玩忽职守、滥用职权、徇私舞弊的", "由其所在单位或者上级主管部门依法给予行政处分", .discipline⟩
theorem rule_ccc165c7283c_30 (e : Evidence) :
    inspectCase check_ccc165c7283c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccc165c7283c_30.situation = .yes ∧ e.responseScope check_ccc165c7283c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccc165c7283c_30.branch e = .yes ∧
    e.record check_ccc165c7283c_30.branch check_ccc165c7283c_30.response = .yes :=
  documented_iff check_ccc165c7283c_30 e
example : tests check_ccc165c7283c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
