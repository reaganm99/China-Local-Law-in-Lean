import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第三十五条（节选）　违反本条例规定的行为，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_0e8aec98c0c4_35 : Rule :=
  ⟨"违反本条例规定的行为", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_0e8aec98c0c4_35 (e : Evidence) :
    inspectCase check_0e8aec98c0c4_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e8aec98c0c4_35.situation = .yes ∧ e.responseScope check_0e8aec98c0c4_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e8aec98c0c4_35.branch e = .yes ∧
    e.record check_0e8aec98c0c4_35.branch check_0e8aec98c0c4_35.response = .yes :=
  documented_iff check_0e8aec98c0c4_35 e
example : tests check_0e8aec98c0c4_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十五条（节选）　物业服务人未按照规定公示相关信息的，由县（区）住房城乡建设行政主管部门责令限期改正。
责令事项及前提核对
-/
def check_445492ab2ce7_25 : Rule :=
  ⟨"物业服务人未按照规定公示相关信息的", "由县（区）住房城乡建设行政主管部门责令限期改正", .rectify⟩
theorem rule_445492ab2ce7_25 (e : Evidence) :
    inspectCase check_445492ab2ce7_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_445492ab2ce7_25.situation = .yes ∧ e.responseScope check_445492ab2ce7_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_445492ab2ce7_25.branch e = .yes ∧
    e.record check_445492ab2ce7_25.branch check_445492ab2ce7_25.response = .yes :=
  documented_iff check_445492ab2ce7_25 e
example : tests check_445492ab2ce7_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
