import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第四十一条（节选）　用人单位向应聘人员收取报名费、保证金、押金等费用，或者扣押应聘人员的身份证、毕业证、学位证、资格证等证件的，由人事行政部门按照管理权限责令退还，并按照每涉及一人1000元的标准处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e0cc60f4ad96_41 : Rule :=
  ⟨"用人单位向应聘人员收取报名费、保证金、押金等费用，或者扣押应聘人员的身份证、毕业证、学位证、资格证等证件的", "由人事行政部门按照管理权限责令退还，并按照每涉及一人1000元的标准处以罚款", .impose⟩
theorem rule_e0cc60f4ad96_41 (e : Evidence) :
    inspectCase check_e0cc60f4ad96_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e0cc60f4ad96_41.situation = .yes ∧ e.responseScope check_e0cc60f4ad96_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e0cc60f4ad96_41.branch e = .yes ∧
    e.record check_e0cc60f4ad96_41.branch check_e0cc60f4ad96_41.response = .yes :=
  documented_iff check_e0cc60f4ad96_41 e
example : tests check_e0cc60f4ad96_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五十七条（节选）　中介机构、行业协会商会、公用企事业单位等违反本条例规定、损害营商环境的，除依照有关法律、法规给予行政处罚外，应当将违法情况记入信用记录，并依法采取重点监管、信用预警、失信曝光等惩戒措施。
明示条件分句·处罚条件及认定核对
-/
def check_1d01b2bea735_57 : Rule :=
  ⟨"中介机构、行业协会商会、公用企事业单位等违反本条例规定、损害营商环境的", "除依照有关法律、法规给予行政处罚外，应当将违法情况记入信用记录，并依法采取重点监管、信用预警、失信曝光等惩戒措施", .impose⟩
theorem rule_1d01b2bea735_57 (e : Evidence) :
    inspectCase check_1d01b2bea735_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1d01b2bea735_57.situation = .yes ∧ e.responseScope check_1d01b2bea735_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1d01b2bea735_57.branch e = .yes ∧
    e.record check_1d01b2bea735_57.branch check_1d01b2bea735_57.response = .yes :=
  documented_iff check_1d01b2bea735_57 e
example : tests check_1d01b2bea735_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第五十二条（节选）　违反本条例规定，违规占压集中供热设施的，由供热主管部门责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_e238e6cd1021_52 : Rule :=
  ⟨"违反本条例规定，违规占压集中供热设施的", "由供热主管部门责令限期改正", .rectify⟩
theorem rule_e238e6cd1021_52 (e : Evidence) :
    inspectCase check_e238e6cd1021_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e238e6cd1021_52.situation = .yes ∧ e.responseScope check_e238e6cd1021_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e238e6cd1021_52.branch e = .yes ∧
    e.record check_e238e6cd1021_52.branch check_e238e6cd1021_52.response = .yes :=
  documented_iff check_e238e6cd1021_52 e
example : tests check_e238e6cd1021_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第四十二条（节选）　违反本条例规定，损坏公共图书馆的文献信息、设施设备或者未按照规定时限归还所借文献信息，造成财产损失或者其他损害的，依法承担民事责任。
明示条件分句·追责前提及认定核对
-/
def check_64d1420e8d2b_42 : Rule :=
  ⟨"违反本条例规定，损坏公共图书馆的文献信息、设施设备或者未按照规定时限归还所借文献信息，造成财产损失或者其他损害的", "依法承担民事责任", .liability⟩
theorem rule_64d1420e8d2b_42 (e : Evidence) :
    inspectCase check_64d1420e8d2b_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64d1420e8d2b_42.situation = .yes ∧ e.responseScope check_64d1420e8d2b_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64d1420e8d2b_42.branch e = .yes ∧
    e.record check_64d1420e8d2b_42.branch check_64d1420e8d2b_42.response = .yes :=
  documented_iff check_64d1420e8d2b_42 e
example : tests check_64d1420e8d2b_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十八条（节选）　农作物种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实，遭受损失的，种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_9b896986ddf7_28 : Rule :=
  ⟨"农作物种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实，遭受损失的", "种子使用者可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿", .compensate⟩
theorem rule_9b896986ddf7_28 (e : Evidence) :
    inspectCase check_9b896986ddf7_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9b896986ddf7_28.situation = .yes ∧ e.responseScope check_9b896986ddf7_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9b896986ddf7_28.branch e = .yes ∧
    e.record check_9b896986ddf7_28.branch check_9b896986ddf7_28.response = .yes :=
  documented_iff check_9b896986ddf7_28 e
example : tests check_9b896986ddf7_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第三十九条（节选）　用人单位未向农民工提供符合国家标准或者行业标准的劳动防护用品、未对从事接触职业病危害作业的农民工组织职业健康检查以及其他违反安全生产规定损害农民工权益行为的，依照《中华人民共和国安全生产法》、《中华人民共和国职业病防治法》等法律、法规的规定给予处罚。
明示条件分句·处理依据转引核对
-/
def check_18d161dd8ce5_39 : Rule :=
  ⟨"用人单位未向农民工提供符合国家标准或者行业标准的劳动防护用品、未对从事接触职业病危害作业的农民工组织职业健康检查以及其他违反安全生产规定损害农民工权益行为的", "依照《中华人民共和国安全生产法》、《中华人民共和国职业病防治法》等法律、法规的规定给予处罚", .refer⟩
theorem rule_18d161dd8ce5_39 (e : Evidence) :
    inspectCase check_18d161dd8ce5_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_18d161dd8ce5_39.situation = .yes ∧ e.responseScope check_18d161dd8ce5_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_18d161dd8ce5_39.branch e = .yes ∧
    e.record check_18d161dd8ce5_39.branch check_18d161dd8ce5_39.response = .yes :=
  documented_iff check_18d161dd8ce5_39 e
example : tests check_18d161dd8ce5_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第五十八条（节选）　违反本条例规定，机动车向大气排放污染物超过规定的排放标准，或者正常状态下排放黑烟等明显可视大气污染物的机动车上道路行驶的，由县级以上人民政府公安机关交通管理部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_224eedd27f0b_58 : Rule :=
  ⟨"违反本条例规定，机动车向大气排放污染物超过规定的排放标准，或者正常状态下排放黑烟等明显可视大气污染物的机动车上道路行驶的", "由县级以上人民政府公安机关交通管理部门依法予以处罚", .impose⟩
theorem rule_224eedd27f0b_58 (e : Evidence) :
    inspectCase check_224eedd27f0b_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_224eedd27f0b_58.situation = .yes ∧ e.responseScope check_224eedd27f0b_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_224eedd27f0b_58.branch e = .yes ∧
    e.record check_224eedd27f0b_58.branch check_224eedd27f0b_58.response = .yes :=
  documented_iff check_224eedd27f0b_58 e
example : tests check_224eedd27f0b_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第四十四条（节选）　违反本办法规定，非法转让土地的，依照《土地管理法》第七十四条的规定予以处罚；
明示条件分句·处理依据转引核对
-/
def check_d2a70db78af1_44 : Rule :=
  ⟨"违反本办法规定，非法转让土地的", "依照《土地管理法》第七十四条的规定予以处罚", .refer⟩
theorem rule_d2a70db78af1_44 (e : Evidence) :
    inspectCase check_d2a70db78af1_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d2a70db78af1_44.situation = .yes ∧ e.responseScope check_d2a70db78af1_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d2a70db78af1_44.branch e = .yes ∧
    e.record check_d2a70db78af1_44.branch check_d2a70db78af1_44.response = .yes :=
  documented_iff check_d2a70db78af1_44 e
example : tests check_d2a70db78af1_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第三十三条（节选）　违反本办法规定，涂改捕捞许可证的，没收违法所得，吊销捕捞许可证，可以并处一万元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_5926530a6f55_33 : Rule :=
  ⟨"违反本办法规定，涂改捕捞许可证的", "没收违法所得，吊销捕捞许可证，可以并处一万元以下罚款", .impose⟩
theorem rule_5926530a6f55_33 (e : Evidence) :
    inspectCase check_5926530a6f55_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5926530a6f55_33.situation = .yes ∧ e.responseScope check_5926530a6f55_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5926530a6f55_33.branch e = .yes ∧
    e.record check_5926530a6f55_33.branch check_5926530a6f55_33.response = .yes :=
  documented_iff check_5926530a6f55_33 e
example : tests check_5926530a6f55_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十一条（节选）　收费站未开通与交通流量相适应的收费通道，造成交通阻塞的，公安机关交通管理部门应当责令立即开通全部通道，并由交通主管部门对负有直接责任的主管人员和其他直接责任人员给予行政处分。
明示条件分句·处分对象及认定核对
-/
def check_4729a5747ba5_81 : Rule :=
  ⟨"收费站未开通与交通流量相适应的收费通道，造成交通阻塞的", "公安机关交通管理部门应当责令立即开通全部通道，并由交通主管部门对负有直接责任的主管人员和其他直接责任人员给予行政处分", .discipline⟩
theorem rule_4729a5747ba5_81 (e : Evidence) :
    inspectCase check_4729a5747ba5_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4729a5747ba5_81.situation = .yes ∧ e.responseScope check_4729a5747ba5_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4729a5747ba5_81.branch e = .yes ∧
    e.record check_4729a5747ba5_81.branch check_4729a5747ba5_81.response = .yes :=
  documented_iff check_4729a5747ba5_81 e
example : tests check_4729a5747ba5_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第二十五条（节选）　违反本办法的有关规定，凡《野生动物保护法》和《实施条例》有明确处罚规定的，按其规定进行处罚。
明示条件分句·处理依据转引核对
-/
def check_d9f667b498b0_25 : Rule :=
  ⟨"违反本办法的有关规定，凡《野生动物保护法》和《实施条例》有明确处罚规定的", "按其规定进行处罚", .refer⟩
theorem rule_d9f667b498b0_25 (e : Evidence) :
    inspectCase check_d9f667b498b0_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9f667b498b0_25.situation = .yes ∧ e.responseScope check_d9f667b498b0_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9f667b498b0_25.branch e = .yes ∧
    e.record check_d9f667b498b0_25.branch check_d9f667b498b0_25.response = .yes :=
  documented_iff check_d9f667b498b0_25 e
example : tests check_d9f667b498b0_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第三十五条（节选）　野生动物保护主管部门及公安机关、市场监督管理部门、生态环境主管部门的工作人员，失职渎职、滥用职权、徇私舞弊或者包庇、纵容、指使他人违反本办法的，由其所在单位或上级主管机关给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_d9f667b498b0_35 : Rule :=
  ⟨"野生动物保护主管部门及公安机关、市场监督管理部门、生态环境主管部门的工作人员，失职渎职、滥用职权、徇私舞弊或者包庇、纵容、指使他人违反本办法的", "由其所在单位或上级主管机关给予行政处分", .discipline⟩
theorem rule_d9f667b498b0_35 (e : Evidence) :
    inspectCase check_d9f667b498b0_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d9f667b498b0_35.situation = .yes ∧ e.responseScope check_d9f667b498b0_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d9f667b498b0_35.branch e = .yes ∧
    e.record check_d9f667b498b0_35.branch check_d9f667b498b0_35.response = .yes :=
  documented_iff check_d9f667b498b0_35 e
example : tests check_d9f667b498b0_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十九条（节选）　在供水期、汛期和遇到灾害时，违反本条例规定的，应加重处罚。
明示条件分句·处罚条件及认定核对
-/
def check_3de1d05ccfc0_29 : Rule :=
  ⟨"在供水期、汛期和遇到灾害时，违反本条例规定的", "应加重处罚", .impose⟩
theorem rule_3de1d05ccfc0_29 (e : Evidence) :
    inspectCase check_3de1d05ccfc0_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3de1d05ccfc0_29.situation = .yes ∧ e.responseScope check_3de1d05ccfc0_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3de1d05ccfc0_29.branch e = .yes ∧
    e.record check_3de1d05ccfc0_29.branch check_3de1d05ccfc0_29.response = .yes :=
  documented_iff check_3de1d05ccfc0_29 e
example : tests check_3de1d05ccfc0_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第二十二条（节选）　违反本条例第十六条第三款规定的，由公安机关依照治安管理处罚法的有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_81b35950058a_22 : Rule :=
  ⟨"违反本条例第十六条第三款规定的", "由公安机关依照治安管理处罚法的有关规定处罚", .impose⟩
theorem rule_81b35950058a_22 (e : Evidence) :
    inspectCase check_81b35950058a_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81b35950058a_22.situation = .yes ∧ e.responseScope check_81b35950058a_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81b35950058a_22.branch e = .yes ∧
    e.record check_81b35950058a_22.branch check_81b35950058a_22.response = .yes :=
  documented_iff check_81b35950058a_22 e
example : tests check_81b35950058a_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《山西省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
原文节选
第四十六条（节选）　违反本条例规定，编造、散布虚假的粮食安全信息，构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
明示条件分句·处罚条件及认定核对
-/
def check_1921ee1cca1e_46 : Rule :=
  ⟨"违反本条例规定，编造、散布虚假的粮食安全信息，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .impose⟩
theorem rule_1921ee1cca1e_46 (e : Evidence) :
    inspectCase check_1921ee1cca1e_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1921ee1cca1e_46.situation = .yes ∧ e.responseScope check_1921ee1cca1e_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1921ee1cca1e_46.branch e = .yes ∧
    e.record check_1921ee1cca1e_46.branch check_1921ee1cca1e_46.response = .yes :=
  documented_iff check_1921ee1cca1e_46 e
example : tests check_1921ee1cca1e_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
