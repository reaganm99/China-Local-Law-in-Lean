import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第四十一条（节选）　停放机动车违反法律、法规规定，妨碍其他车辆、行人通行的，依照《中华人民共和国道路交通安全法》《福建省实施〈中华人民共和国道路交通安全法〉办法》等规定予以处罚。
处理依据转引核对
-/
def check_6e514d429798_41 : Rule :=
  ⟨"停放机动车违反法律、法规规定，妨碍其他车辆、行人通行的", "依照《中华人民共和国道路交通安全法》《福建省实施〈中华人民共和国道路交通安全法〉办法》等规定予以处罚", .refer⟩
theorem rule_6e514d429798_41 (e : Evidence) :
    inspectCase check_6e514d429798_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e514d429798_41.situation = .yes ∧ e.responseScope check_6e514d429798_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e514d429798_41.branch e = .yes ∧
    e.record check_6e514d429798_41.branch check_6e514d429798_41.response = .yes :=
  documented_iff check_6e514d429798_41 e
example : tests check_6e514d429798_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第三十二条（节选）　违反本条例第十七条第三款规定，施工单位不按照工程设计文件或者施工技术标准进行施工的，由住房和城乡建设部门处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。
处罚条件及认定核对
-/
def check_3b8c7ecd69cf_32 : Rule :=
  ⟨"违反本条例第十七条第三款规定，施工单位不按照工程设计文件或者施工技术标准进行施工的", "由住房和城乡建设部门处工程合同价款百分之二以上百分之四以下的罚款", .impose⟩
theorem rule_3b8c7ecd69cf_32 (e : Evidence) :
    inspectCase check_3b8c7ecd69cf_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b8c7ecd69cf_32.situation = .yes ∧ e.responseScope check_3b8c7ecd69cf_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b8c7ecd69cf_32.branch e = .yes ∧
    e.record check_3b8c7ecd69cf_32.branch check_3b8c7ecd69cf_32.response = .yes :=
  documented_iff check_3b8c7ecd69cf_32 e
example : tests check_3b8c7ecd69cf_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
