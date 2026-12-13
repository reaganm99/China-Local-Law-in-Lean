import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第五十一条（节选）　拼、组装的机动车或者已达到报废标准的机动车上道路行驶发生交通事故的，其车辆损失不计入交通事故财产损失赔偿范围。
明列前提下的赔偿和致损归属核对
-/
def check_e83476478a4d_51 : Rule :=
  ⟨"拼、组装的机动车或者已达到报废标准的机动车上道路行驶发生交通事故的", "其车辆损失不计入交通事故财产损失赔偿范围", .compensate⟩
theorem rule_e83476478a4d_51 (e : Evidence) :
    inspectCase check_e83476478a4d_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_51.situation = .yes ∧ e.responseScope check_e83476478a4d_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_51.branch e = .yes ∧
    e.record check_e83476478a4d_51.branch check_e83476478a4d_51.response = .yes :=
  documented_iff check_e83476478a4d_51 e
example : tests check_e83476478a4d_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第七十六条（节选）　其他机动车未按照规定期限进行安全技术检验的，对车辆所有人或者管理人处200元罚款。
明列前提下的处罚条件及认定核对
-/
def check_e83476478a4d_76 : Rule :=
  ⟨"其他机动车未按照规定期限进行安全技术检验的", "对车辆所有人或者管理人处200元罚款", .impose⟩
theorem rule_e83476478a4d_76 (e : Evidence) :
    inspectCase check_e83476478a4d_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e83476478a4d_76.situation = .yes ∧ e.responseScope check_e83476478a4d_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e83476478a4d_76.branch e = .yes ∧
    e.record check_e83476478a4d_76.branch check_e83476478a4d_76.response = .yes :=
  documented_iff check_e83476478a4d_76 e
example : tests check_e83476478a4d_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十七条（节选）　在海上搜救行动中救助人命的同时，参加海上搜救的单位或者个人对遇险船舶、设施、航空器或者其他财产实施救助的，按照有关规定办理。
明列前提下的处理依据转引核对
-/
def check_40a5c8f5e54a_47 : Rule :=
  ⟨"在海上搜救行动中救助人命的同时，参加海上搜救的单位或者个人对遇险船舶、设施、航空器或者其他财产实施救助的", "按照有关规定办理", .refer⟩
theorem rule_40a5c8f5e54a_47 (e : Evidence) :
    inspectCase check_40a5c8f5e54a_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_40a5c8f5e54a_47.situation = .yes ∧ e.responseScope check_40a5c8f5e54a_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_40a5c8f5e54a_47.branch e = .yes ∧
    e.record check_40a5c8f5e54a_47.branch check_40a5c8f5e54a_47.response = .yes :=
  documented_iff check_40a5c8f5e54a_47 e
example : tests check_40a5c8f5e54a_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第十二条（节选）　确因大型活动医疗急救保障工作需要调用的，按照本省有关规定执行。
明列前提下的处理依据转引核对
-/
def check_8e86b1c274aa_12 : Rule :=
  ⟨"确因大型活动医疗急救保障工作需要调用的", "按照本省有关规定执行", .refer⟩
theorem rule_8e86b1c274aa_12 (e : Evidence) :
    inspectCase check_8e86b1c274aa_12 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e86b1c274aa_12.situation = .yes ∧ e.responseScope check_8e86b1c274aa_12.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e86b1c274aa_12.branch e = .yes ∧
    e.record check_8e86b1c274aa_12.branch check_8e86b1c274aa_12.response = .yes :=
  documented_iff check_8e86b1c274aa_12 e
example : tests check_8e86b1c274aa_12 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
