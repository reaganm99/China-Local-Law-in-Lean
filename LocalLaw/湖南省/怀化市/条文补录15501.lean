import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《怀化市民族民间医药保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c
原文节选
第二十条（节选）　民族民间医药从业人员在医疗活动中，造成人身、财产损害的，依法承担法律责任。
明示条件分句·追责前提及认定核对
-/
def check_64dc73caf45f_20 : Rule :=
  ⟨"民族民间医药从业人员在医疗活动中，造成人身、财产损害的", "依法承担法律责任", .liability⟩
theorem rule_64dc73caf45f_20 (e : Evidence) :
    inspectCase check_64dc73caf45f_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64dc73caf45f_20.situation = .yes ∧ e.responseScope check_64dc73caf45f_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64dc73caf45f_20.branch e = .yes ∧
    e.record check_64dc73caf45f_20.branch check_64dc73caf45f_20.response = .yes :=
  documented_iff check_64dc73caf45f_20 e
example : tests check_64dc73caf45f_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
