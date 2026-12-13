import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第七十条（节选）　违反本条例第十三条第一款、第十四条第一款、第十五条规定，供水设施建设、竣工验收不符合相关规定的，由供水、住房和城乡建设等行政管理部门依照《建设工程质量管理条例》《建设工程勘察设计管理条例》的有关规定予以处罚。
处罚条件及认定核对
-/
def check_4e2181b9fd90_70 : Rule :=
  ⟨"违反本条例第十三条第一款、第十四条第一款、第十五条规定，供水设施建设、竣工验收不符合相关规定的", "由供水、住房和城乡建设等行政管理部门依照《建设工程质量管理条例》《建设工程勘察设计管理条例》的有关规定予以处罚", .impose⟩
theorem rule_4e2181b9fd90_70 (e : Evidence) :
    inspectCase check_4e2181b9fd90_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e2181b9fd90_70.situation = .yes ∧ e.responseScope check_4e2181b9fd90_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e2181b9fd90_70.branch e = .yes ∧
    e.record check_4e2181b9fd90_70.branch check_4e2181b9fd90_70.response = .yes :=
  documented_iff check_4e2181b9fd90_70 e
example : tests check_4e2181b9fd90_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
