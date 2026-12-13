import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、法规已设定处罚的，从其规定。
处理依据转引核对
-/
def check_bc6261e59dc5_49 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已设定处罚的", "从其规定", .refer⟩
theorem rule_bc6261e59dc5_49 (e : Evidence) :
    inspectCase check_bc6261e59dc5_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc6261e59dc5_49.situation = .yes ∧ e.responseScope check_bc6261e59dc5_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc6261e59dc5_49.branch e = .yes ∧
    e.record check_bc6261e59dc5_49.branch check_bc6261e59dc5_49.response = .yes :=
  documented_iff check_bc6261e59dc5_49 e
example : tests check_bc6261e59dc5_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第二十二条（节选）　设计单位违反本条例第九条第二款规定，未按照海绵城市相关技术标准进行设计，致使项目不符合海绵城市建设要求造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_d0f5bd8db979_22 : Rule :=
  ⟨"设计单位违反本条例第九条第二款规定，未按照海绵城市相关技术标准进行设计，致使项目不符合海绵城市建设要求造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_d0f5bd8db979_22 (e : Evidence) :
    inspectCase check_d0f5bd8db979_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d0f5bd8db979_22.situation = .yes ∧ e.responseScope check_d0f5bd8db979_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d0f5bd8db979_22.branch e = .yes ∧
    e.record check_d0f5bd8db979_22.branch check_d0f5bd8db979_22.response = .yes :=
  documented_iff check_d0f5bd8db979_22 e
example : tests check_d0f5bd8db979_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
