import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第四十八条（节选）　市、县区住房和城乡建设行政主管部门及其他相关行政主管部门的工作人员及街道办事处、乡镇人民政府、社区居民委员会的工作人员在物业管理工作中滥用职权、徇私舞弊、玩忽职守的，由本级人民政府和有关单位依法追究法律责任。
追责前提及认定核对
-/
def check_a5538cdc7801_48 : Rule :=
  ⟨"市、县区住房和城乡建设行政主管部门及其他相关行政主管部门的工作人员及街道办事处、乡镇人民政府、社区居民委员会的工作人员在物业管理工作中滥用职权、徇私舞弊、玩忽职守的", "由本级人民政府和有关单位依法追究法律责任", .liability⟩
theorem rule_a5538cdc7801_48 (e : Evidence) :
    inspectCase check_a5538cdc7801_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a5538cdc7801_48.situation = .yes ∧ e.responseScope check_a5538cdc7801_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a5538cdc7801_48.branch e = .yes ∧
    e.record check_a5538cdc7801_48.branch check_a5538cdc7801_48.response = .yes :=
  documented_iff check_a5538cdc7801_48 e
example : tests check_a5538cdc7801_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
