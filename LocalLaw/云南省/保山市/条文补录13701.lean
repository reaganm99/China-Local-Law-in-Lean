import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第二十二条（节选）　对违反本条例规定的行为，依照有关法律法规规定予以处罚。
处理依据转引核对
-/
def check_84cd01a5f514_22 : Rule :=
  ⟨"对违反本条例规定的行为", "依照有关法律法规规定予以处罚", .refer⟩
theorem rule_84cd01a5f514_22 (e : Evidence) :
    inspectCase check_84cd01a5f514_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84cd01a5f514_22.situation = .yes ∧ e.responseScope check_84cd01a5f514_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84cd01a5f514_22.branch e = .yes ∧
    e.record check_84cd01a5f514_22.branch check_84cd01a5f514_22.response = .yes :=
  documented_iff check_84cd01a5f514_22 e
example : tests check_84cd01a5f514_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
