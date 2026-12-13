import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第二十二条（节选）　违反本条例规定，在引黄工程管理范围、保护范围，万家寨水库、头马营出水口至汾河水库的天然河道及汾河水库范围内，污染环境及水质的，由县级以上人民政府生态环境行政主管部门依照法律、法规的有关规定处罚。
处罚条件及认定核对
-/
def check_8e94426cd2ad_22 : Rule :=
  ⟨"违反本条例规定，在引黄工程管理范围、保护范围，万家寨水库、头马营出水口至汾河水库的天然河道及汾河水库范围内，污染环境及水质的", "由县级以上人民政府生态环境行政主管部门依照法律、法规的有关规定处罚", .impose⟩
theorem rule_8e94426cd2ad_22 (e : Evidence) :
    inspectCase check_8e94426cd2ad_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8e94426cd2ad_22.situation = .yes ∧ e.responseScope check_8e94426cd2ad_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8e94426cd2ad_22.branch e = .yes ∧
    e.record check_8e94426cd2ad_22.branch check_8e94426cd2ad_22.response = .yes :=
  documented_iff check_8e94426cd2ad_22 e
example : tests check_8e94426cd2ad_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第二十八条（节选）　违反本规定第十九条，中介机构因其出具报告的真实性和准确性有误，导致政府有关部门审核失误，造成国家利益、社会公共利益或者企业投资项目损失的，依法承担相应的法律责任。
追责前提及认定核对
-/
def check_b55ef44ffe1b_28 : Rule :=
  ⟨"违反本规定第十九条，中介机构因其出具报告的真实性和准确性有误，导致政府有关部门审核失误，造成国家利益、社会公共利益或者企业投资项目损失的", "依法承担相应的法律责任", .liability⟩
theorem rule_b55ef44ffe1b_28 (e : Evidence) :
    inspectCase check_b55ef44ffe1b_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b55ef44ffe1b_28.situation = .yes ∧ e.responseScope check_b55ef44ffe1b_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b55ef44ffe1b_28.branch e = .yes ∧
    e.record check_b55ef44ffe1b_28.branch check_b55ef44ffe1b_28.response = .yes :=
  documented_iff check_b55ef44ffe1b_28 e
example : tests check_b55ef44ffe1b_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第二十条（节选）　非因法定事由，中断供电、供水、供气、供热，给企业造成损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_375bd5577111_20 : Rule :=
  ⟨"非因法定事由，中断供电、供水、供气、供热，给企业造成损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_375bd5577111_20 (e : Evidence) :
    inspectCase check_375bd5577111_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_375bd5577111_20.situation = .yes ∧ e.responseScope check_375bd5577111_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_375bd5577111_20.branch e = .yes ∧
    e.record check_375bd5577111_20.branch check_375bd5577111_20.response = .yes :=
  documented_iff check_375bd5577111_20 e
example : tests check_375bd5577111_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第四十四条（节选）　违反本条例规定，涉及热用户供热设施的建设工程项目竣工验收时，建设单位未在五个工作日前书面通知供热单位参加的，由供热主管部门处三万元的罚款。
处罚条件及认定核对
-/
def check_e238e6cd1021_44 : Rule :=
  ⟨"违反本条例规定，涉及热用户供热设施的建设工程项目竣工验收时，建设单位未在五个工作日前书面通知供热单位参加的", "由供热主管部门处三万元的罚款", .impose⟩
theorem rule_e238e6cd1021_44 (e : Evidence) :
    inspectCase check_e238e6cd1021_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e238e6cd1021_44.situation = .yes ∧ e.responseScope check_e238e6cd1021_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e238e6cd1021_44.branch e = .yes ∧
    e.record check_e238e6cd1021_44.branch check_e238e6cd1021_44.response = .yes :=
  documented_iff check_e238e6cd1021_44 e
example : tests check_e238e6cd1021_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第三十条（节选）　违反本条例规定，农民专业合作社及其管理人员弄虚作假套取财政扶持项目资金的，由有关部门追缴其套取的财政扶持项目资金，并依法追究相关人员的法律责任。
追责前提及认定核对
-/
def check_ea300d78147b_30 : Rule :=
  ⟨"违反本条例规定，农民专业合作社及其管理人员弄虚作假套取财政扶持项目资金的", "由有关部门追缴其套取的财政扶持项目资金，并依法追究相关人员的法律责任", .liability⟩
theorem rule_ea300d78147b_30 (e : Evidence) :
    inspectCase check_ea300d78147b_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ea300d78147b_30.situation = .yes ∧ e.responseScope check_ea300d78147b_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ea300d78147b_30.branch e = .yes ∧
    e.record check_ea300d78147b_30.branch check_ea300d78147b_30.response = .yes :=
  documented_iff check_ea300d78147b_30 e
example : tests check_ea300d78147b_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四十一条（节选）　未按规定为农民工办理工伤保险或者不按时足额缴纳保险费的，由县级以上人民政府劳动和社会保障部门依法处罚。
处罚条件及认定核对
-/
def check_18d161dd8ce5_41 : Rule :=
  ⟨"未按规定为农民工办理工伤保险或者不按时足额缴纳保险费的", "由县级以上人民政府劳动和社会保障部门依法处罚", .impose⟩
theorem rule_18d161dd8ce5_41 (e : Evidence) :
    inspectCase check_18d161dd8ce5_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18d161dd8ce5_41.situation = .yes ∧ e.responseScope check_18d161dd8ce5_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18d161dd8ce5_41.branch e = .yes ∧
    e.record check_18d161dd8ce5_41.branch check_18d161dd8ce5_41.response = .yes :=
  documented_iff check_18d161dd8ce5_41 e
example : tests check_18d161dd8ce5_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第四十二条（节选）　劳务派遣单位和用工单位违反本条例规定的，由人力资源和社会保障部门依照劳动合同法第九十二条和劳动合同法实施条例第三十五条的规定予以处罚。
处罚条件及认定核对
-/
def check_7eb5d47f2ead_42 : Rule :=
  ⟨"劳务派遣单位和用工单位违反本条例规定的", "由人力资源和社会保障部门依照劳动合同法第九十二条和劳动合同法实施条例第三十五条的规定予以处罚", .impose⟩
theorem rule_7eb5d47f2ead_42 (e : Evidence) :
    inspectCase check_7eb5d47f2ead_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7eb5d47f2ead_42.situation = .yes ∧ e.responseScope check_7eb5d47f2ead_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7eb5d47f2ead_42.branch e = .yes ∧
    e.record check_7eb5d47f2ead_42.branch check_7eb5d47f2ead_42.response = .yes :=
  documented_iff check_7eb5d47f2ead_42 e
example : tests check_7eb5d47f2ead_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第五十九条（节选）　违反本办法规定，适龄儿童、少年的父母或者其他法定监护人无正当理由未依法送适龄儿童、少年入学接受义务教育的，由当地乡镇人民政府或者县级人民政府教育行政部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_2a9cad52974b_59 : Rule :=
  ⟨"违反本办法规定，适龄儿童、少年的父母或者其他法定监护人无正当理由未依法送适龄儿童、少年入学接受义务教育的", "由当地乡镇人民政府或者县级人民政府教育行政部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_2a9cad52974b_59 (e : Evidence) :
    inspectCase check_2a9cad52974b_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2a9cad52974b_59.situation = .yes ∧ e.responseScope check_2a9cad52974b_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2a9cad52974b_59.branch e = .yes ∧
    e.record check_2a9cad52974b_59.branch check_2a9cad52974b_59.response = .yes :=
  documented_iff check_2a9cad52974b_59 e
example : tests check_2a9cad52974b_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第四十一条（节选）　设区的市、县（市、区）人民政府违反土地管理法律、法规，或者落实国家和本省有关土地管理重大决策不力的，省自然资源督察机构可以下达督察意见书，依法向监察机关、任免机关等有关机关提出追究相关责任人责任的建议。
追责前提及认定核对
-/
def check_d2a70db78af1_41 : Rule :=
  ⟨"设区的市、县（市、区）人民政府违反土地管理法律、法规，或者落实国家和本省有关土地管理重大决策不力的", "省自然资源督察机构可以下达督察意见书，依法向监察机关、任免机关等有关机关提出追究相关责任人责任的建议", .liability⟩
theorem rule_d2a70db78af1_41 (e : Evidence) :
    inspectCase check_d2a70db78af1_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2a70db78af1_41.situation = .yes ∧ e.responseScope check_d2a70db78af1_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2a70db78af1_41.branch e = .yes ∧
    e.record check_d2a70db78af1_41.branch check_d2a70db78af1_41.response = .yes :=
  documented_iff check_d2a70db78af1_41 e
example : tests check_d2a70db78af1_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四十二条（节选）　拒绝、阻碍林业和草原执法人员和护林员依法履职的，依照有关规定予以处罚。
处理依据转引核对
-/
def check_06e6f8ea9e51_42 : Rule :=
  ⟨"拒绝、阻碍林业和草原执法人员和护林员依法履职的", "依照有关规定予以处罚", .refer⟩
theorem rule_06e6f8ea9e51_42 (e : Evidence) :
    inspectCase check_06e6f8ea9e51_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06e6f8ea9e51_42.situation = .yes ∧ e.responseScope check_06e6f8ea9e51_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06e6f8ea9e51_42.branch e = .yes ∧
    e.record check_06e6f8ea9e51_42.branch check_06e6f8ea9e51_42.response = .yes :=
  documented_iff check_06e6f8ea9e51_42 e
example : tests check_06e6f8ea9e51_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第四十三条（节选）　违反本办法有关规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_06e6f8ea9e51_43 : Rule :=
  ⟨"违反本办法有关规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_06e6f8ea9e51_43 (e : Evidence) :
    inspectCase check_06e6f8ea9e51_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06e6f8ea9e51_43.situation = .yes ∧ e.responseScope check_06e6f8ea9e51_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06e6f8ea9e51_43.branch e = .yes ∧
    e.record check_06e6f8ea9e51_43.branch check_06e6f8ea9e51_43.response = .yes :=
  documented_iff check_06e6f8ea9e51_43 e
example : tests check_06e6f8ea9e51_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十二条（节选）　机动车驾驶人将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的，处一千元罚款，可以并处吊销机动车驾驶证。
处罚条件及认定核对
-/
def check_4729a5747ba5_82 : Rule :=
  ⟨"机动车驾驶人将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的", "处一千元罚款，可以并处吊销机动车驾驶证", .impose⟩
theorem rule_4729a5747ba5_82 (e : Evidence) :
    inspectCase check_4729a5747ba5_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4729a5747ba5_82.situation = .yes ∧ e.responseScope check_4729a5747ba5_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4729a5747ba5_82.branch e = .yes ∧
    e.record check_4729a5747ba5_82.branch check_4729a5747ba5_82.response = .yes :=
  documented_iff check_4729a5747ba5_82 e
example : tests check_4729a5747ba5_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十九条（节选）　违反《中华人民共和国集会游行示威法》和本办法的，依法追究法律责任。
追责前提及认定核对
-/
def check_0e4272cdcfeb_29 : Rule :=
  ⟨"违反《中华人民共和国集会游行示威法》和本办法的", "依法追究法律责任", .liability⟩
theorem rule_0e4272cdcfeb_29 (e : Evidence) :
    inspectCase check_0e4272cdcfeb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e4272cdcfeb_29.situation = .yes ∧ e.responseScope check_0e4272cdcfeb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e4272cdcfeb_29.branch e = .yes ∧
    e.record check_0e4272cdcfeb_29.branch check_0e4272cdcfeb_29.response = .yes :=
  documented_iff check_0e4272cdcfeb_29 e
example : tests check_0e4272cdcfeb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第四十条（节选）　违反本条例规定，建设工程勘察、设计单位将所承担的建设工程勘察、设计转包或者违法分包的，责令改正，没收违法所得，处合同约定的勘察费、设计费百分之二十五以上百分之五十以下的罚款；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
责令事项及前提核对
-/
def check_b38087747f40_40 : Rule :=
  ⟨"违反本条例规定，建设工程勘察、设计单位将所承担的建设工程勘察、设计转包或者违法分包的", "责令改正，没收违法所得，处合同约定的勘察费、设计费百分之二十五以上百分之五十以下的罚款", .rectify⟩
theorem rule_b38087747f40_40 (e : Evidence) :
    inspectCase check_b38087747f40_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b38087747f40_40.situation = .yes ∧ e.responseScope check_b38087747f40_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b38087747f40_40.branch e = .yes ∧
    e.record check_b38087747f40_40.branch check_b38087747f40_40.response = .yes :=
  documented_iff check_b38087747f40_40 e
example : tests check_b38087747f40_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山西省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3
原文节选
第二十七条（节选）　被督导单位及其工作人员违反本条例规定，由教育督导机构依法追究责任，或者依法提出处分建议；涉嫌违法犯罪的，移交有关部门进行处理。
追责前提及认定核对
-/
def check_27bb3d4d71c2_27 : Rule :=
  ⟨"被督导单位及其工作人员违反本条例规定", "由教育督导机构依法追究责任，或者依法提出处分建议", .liability⟩
theorem rule_27bb3d4d71c2_27 (e : Evidence) :
    inspectCase check_27bb3d4d71c2_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27bb3d4d71c2_27.situation = .yes ∧ e.responseScope check_27bb3d4d71c2_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27bb3d4d71c2_27.branch e = .yes ∧
    e.record check_27bb3d4d71c2_27.branch check_27bb3d4d71c2_27.response = .yes :=
  documented_iff check_27bb3d4d71c2_27 e
example : tests check_27bb3d4d71c2_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第五十四条（节选）　违反本条例第二十七条第四款、第三十五条、第四十三条第一款、第四十四条第二款、第四十五条第一款规定的，由有关部门依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_d1eefdaebe9d_54 : Rule :=
  ⟨"违反本条例第二十七条第四款、第三十五条、第四十三条第一款、第四十四条第二款、第四十五条第一款规定的", "由有关部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_d1eefdaebe9d_54 (e : Evidence) :
    inspectCase check_d1eefdaebe9d_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d1eefdaebe9d_54.situation = .yes ∧ e.responseScope check_d1eefdaebe9d_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d1eefdaebe9d_54.branch e = .yes ∧
    e.record check_d1eefdaebe9d_54.branch check_d1eefdaebe9d_54.response = .yes :=
  documented_iff check_d1eefdaebe9d_54 e
example : tests check_d1eefdaebe9d_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十四条（节选）　乡（镇）人民政府、县（市、区）人民政府民政部门或者其他有关国家机关的工作人员，对村民有关违反村民委员会组织法和本办法的举报和反映，未及时受理或者依法查处，造成严重后果的，依法追究法律责任。
追责前提及认定核对
-/
def check_f0dd1ae32a6b_54 : Rule :=
  ⟨"乡（镇）人民政府、县（市、区）人民政府民政部门或者其他有关国家机关的工作人员，对村民有关违反村民委员会组织法和本办法的举报和反映，未及时受理或者依法查处，造成严重后果的", "依法追究法律责任", .liability⟩
theorem rule_f0dd1ae32a6b_54 (e : Evidence) :
    inspectCase check_f0dd1ae32a6b_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f0dd1ae32a6b_54.situation = .yes ∧ e.responseScope check_f0dd1ae32a6b_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f0dd1ae32a6b_54.branch e = .yes ∧
    e.record check_f0dd1ae32a6b_54.branch check_f0dd1ae32a6b_54.response = .yes :=
  documented_iff check_f0dd1ae32a6b_54 e
example : tests check_f0dd1ae32a6b_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第十八条（节选）　凡因建矿、挖煤和其他采矿活动，造成水工程毁坏、塌陷、影响效益的，有关单位或个人应采取补救措施，赔偿损失。
赔偿和致损归属核对
-/
def check_3de1d05ccfc0_18 : Rule :=
  ⟨"凡因建矿、挖煤和其他采矿活动，造成水工程毁坏、塌陷、影响效益的", "有关单位或个人应采取补救措施，赔偿损失", .compensate⟩
theorem rule_3de1d05ccfc0_18 (e : Evidence) :
    inspectCase check_3de1d05ccfc0_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3de1d05ccfc0_18.situation = .yes ∧ e.responseScope check_3de1d05ccfc0_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3de1d05ccfc0_18.branch e = .yes ∧
    e.record check_3de1d05ccfc0_18.branch check_3de1d05ccfc0_18.response = .yes :=
  documented_iff check_3de1d05ccfc0_18 e
example : tests check_3de1d05ccfc0_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十八条（节选）　违反本条例第二十五条规定的，依照《中华人民共和国水污染防治法》处罚。
处理依据转引核对
-/
def check_3de1d05ccfc0_28 : Rule :=
  ⟨"违反本条例第二十五条规定的", "依照《中华人民共和国水污染防治法》处罚", .refer⟩
theorem rule_3de1d05ccfc0_28 (e : Evidence) :
    inspectCase check_3de1d05ccfc0_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3de1d05ccfc0_28.situation = .yes ∧ e.responseScope check_3de1d05ccfc0_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3de1d05ccfc0_28.branch e = .yes ∧
    e.record check_3de1d05ccfc0_28.branch check_3de1d05ccfc0_28.response = .yes :=
  documented_iff check_3de1d05ccfc0_28 e
example : tests check_3de1d05ccfc0_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十八条（节选）　违反本条例第七条、第八条、第十一条第二款、第十三条、第十五条、第十六条第（三）、（五）项、第十七条、第十八条规定的，依照《中华人民共和国计量法实施细则》的规定处罚。
处理依据转引核对
-/
def check_e2127be64680_28 : Rule :=
  ⟨"违反本条例第七条、第八条、第十一条第二款、第十三条、第十五条、第十六条第（三）、（五）项、第十七条、第十八条规定的", "依照《中华人民共和国计量法实施细则》的规定处罚", .refer⟩
theorem rule_e2127be64680_28 (e : Evidence) :
    inspectCase check_e2127be64680_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2127be64680_28.situation = .yes ∧ e.responseScope check_e2127be64680_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2127be64680_28.branch e = .yes ∧
    e.record check_e2127be64680_28.branch check_e2127be64680_28.response = .yes :=
  documented_iff check_e2127be64680_28 e
example : tests check_e2127be64680_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十九条（节选）　违反本条例第十九条第一款、第二十条规定的，由县级以上人民政府技术监督行政部门或工商行政管理部门，依照《中华人民共和国计量法实施细则》第五十一条的规定处罚。
处罚条件及认定核对
-/
def check_e2127be64680_29 : Rule :=
  ⟨"违反本条例第十九条第一款、第二十条规定的", "由县级以上人民政府技术监督行政部门或工商行政管理部门，依照《中华人民共和国计量法实施细则》第五十一条的规定处罚", .impose⟩
theorem rule_e2127be64680_29 (e : Evidence) :
    inspectCase check_e2127be64680_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2127be64680_29.situation = .yes ∧ e.responseScope check_e2127be64680_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2127be64680_29.branch e = .yes ∧
    e.record check_e2127be64680_29.branch check_e2127be64680_29.response = .yes :=
  documented_iff check_e2127be64680_29 e
example : tests check_e2127be64680_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8
原文节选
第五十条（节选）　违反本条例第四十二条第一至三项规定的，由交通运输主管部门处每辆次一万元的罚款。
处罚条件及认定核对
-/
def check_299b4f41a4cb_50 : Rule :=
  ⟨"违反本条例第四十二条第一至三项规定的", "由交通运输主管部门处每辆次一万元的罚款", .impose⟩
theorem rule_299b4f41a4cb_50 (e : Evidence) :
    inspectCase check_299b4f41a4cb_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_299b4f41a4cb_50.situation = .yes ∧ e.responseScope check_299b4f41a4cb_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_299b4f41a4cb_50.branch e = .yes ∧
    e.record check_299b4f41a4cb_50.branch check_299b4f41a4cb_50.response = .yes :=
  documented_iff check_299b4f41a4cb_50 e
example : tests check_299b4f41a4cb_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07
原文节选
第四十九条（节选）　违反本条例规定，县级以上人民政府及其建设行政主管部门和其他有关部门、风景名胜区管理机构及其工作人员滥用职权、玩忽职守、徇私舞弊的，依照国家《风景名胜区条例》第四十条第二款、第四十七条、第四十八条的有关规定追究法律责任。
处理依据转引核对
-/
def check_3b799e172a21_49 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府及其建设行政主管部门和其他有关部门、风景名胜区管理机构及其工作人员滥用职权、玩忽职守、徇私舞弊的", "依照国家《风景名胜区条例》第四十条第二款、第四十七条、第四十八条的有关规定追究法律责任", .refer⟩
theorem rule_3b799e172a21_49 (e : Evidence) :
    inspectCase check_3b799e172a21_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b799e172a21_49.situation = .yes ∧ e.responseScope check_3b799e172a21_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b799e172a21_49.branch e = .yes ∧
    e.record check_3b799e172a21_49.branch check_3b799e172a21_49.response = .yes :=
  documented_iff check_3b799e172a21_49 e
example : tests check_3b799e172a21_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第四十四条（节选）　食品小作坊、小经营店和小摊点在一年内累计三次因违反本条例规定受到罚款处罚的，由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门责令停产停业，直至吊销食品小作坊许可证、收回食品小经营店备案证、食品小摊点备案卡。
处罚条件及认定核对
-/
def check_e87f9fb5337d_44 : Rule :=
  ⟨"食品小作坊、小经营店和小摊点在一年内累计三次因违反本条例规定受到罚款处罚的", "由县（市、区）人民政府市场监督管理部门或者省人民政府规定相对集中行使行政处罚权的部门责令停产停业，直至吊销食品小作坊许可证、收回食品小经营店备案证、食品小摊点备案卡", .impose⟩
theorem rule_e87f9fb5337d_44 (e : Evidence) :
    inspectCase check_e87f9fb5337d_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e87f9fb5337d_44.situation = .yes ∧ e.responseScope check_e87f9fb5337d_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e87f9fb5337d_44.branch e = .yes ∧
    e.record check_e87f9fb5337d_44.branch check_e87f9fb5337d_44.response = .yes :=
  documented_iff check_e87f9fb5337d_44 e
example : tests check_e87f9fb5337d_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第五十九条（节选）　违反本条例规定，高速公路经营者放行违法超限车辆驶入高速公路的，由省人民政府交通运输主管部门处每辆次二千元的罚款。
处罚条件及认定核对
-/
def check_bc3d1024eb4a_59 : Rule :=
  ⟨"违反本条例规定，高速公路经营者放行违法超限车辆驶入高速公路的", "由省人民政府交通运输主管部门处每辆次二千元的罚款", .impose⟩
theorem rule_bc3d1024eb4a_59 (e : Evidence) :
    inspectCase check_bc3d1024eb4a_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bc3d1024eb4a_59.situation = .yes ∧ e.responseScope check_bc3d1024eb4a_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bc3d1024eb4a_59.branch e = .yes ∧
    e.record check_bc3d1024eb4a_59.branch check_bc3d1024eb4a_59.response = .yes :=
  documented_iff check_bc3d1024eb4a_59 e
example : tests check_bc3d1024eb4a_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
