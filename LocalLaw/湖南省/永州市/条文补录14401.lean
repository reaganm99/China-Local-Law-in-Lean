import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《永州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d
原文节选
第三十五条（节选）　违反本条例规定的行为，其他法律、法规已有处罚规定的，由相关行政管理部门依照其规定处罚。
处罚条件及认定核对
-/
def check_a45f5beba1f6_35 : Rule :=
  ⟨"违反本条例规定的行为，其他法律、法规已有处罚规定的", "由相关行政管理部门依照其规定处罚", .impose⟩
theorem rule_a45f5beba1f6_35 (e : Evidence) :
    inspectCase check_a45f5beba1f6_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a45f5beba1f6_35.situation = .yes ∧ e.responseScope check_a45f5beba1f6_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a45f5beba1f6_35.branch e = .yes ∧
    e.record check_a45f5beba1f6_35.branch check_a45f5beba1f6_35.response = .yes :=
  documented_iff check_a45f5beba1f6_35 e
example : tests check_a45f5beba1f6_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
