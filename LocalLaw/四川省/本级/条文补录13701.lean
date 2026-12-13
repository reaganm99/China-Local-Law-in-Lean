import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第六十八条（节选）　被督察的地方人民政府未按照要求整改的，省、市（州）人民政府自然资源主管部门可以约谈被督察的地方人民政府有关负责人，并可以依法向监察机关、任免机关等有权机关提出追究相关责任人责任的建议。
追责前提及认定核对
-/
def check_151546df6503_68 : Rule :=
  ⟨"被督察的地方人民政府未按照要求整改的", "省、市（州）人民政府自然资源主管部门可以约谈被督察的地方人民政府有关负责人，并可以依法向监察机关、任免机关等有权机关提出追究相关责任人责任的建议", .liability⟩
theorem rule_151546df6503_68 (e : Evidence) :
    inspectCase check_151546df6503_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_151546df6503_68.situation = .yes ∧ e.responseScope check_151546df6503_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_151546df6503_68.branch e = .yes ∧
    e.record check_151546df6503_68.branch check_151546df6503_68.response = .yes :=
  documented_iff check_151546df6503_68 e
example : tests check_151546df6503_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第七十六条（节选）　违反本实施办法规定，未经批准或者采取欺骗手段骗取批准，将未利用地改为建设用地的，依照土地管理法律、行政法规关于未经批准或者采取欺骗手段骗取批准，将农用地改为建设用地的规定处罚。
处理依据转引核对
-/
def check_151546df6503_76 : Rule :=
  ⟨"违反本实施办法规定，未经批准或者采取欺骗手段骗取批准，将未利用地改为建设用地的", "依照土地管理法律、行政法规关于未经批准或者采取欺骗手段骗取批准，将农用地改为建设用地的规定处罚", .refer⟩
theorem rule_151546df6503_76 (e : Evidence) :
    inspectCase check_151546df6503_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_151546df6503_76.situation = .yes ∧ e.responseScope check_151546df6503_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_151546df6503_76.branch e = .yes ∧
    e.record check_151546df6503_76.branch check_151546df6503_76.response = .yes :=
  documented_iff check_151546df6503_76 e
example : tests check_151546df6503_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十三条（节选）　违反本办法侵害妇女合法权益，其他法律、法规有处罚规定的，按其规定处罚。
处理依据转引核对
-/
def check_b7a8eaecd83d_43 : Rule :=
  ⟨"违反本办法侵害妇女合法权益，其他法律、法规有处罚规定的", "按其规定处罚", .refer⟩
theorem rule_b7a8eaecd83d_43 (e : Evidence) :
    inspectCase check_b7a8eaecd83d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7a8eaecd83d_43.situation = .yes ∧ e.responseScope check_b7a8eaecd83d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7a8eaecd83d_43.branch e = .yes ∧
    e.record check_b7a8eaecd83d_43.branch check_b7a8eaecd83d_43.response = .yes :=
  documented_iff check_b7a8eaecd83d_43 e
example : tests check_b7a8eaecd83d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第四十六条（节选）　国家机关、社会团体、企业事业单位和城乡基层群众性自治组织侵害妇女合法权益的，依法追究有关领导人员和直接责任人员的责任。
追责前提及认定核对
-/
def check_b7a8eaecd83d_46 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和城乡基层群众性自治组织侵害妇女合法权益的", "依法追究有关领导人员和直接责任人员的责任", .liability⟩
theorem rule_b7a8eaecd83d_46 (e : Evidence) :
    inspectCase check_b7a8eaecd83d_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7a8eaecd83d_46.situation = .yes ∧ e.responseScope check_b7a8eaecd83d_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7a8eaecd83d_46.branch e = .yes ∧
    e.record check_b7a8eaecd83d_46.branch check_b7a8eaecd83d_46.response = .yes :=
  documented_iff check_b7a8eaecd83d_46 e
example : tests check_b7a8eaecd83d_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第五十六条（节选）　违反本实施办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，打击报复的，由人力资源社会保障部门责令改正、恢复原工作；造成损失的，给予赔偿。
责令事项及前提核对
-/
def check_77dc3832dd4d_56 : Rule :=
  ⟨"违反本实施办法规定，对依法履行职责的工会工作人员无正当理由调动工作岗位，打击报复的", "由人力资源社会保障部门责令改正、恢复原工作", .rectify⟩
theorem rule_77dc3832dd4d_56 (e : Evidence) :
    inspectCase check_77dc3832dd4d_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77dc3832dd4d_56.situation = .yes ∧ e.responseScope check_77dc3832dd4d_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77dc3832dd4d_56.branch e = .yes ∧
    e.record check_77dc3832dd4d_56.branch check_77dc3832dd4d_56.response = .yes :=
  documented_iff check_77dc3832dd4d_56 e
example : tests check_77dc3832dd4d_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第六十条（节选）　政府及其职能部门不履行工会法和本实施办法规定职责，造成后果的，对有关责任人员应当依法追究其责任。
追责前提及认定核对
-/
def check_77dc3832dd4d_60 : Rule :=
  ⟨"政府及其职能部门不履行工会法和本实施办法规定职责，造成后果的", "对有关责任人员应当依法追究其责任", .liability⟩
theorem rule_77dc3832dd4d_60 (e : Evidence) :
    inspectCase check_77dc3832dd4d_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77dc3832dd4d_60.situation = .yes ∧ e.responseScope check_77dc3832dd4d_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77dc3832dd4d_60.branch e = .yes ∧
    e.record check_77dc3832dd4d_60.branch check_77dc3832dd4d_60.response = .yes :=
  documented_iff check_77dc3832dd4d_60 e
example : tests check_77dc3832dd4d_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第四十条（节选）　村民委员会成员利用职务上的便利非法占有公共财物、挪用公款、索取他人财物或者非法收受他人财物，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_e485c6895669_40 : Rule :=
  ⟨"村民委员会成员利用职务上的便利非法占有公共财物、挪用公款、索取他人财物或者非法收受他人财物，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_e485c6895669_40 (e : Evidence) :
    inspectCase check_e485c6895669_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e485c6895669_40.situation = .yes ∧ e.responseScope check_e485c6895669_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e485c6895669_40.branch e = .yes ∧
    e.record check_e485c6895669_40.branch check_e485c6895669_40.response = .yes :=
  documented_iff check_e485c6895669_40 e
example : tests check_e485c6895669_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第三十四条（节选）　违反本办法第二十三条第二、三款、第二十七条规定的，责令立即改正，没收实物和非法所得，可并处相当于实物价值1至5倍的罚款。
责令事项及前提核对
-/
def check_9fa4ccb2e777_34 : Rule :=
  ⟨"违反本办法第二十三条第二、三款、第二十七条规定的", "责令立即改正，没收实物和非法所得，可并处相当于实物价值1至5倍的罚款", .rectify⟩
theorem rule_9fa4ccb2e777_34 (e : Evidence) :
    inspectCase check_9fa4ccb2e777_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fa4ccb2e777_34.situation = .yes ∧ e.responseScope check_9fa4ccb2e777_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fa4ccb2e777_34.branch e = .yes ∧
    e.record check_9fa4ccb2e777_34.branch check_9fa4ccb2e777_34.response = .yes :=
  documented_iff check_9fa4ccb2e777_34 e
example : tests check_9fa4ccb2e777_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第三十八条（节选）　违反本办法有关规定，给渔业资源或养殖生产者造成损失的，应依法赔偿；构成犯罪的，应依法追究刑事责任。
赔偿和致损归属核对
-/
def check_9fa4ccb2e777_38 : Rule :=
  ⟨"违反本办法有关规定，给渔业资源或养殖生产者造成损失的", "应依法赔偿", .compensate⟩
theorem rule_9fa4ccb2e777_38 (e : Evidence) :
    inspectCase check_9fa4ccb2e777_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fa4ccb2e777_38.situation = .yes ∧ e.responseScope check_9fa4ccb2e777_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fa4ccb2e777_38.branch e = .yes ∧
    e.record check_9fa4ccb2e777_38.branch check_9fa4ccb2e777_38.response = .yes :=
  documented_iff check_9fa4ccb2e777_38 e
example : tests check_9fa4ccb2e777_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第四十二条（节选）　国家工作人员在节能监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_085d916a94dc_42 : Rule :=
  ⟨"国家工作人员在节能监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_085d916a94dc_42 (e : Evidence) :
    inspectCase check_085d916a94dc_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_085d916a94dc_42.situation = .yes ∧ e.responseScope check_085d916a94dc_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_085d916a94dc_42.branch e = .yes ∧
    e.record check_085d916a94dc_42.branch check_085d916a94dc_42.response = .yes :=
  documented_iff check_085d916a94dc_42 e
example : tests check_085d916a94dc_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十八条（节选）　违反本实施办法的其他行为，按照《中华人民共和国草原法》的规定追究法律责任。
处理依据转引核对
-/
def check_ab01a316147c_28 : Rule :=
  ⟨"违反本实施办法的其他行为", "按照《中华人民共和国草原法》的规定追究法律责任", .refer⟩
theorem rule_ab01a316147c_28 (e : Evidence) :
    inspectCase check_ab01a316147c_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ab01a316147c_28.situation = .yes ∧ e.responseScope check_ab01a316147c_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ab01a316147c_28.branch e = .yes ∧
    e.record check_ab01a316147c_28.branch check_ab01a316147c_28.response = .yes :=
  documented_iff check_ab01a316147c_28 e
example : tests check_ab01a316147c_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七十三条（节选）　在道路上驾驶机动车超速行驶、反复并线、频繁穿插，尚未构成犯罪的，处驾驶人二千元罚款。
处罚条件及认定核对
-/
def check_89eb25c392be_73 : Rule :=
  ⟨"在道路上驾驶机动车超速行驶、反复并线、频繁穿插，尚未构成犯罪的", "处驾驶人二千元罚款", .impose⟩
theorem rule_89eb25c392be_73 (e : Evidence) :
    inspectCase check_89eb25c392be_73 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_89eb25c392be_73.situation = .yes ∧ e.responseScope check_89eb25c392be_73.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_89eb25c392be_73.branch e = .yes ∧
    e.record check_89eb25c392be_73.branch check_89eb25c392be_73.response = .yes :=
  documented_iff check_89eb25c392be_73 e
example : tests check_89eb25c392be_73 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第四十三条（节选）　地方各级人民政府及其有关部门在三星堆遗址保护管理工作中不履行或者不正确履行职责的，依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处理。
处理依据转引核对
-/
def check_510d09dfe268_43 : Rule :=
  ⟨"地方各级人民政府及其有关部门在三星堆遗址保护管理工作中不履行或者不正确履行职责的", "依照法律、法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处理", .refer⟩
theorem rule_510d09dfe268_43 (e : Evidence) :
    inspectCase check_510d09dfe268_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_510d09dfe268_43.situation = .yes ∧ e.responseScope check_510d09dfe268_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_510d09dfe268_43.branch e = .yes ∧
    e.record check_510d09dfe268_43.branch check_510d09dfe268_43.response = .yes :=
  documented_iff check_510d09dfe268_43 e
example : tests check_510d09dfe268_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十九条（节选）　从事继续教育行政管理的工作人员违反本条例规定，玩忽职守、循私舞弊、弄虚作假的，由其所在单位或者上级行政部门责令改正或者给予行政处分。
责令事项及前提核对
-/
def check_0330694142d5_19 : Rule :=
  ⟨"从事继续教育行政管理的工作人员违反本条例规定，玩忽职守、循私舞弊、弄虚作假的", "由其所在单位或者上级行政部门责令改正或者给予行政处分", .rectify⟩
theorem rule_0330694142d5_19 (e : Evidence) :
    inspectCase check_0330694142d5_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0330694142d5_19.situation = .yes ∧ e.responseScope check_0330694142d5_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0330694142d5_19.branch e = .yes ∧
    e.record check_0330694142d5_19.branch check_0330694142d5_19.response = .yes :=
  documented_iff check_0330694142d5_19 e
example : tests check_0330694142d5_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第三十条（节选）　因生产、销售的产品质量造成用户、消费者损失或者人身、财产损害的，按照《中华人民共和国产品质量法》以及有关法律的规定由生产者、销售者承担赔偿责任。
处理依据转引核对
-/
def check_cbb4cd943c9c_30 : Rule :=
  ⟨"因生产、销售的产品质量造成用户、消费者损失或者人身、财产损害的", "按照《中华人民共和国产品质量法》以及有关法律的规定由生产者、销售者承担赔偿责任", .refer⟩
theorem rule_cbb4cd943c9c_30 (e : Evidence) :
    inspectCase check_cbb4cd943c9c_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cbb4cd943c9c_30.situation = .yes ∧ e.responseScope check_cbb4cd943c9c_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cbb4cd943c9c_30.branch e = .yes ∧
    e.record check_cbb4cd943c9c_30.branch check_cbb4cd943c9c_30.response = .yes :=
  documented_iff check_cbb4cd943c9c_30 e
example : tests check_cbb4cd943c9c_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第四十四条（节选）　违反本条例规定的，由有关机关、组织通报批评，责令限期改正；造成不良后果或者影响的，依法依规追究有关人员的责任。
责令事项及前提核对
-/
def check_fd90b509d8b8_44 : Rule :=
  ⟨"违反本条例规定的", "由有关机关、组织通报批评，责令限期改正", .rectify⟩
theorem rule_fd90b509d8b8_44 (e : Evidence) :
    inspectCase check_fd90b509d8b8_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_fd90b509d8b8_44.situation = .yes ∧ e.responseScope check_fd90b509d8b8_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_fd90b509d8b8_44.branch e = .yes ∧
    e.record check_fd90b509d8b8_44.branch check_fd90b509d8b8_44.response = .yes :=
  documented_iff check_fd90b509d8b8_44 e
example : tests check_fd90b509d8b8_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第四十二条（节选）　违反本条例规定，调高收费标准提前执行或调低收费标准推迟执行的，责令改正，没收违法所得，并可处违法所得三倍以下罚款。
责令事项及前提核对
-/
def check_b18bf3acba7a_42 : Rule :=
  ⟨"违反本条例规定，调高收费标准提前执行或调低收费标准推迟执行的", "责令改正，没收违法所得，并可处违法所得三倍以下罚款", .rectify⟩
theorem rule_b18bf3acba7a_42 (e : Evidence) :
    inspectCase check_b18bf3acba7a_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b18bf3acba7a_42.situation = .yes ∧ e.responseScope check_b18bf3acba7a_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b18bf3acba7a_42.branch e = .yes ∧
    e.record check_b18bf3acba7a_42.branch check_b18bf3acba7a_42.response = .yes :=
  documented_iff check_b18bf3acba7a_42 e
example : tests check_b18bf3acba7a_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十六条（节选）　违反本条例规定，在企业技术创新活动中弄虚作假，骗取专项资金、优惠待遇的，由企业技术创新主管部门或者财政部门追回其所得的专项资金，取消优惠待遇和三年内申报项目的资格，并依法追究有关人员的责任。
追责前提及认定核对
-/
def check_6672fb9fa0a5_26 : Rule :=
  ⟨"违反本条例规定，在企业技术创新活动中弄虚作假，骗取专项资金、优惠待遇的", "由企业技术创新主管部门或者财政部门追回其所得的专项资金，取消优惠待遇和三年内申报项目的资格，并依法追究有关人员的责任", .liability⟩
theorem rule_6672fb9fa0a5_26 (e : Evidence) :
    inspectCase check_6672fb9fa0a5_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6672fb9fa0a5_26.situation = .yes ∧ e.responseScope check_6672fb9fa0a5_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6672fb9fa0a5_26.branch e = .yes ∧
    e.record check_6672fb9fa0a5_26.branch check_6672fb9fa0a5_26.response = .yes :=
  documented_iff check_6672fb9fa0a5_26 e
example : tests check_6672fb9fa0a5_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第四十四条（节选）　侵占、挪用、截留、私分或者以其他方式侵犯供销合作社及其社员的合法财产，非法干预供销合作社及其社员的生产经营活动，向供销合作社及其社员摊派，强迫供销合作社及其社员接受有偿服务，造成供销合作社经济损失的，依法追究法律责任。
追责前提及认定核对
-/
def check_cb02cc99a150_44 : Rule :=
  ⟨"侵占、挪用、截留、私分或者以其他方式侵犯供销合作社及其社员的合法财产，非法干预供销合作社及其社员的生产经营活动，向供销合作社及其社员摊派，强迫供销合作社及其社员接受有偿服务，造成供销合作社经济损失的", "依法追究法律责任", .liability⟩
theorem rule_cb02cc99a150_44 (e : Evidence) :
    inspectCase check_cb02cc99a150_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cb02cc99a150_44.situation = .yes ∧ e.responseScope check_cb02cc99a150_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cb02cc99a150_44.branch e = .yes ∧
    e.record check_cb02cc99a150_44.branch check_cb02cc99a150_44.response = .yes :=
  documented_iff check_cb02cc99a150_44 e
example : tests check_cb02cc99a150_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第四十一条（节选）　违反本条例的规定，破坏、盗窃、抢劫农村机电提灌设施构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_b6471b7a2ca4_41 : Rule :=
  ⟨"违反本条例的规定，破坏、盗窃、抢劫农村机电提灌设施构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_b6471b7a2ca4_41 (e : Evidence) :
    inspectCase check_b6471b7a2ca4_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b6471b7a2ca4_41.situation = .yes ∧ e.responseScope check_b6471b7a2ca4_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b6471b7a2ca4_41.branch e = .yes ∧
    e.record check_b6471b7a2ca4_41.branch check_b6471b7a2ca4_41.response = .yes :=
  documented_iff check_b6471b7a2ca4_41 e
example : tests check_b6471b7a2ca4_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十四条（节选）　贪污、挪用或者侵占捐赠款物的，由县级以上地方人民政府有关部门追缴款物，并处以违法所用、所得款物百分之十的罚款；对直接责任人员，依据有关规定处理；构成犯罪的，依法追究刑事责任。
处罚条件及认定核对
-/
def check_98f9dab39c31_24 : Rule :=
  ⟨"贪污、挪用或者侵占捐赠款物的", "由县级以上地方人民政府有关部门追缴款物，并处以违法所用、所得款物百分之十的罚款", .impose⟩
theorem rule_98f9dab39c31_24 (e : Evidence) :
    inspectCase check_98f9dab39c31_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98f9dab39c31_24.situation = .yes ∧ e.responseScope check_98f9dab39c31_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98f9dab39c31_24.branch e = .yes ∧
    e.record check_98f9dab39c31_24.branch check_98f9dab39c31_24.response = .yes :=
  documented_iff check_98f9dab39c31_24 e
example : tests check_98f9dab39c31_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第三十七条（节选）　其他组织或者个人侵害华侨合法权益的，应当依法承担民事责任或者行政责任；构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_3b792411e3e0_37 : Rule :=
  ⟨"其他组织或者个人侵害华侨合法权益的", "应当依法承担民事责任或者行政责任", .liability⟩
theorem rule_3b792411e3e0_37 (e : Evidence) :
    inspectCase check_3b792411e3e0_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b792411e3e0_37.situation = .yes ∧ e.responseScope check_3b792411e3e0_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b792411e3e0_37.branch e = .yes ∧
    e.record check_3b792411e3e0_37.branch check_3b792411e3e0_37.response = .yes :=
  documented_iff check_3b792411e3e0_37 e
example : tests check_3b792411e3e0_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第四十三条（节选）　违反本条例第三十条规定，未按照批准的移植方案移植的，由县（市、区）人民政府古树名木主管部门责令限期改正或者采取其他补救措施，依照本条例第四十条第二项的规定处罚。
责令事项及前提核对
-/
def check_b4d576b45b1a_43 : Rule :=
  ⟨"违反本条例第三十条规定，未按照批准的移植方案移植的", "由县（市、区）人民政府古树名木主管部门责令限期改正或者采取其他补救措施，依照本条例第四十条第二项的规定处罚", .rectify⟩
theorem rule_b4d576b45b1a_43 (e : Evidence) :
    inspectCase check_b4d576b45b1a_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4d576b45b1a_43.situation = .yes ∧ e.responseScope check_b4d576b45b1a_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4d576b45b1a_43.branch e = .yes ∧
    e.record check_b4d576b45b1a_43.branch check_b4d576b45b1a_43.response = .yes :=
  documented_iff check_b4d576b45b1a_43 e
example : tests check_b4d576b45b1a_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第四十五条（节选）　（三）合同已经履行，给他人造成损失的，应当承担赔偿责任。
赔偿和致损归属核对
-/
def check_14484e8f536d_45 : Rule :=
  ⟨"（三）合同已经履行，给他人造成损失的", "应当承担赔偿责任", .compensate⟩
theorem rule_14484e8f536d_45 (e : Evidence) :
    inspectCase check_14484e8f536d_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14484e8f536d_45.situation = .yes ∧ e.responseScope check_14484e8f536d_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14484e8f536d_45.branch e = .yes ∧
    e.record check_14484e8f536d_45.branch check_14484e8f536d_45.response = .yes :=
  documented_iff check_14484e8f536d_45 e
example : tests check_14484e8f536d_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第五十一条（节选）　招标投标活动中的其他违法行为，《中华人民共和国招标投标法》已有规定的，依照其规定进行处罚。
处理依据转引核对
-/
def check_14484e8f536d_51 : Rule :=
  ⟨"招标投标活动中的其他违法行为，《中华人民共和国招标投标法》已有规定的", "依照其规定进行处罚", .refer⟩
theorem rule_14484e8f536d_51 (e : Evidence) :
    inspectCase check_14484e8f536d_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_14484e8f536d_51.situation = .yes ∧ e.responseScope check_14484e8f536d_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_14484e8f536d_51.branch e = .yes ∧
    e.record check_14484e8f536d_51.branch check_14484e8f536d_51.response = .yes :=
  documented_iff check_14484e8f536d_51 e
example : tests check_14484e8f536d_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第五十四条（节选）　伪造、变造、买卖或者盗窃、抢夺、毁灭国家机关公文、证件或者有关证明材料骗取房屋征收补偿的，依法予以追缴，并依法追究相关责任人的责任。
追责前提及认定核对
-/
def check_22082081f069_54 : Rule :=
  ⟨"伪造、变造、买卖或者盗窃、抢夺、毁灭国家机关公文、证件或者有关证明材料骗取房屋征收补偿的", "依法予以追缴，并依法追究相关责任人的责任", .liability⟩
theorem rule_22082081f069_54 (e : Evidence) :
    inspectCase check_22082081f069_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_22082081f069_54.situation = .yes ∧ e.responseScope check_22082081f069_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_22082081f069_54.branch e = .yes ∧
    e.record check_22082081f069_54.branch check_22082081f069_54.response = .yes :=
  documented_iff check_22082081f069_54 e
example : tests check_22082081f069_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第二十三条（节选）　国土资源行政主管部门查处土地违法案件，应当自立案之日起3个月内作出行政处罚或者处理决定。
处罚条件及认定核对
-/
def check_adafe324f6f5_23 : Rule :=
  ⟨"国土资源行政主管部门查处土地违法案件", "应当自立案之日起3个月内作出行政处罚或者处理决定", .impose⟩
theorem rule_adafe324f6f5_23 (e : Evidence) :
    inspectCase check_adafe324f6f5_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_adafe324f6f5_23.situation = .yes ∧ e.responseScope check_adafe324f6f5_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_adafe324f6f5_23.branch e = .yes ∧
    e.record check_adafe324f6f5_23.branch check_adafe324f6f5_23.response = .yes :=
  documented_iff check_adafe324f6f5_23 e
example : tests check_adafe324f6f5_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第八十四条（节选）　在城市、镇和乡、村规划区内未经批准进行临时建设的、未按批准用途进行临时建设的、临时建设超过批准规定期限不拆除的、建设单位或者个人改变经批准的临时建（构）筑物使用性质或者转让、出租、抵押等的，由所在地城市、县人民政府城乡规划主管部门或者镇、乡人民政府责令限期拆除，可以并处临时建设工程造价一倍以下的罚款。
责令事项及前提核对
-/
def check_8797dac80494_84 : Rule :=
  ⟨"在城市、镇和乡、村规划区内未经批准进行临时建设的、未按批准用途进行临时建设的、临时建设超过批准规定期限不拆除的、建设单位或者个人改变经批准的临时建（构）筑物使用性质或者转让、出租、抵押等的", "由所在地城市、县人民政府城乡规划主管部门或者镇、乡人民政府责令限期拆除，可以并处临时建设工程造价一倍以下的罚款", .rectify⟩
theorem rule_8797dac80494_84 (e : Evidence) :
    inspectCase check_8797dac80494_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8797dac80494_84.situation = .yes ∧ e.responseScope check_8797dac80494_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8797dac80494_84.branch e = .yes ∧
    e.record check_8797dac80494_84.branch check_8797dac80494_84.response = .yes :=
  documented_iff check_8797dac80494_84 e
example : tests check_8797dac80494_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二十六条（节选）　行为人一次具有两个以上违法行为，并违反两个以上法律规范，或者同一违法行为同时违反不同的法律规范，且都属于相对集中行政处罚权范围的，可以只给予一次处罚。
处罚条件及认定核对
-/
def check_4e3d0b87b23a_26 : Rule :=
  ⟨"行为人一次具有两个以上违法行为，并违反两个以上法律规范，或者同一违法行为同时违反不同的法律规范，且都属于相对集中行政处罚权范围的", "可以只给予一次处罚", .impose⟩
theorem rule_4e3d0b87b23a_26 (e : Evidence) :
    inspectCase check_4e3d0b87b23a_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e3d0b87b23a_26.situation = .yes ∧ e.responseScope check_4e3d0b87b23a_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e3d0b87b23a_26.branch e = .yes ∧
    e.record check_4e3d0b87b23a_26.branch check_4e3d0b87b23a_26.response = .yes :=
  documented_iff check_4e3d0b87b23a_26 e
example : tests check_4e3d0b87b23a_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第四十一条（节选）　违反本条例规定的其他违法行为，依照有关法律、法规予以处罚。
处理依据转引核对
-/
def check_0b15e21c1158_41 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "依照有关法律、法规予以处罚", .refer⟩
theorem rule_0b15e21c1158_41 (e : Evidence) :
    inspectCase check_0b15e21c1158_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b15e21c1158_41.situation = .yes ∧ e.responseScope check_0b15e21c1158_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b15e21c1158_41.branch e = .yes ∧
    e.record check_0b15e21c1158_41.branch check_0b15e21c1158_41.response = .yes :=
  documented_iff check_0b15e21c1158_41 e
example : tests check_0b15e21c1158_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第四十三条（节选）　违反本条例规定的违法行为，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_0b15e21c1158_43 : Rule :=
  ⟨"违反本条例规定的违法行为，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_0b15e21c1158_43 (e : Evidence) :
    inspectCase check_0b15e21c1158_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b15e21c1158_43.situation = .yes ∧ e.responseScope check_0b15e21c1158_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b15e21c1158_43.branch e = .yes ∧
    e.record check_0b15e21c1158_43.branch check_0b15e21c1158_43.response = .yes :=
  documented_iff check_0b15e21c1158_43 e
example : tests check_0b15e21c1158_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128252cf96785
原文节选
第三十三条（节选）　单位未按规定办理失业保险登记、申报失业保险费数额的，由县级以上劳动保障行政部门按照国务院《社会保险费征缴暂行条例》的有关规定处罚。
处罚条件及认定核对
-/
def check_de1a15ab58c6_33 : Rule :=
  ⟨"单位未按规定办理失业保险登记、申报失业保险费数额的", "由县级以上劳动保障行政部门按照国务院《社会保险费征缴暂行条例》的有关规定处罚", .impose⟩
theorem rule_de1a15ab58c6_33 (e : Evidence) :
    inspectCase check_de1a15ab58c6_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_de1a15ab58c6_33.situation = .yes ∧ e.responseScope check_de1a15ab58c6_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_de1a15ab58c6_33.branch e = .yes ∧
    e.record check_de1a15ab58c6_33.branch check_de1a15ab58c6_33.response = .yes :=
  documented_iff check_de1a15ab58c6_33 e
example : tests check_de1a15ab58c6_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第七十六条（节选）　安全生产监督管理部门和其他有关部门及其行政执法人员违反本条例第五十六条规定的，责令改正，由有权机关给予行政处分，可以暂扣安全生产行政执法人员的行政执法证件；情节严重构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_57de30009e03_76 : Rule :=
  ⟨"安全生产监督管理部门和其他有关部门及其行政执法人员违反本条例第五十六条规定的", "责令改正，由有权机关给予行政处分，可以暂扣安全生产行政执法人员的行政执法证件", .rectify⟩
theorem rule_57de30009e03_76 (e : Evidence) :
    inspectCase check_57de30009e03_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57de30009e03_76.situation = .yes ∧ e.responseScope check_57de30009e03_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57de30009e03_76.branch e = .yes ∧
    e.record check_57de30009e03_76.branch check_57de30009e03_76.response = .yes :=
  documented_iff check_57de30009e03_76 e
example : tests check_57de30009e03_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第八十条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，依照其规定。
处理依据转引核对
-/
def check_57de30009e03_80 : Rule :=
  ⟨"有关法律、法规对行政处罚的决定机关另有规定的", "依照其规定", .refer⟩
theorem rule_57de30009e03_80 (e : Evidence) :
    inspectCase check_57de30009e03_80 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_57de30009e03_80.situation = .yes ∧ e.responseScope check_57de30009e03_80.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_57de30009e03_80.branch e = .yes ∧
    e.record check_57de30009e03_80.branch check_57de30009e03_80.response = .yes :=
  documented_iff check_57de30009e03_80 e
example : tests check_57de30009e03_80 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省射钉器材安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c021c97b2f4b
原文节选
第二十条（节选）　非法改制、改装射钉器材构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_2ec83db58aa3_20 : Rule :=
  ⟨"非法改制、改装射钉器材构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2ec83db58aa3_20 (e : Evidence) :
    inspectCase check_2ec83db58aa3_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ec83db58aa3_20.situation = .yes ∧ e.responseScope check_2ec83db58aa3_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ec83db58aa3_20.branch e = .yes ∧
    e.record check_2ec83db58aa3_20.branch check_2ec83db58aa3_20.response = .yes :=
  documented_iff check_2ec83db58aa3_20 e
example : tests check_2ec83db58aa3_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第三十九条（节选）　违反本条例第三十一条第二、三款规定的，由省或市、州人民政府广播电视行政部门没收其违法所得，并处违法所得一至二倍的罚款。
处罚条件及认定核对
-/
def check_e334d9eded5e_39 : Rule :=
  ⟨"违反本条例第三十一条第二、三款规定的", "由省或市、州人民政府广播电视行政部门没收其违法所得，并处违法所得一至二倍的罚款", .impose⟩
theorem rule_e334d9eded5e_39 (e : Evidence) :
    inspectCase check_e334d9eded5e_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e334d9eded5e_39.situation = .yes ∧ e.responseScope check_e334d9eded5e_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e334d9eded5e_39.branch e = .yes ∧
    e.record check_e334d9eded5e_39.branch check_e334d9eded5e_39.response = .yes :=
  documented_iff check_e334d9eded5e_39 e
example : tests check_e334d9eded5e_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第四十条（节选）　广播电视行政部门工作人员在广播电视管理工作中滥用职权、玩忽职守、徇私舞弊、收受贿赂的，由有权单位给子行政处分。
处分对象及认定核对
-/
def check_e334d9eded5e_40 : Rule :=
  ⟨"广播电视行政部门工作人员在广播电视管理工作中滥用职权、玩忽职守、徇私舞弊、收受贿赂的", "由有权单位给子行政处分", .discipline⟩
theorem rule_e334d9eded5e_40 (e : Evidence) :
    inspectCase check_e334d9eded5e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e334d9eded5e_40.situation = .yes ∧ e.responseScope check_e334d9eded5e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e334d9eded5e_40.branch e = .yes ∧
    e.record check_e334d9eded5e_40.branch check_e334d9eded5e_40.response = .yes :=
  documented_iff check_e334d9eded5e_40 e
example : tests check_e334d9eded5e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第五十一条（节选）　国家机关工作人员和建筑活动当事人索贿、行贿、受贿、玩忽职守、滥用职权、徇私舞弊的，由所在单位或者有关主管部门依法给予处分；构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_c7d575a98049_51 : Rule :=
  ⟨"国家机关工作人员和建筑活动当事人索贿、行贿、受贿、玩忽职守、滥用职权、徇私舞弊的", "由所在单位或者有关主管部门依法给予处分", .discipline⟩
theorem rule_c7d575a98049_51 (e : Evidence) :
    inspectCase check_c7d575a98049_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c7d575a98049_51.situation = .yes ∧ e.responseScope check_c7d575a98049_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c7d575a98049_51.branch e = .yes ∧
    e.record check_c7d575a98049_51.branch check_c7d575a98049_51.response = .yes :=
  documented_iff check_c7d575a98049_51 e
example : tests check_c7d575a98049_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第三十五条（节选）　违反本条例规定的行为，依照《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》、国务院《建设工程质量管理条例》等有关法律法规的规定予以处罚。
处理依据转引核对
-/
def check_0173abf23bc5_35 : Rule :=
  ⟨"违反本条例规定的行为", "依照《中华人民共和国建筑法》、国务院《建设工程勘察设计管理条例》、国务院《建设工程质量管理条例》等有关法律法规的规定予以处罚", .refer⟩
theorem rule_0173abf23bc5_35 (e : Evidence) :
    inspectCase check_0173abf23bc5_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0173abf23bc5_35.situation = .yes ∧ e.responseScope check_0173abf23bc5_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0173abf23bc5_35.branch e = .yes ∧
    e.record check_0173abf23bc5_35.branch check_0173abf23bc5_35.response = .yes :=
  documented_iff check_0173abf23bc5_35 e
example : tests check_0173abf23bc5_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第三十四条（节选）　违反本条例规定的，依照《行政机关公务员处分条例》、《四川省行政审批违法违纪行为责任追究办法》等法规、规章追究责任。
处理依据转引核对
-/
def check_30b9508c6962_34 : Rule :=
  ⟨"违反本条例规定的", "依照《行政机关公务员处分条例》、《四川省行政审批违法违纪行为责任追究办法》等法规、规章追究责任", .refer⟩
theorem rule_30b9508c6962_34 (e : Evidence) :
    inspectCase check_30b9508c6962_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30b9508c6962_34.situation = .yes ∧ e.responseScope check_30b9508c6962_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30b9508c6962_34.branch e = .yes ∧
    e.record check_30b9508c6962_34.branch check_30b9508c6962_34.response = .yes :=
  documented_iff check_30b9508c6962_34 e
example : tests check_30b9508c6962_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第八十四条（节选）　旅游经营者、旅游从业人员、旅游者违反旅游、生态环境保护、文物保护等有关法律、法规，由有关主管部门依照有关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_c49cfdfca5ba_84 : Rule :=
  ⟨"旅游经营者、旅游从业人员、旅游者违反旅游、生态环境保护、文物保护等有关法律、法规", "由有关主管部门依照有关法律、法规的规定处罚", .impose⟩
theorem rule_c49cfdfca5ba_84 (e : Evidence) :
    inspectCase check_c49cfdfca5ba_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c49cfdfca5ba_84.situation = .yes ∧ e.responseScope check_c49cfdfca5ba_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c49cfdfca5ba_84.branch e = .yes ∧
    e.record check_c49cfdfca5ba_84.branch check_c49cfdfca5ba_84.response = .yes :=
  documented_iff check_c49cfdfca5ba_84 e
example : tests check_c49cfdfca5ba_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第四十八条（节选）　违反本条例规定，损坏村镇规划区内古树名木、文物古迹、风景名胜等设施的，依照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_2ae89507143a_48 : Rule :=
  ⟨"违反本条例规定，损坏村镇规划区内古树名木、文物古迹、风景名胜等设施的", "依照有关法律、法规的规定处罚", .refer⟩
theorem rule_2ae89507143a_48 (e : Evidence) :
    inspectCase check_2ae89507143a_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2ae89507143a_48.situation = .yes ∧ e.responseScope check_2ae89507143a_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2ae89507143a_48.branch e = .yes ∧
    e.record check_2ae89507143a_48.branch check_2ae89507143a_48.response = .yes :=
  documented_iff check_2ae89507143a_48 e
example : tests check_2ae89507143a_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省标准化监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e4ad31d4
原文节选
第二十六条（节选）　产品的标志、标签、使用说明、编码不符合强制性标准要求的，由县级以上标准化行政主管部门责令其限期改正并处以该批产品货值金额10%以上30%以下的罚款。
责令事项及前提核对
-/
def check_69bcf05b0150_26 : Rule :=
  ⟨"产品的标志、标签、使用说明、编码不符合强制性标准要求的", "由县级以上标准化行政主管部门责令其限期改正并处以该批产品货值金额10%以上30%以下的罚款", .rectify⟩
theorem rule_69bcf05b0150_26 (e : Evidence) :
    inspectCase check_69bcf05b0150_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_69bcf05b0150_26.situation = .yes ∧ e.responseScope check_69bcf05b0150_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_69bcf05b0150_26.branch e = .yes ∧
    e.record check_69bcf05b0150_26.branch check_69bcf05b0150_26.response = .yes :=
  documented_iff check_69bcf05b0150_26 e
example : tests check_69bcf05b0150_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第二十二条（节选）　违反本条例规定的其他违法行为，依照有关法律法规予以处罚。
处理依据转引核对
-/
def check_ff6dbec764d2_22 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "依照有关法律法规予以处罚", .refer⟩
theorem rule_ff6dbec764d2_22 (e : Evidence) :
    inspectCase check_ff6dbec764d2_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff6dbec764d2_22.situation = .yes ∧ e.responseScope check_ff6dbec764d2_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff6dbec764d2_22.branch e = .yes ∧
    e.record check_ff6dbec764d2_22.branch check_ff6dbec764d2_22.response = .yes :=
  documented_iff check_ff6dbec764d2_22 e
example : tests check_ff6dbec764d2_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第三十七条（节选）　违反本条例第二十八条第一款第一项、第二项、第三项规定，依照本条例第三十三条规定予以处罚，并吊销河道采砂许可证；造成损失的，依法赔偿。
处理依据转引核对
-/
def check_eed328498255_37 : Rule :=
  ⟨"违反本条例第二十八条第一款第一项、第二项、第三项规定", "依照本条例第三十三条规定予以处罚，并吊销河道采砂许可证", .refer⟩
theorem rule_eed328498255_37 (e : Evidence) :
    inspectCase check_eed328498255_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eed328498255_37.situation = .yes ∧ e.responseScope check_eed328498255_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eed328498255_37.branch e = .yes ∧
    e.record check_eed328498255_37.branch check_eed328498255_37.response = .yes :=
  documented_iff check_eed328498255_37 e
example : tests check_eed328498255_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十二条（节选）　消费者因商品缺陷受到人身、财产损害的，可以向销售者要求赔偿，也可以向生产者要求赔偿。
赔偿和致损归属核对
-/
def check_4ba3cd5029e6_62 : Rule :=
  ⟨"消费者因商品缺陷受到人身、财产损害的", "可以向销售者要求赔偿，也可以向生产者要求赔偿", .compensate⟩
theorem rule_4ba3cd5029e6_62 (e : Evidence) :
    inspectCase check_4ba3cd5029e6_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ba3cd5029e6_62.situation = .yes ∧ e.responseScope check_4ba3cd5029e6_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ba3cd5029e6_62.branch e = .yes ∧
    e.record check_4ba3cd5029e6_62.branch check_4ba3cd5029e6_62.response = .yes :=
  documented_iff check_4ba3cd5029e6_62 e
example : tests check_4ba3cd5029e6_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十七条（节选）　经营者因无理拒绝、无故拖延等行为，造成消费者人身、财产损害的，应当承担相应的赔偿责任。
赔偿和致损归属核对
-/
def check_4ba3cd5029e6_67 : Rule :=
  ⟨"经营者因无理拒绝、无故拖延等行为，造成消费者人身、财产损害的", "应当承担相应的赔偿责任", .compensate⟩
theorem rule_4ba3cd5029e6_67 (e : Evidence) :
    inspectCase check_4ba3cd5029e6_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ba3cd5029e6_67.situation = .yes ∧ e.responseScope check_4ba3cd5029e6_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ba3cd5029e6_67.branch e = .yes ∧
    e.record check_4ba3cd5029e6_67.branch check_4ba3cd5029e6_67.response = .yes :=
  documented_iff check_4ba3cd5029e6_67 e
example : tests check_4ba3cd5029e6_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第四十六条（节选）　违反本条例的规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_0f49f4e0d995_46 : Rule :=
  ⟨"违反本条例的规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0f49f4e0d995_46 (e : Evidence) :
    inspectCase check_0f49f4e0d995_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0f49f4e0d995_46.situation = .yes ∧ e.responseScope check_0f49f4e0d995_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0f49f4e0d995_46.branch e = .yes ∧
    e.record check_0f49f4e0d995_46.branch check_0f49f4e0d995_46.response = .yes :=
  documented_iff check_0f49f4e0d995_46 e
example : tests check_0f49f4e0d995_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第二十一条（节选）　非法出借、转让社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的，由有关部门依法追究法律责任。
追责前提及认定核对
-/
def check_8b2d32049fc0_21 : Rule :=
  ⟨"非法出借、转让社会保障卡，冒领、冒用、盗用他人社会保障卡，伪造、变造、买卖社会保障卡，买卖或者使用伪造、变造的社会保障卡的", "由有关部门依法追究法律责任", .liability⟩
theorem rule_8b2d32049fc0_21 (e : Evidence) :
    inspectCase check_8b2d32049fc0_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8b2d32049fc0_21.situation = .yes ∧ e.responseScope check_8b2d32049fc0_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8b2d32049fc0_21.branch e = .yes ∧
    e.record check_8b2d32049fc0_21.branch check_8b2d32049fc0_21.response = .yes :=
  documented_iff check_8b2d32049fc0_21 e
example : tests check_8b2d32049fc0_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第四十二条（节选）　违反法律法规规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_931a7814ace7_42 : Rule :=
  ⟨"违反法律法规规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_931a7814ace7_42 (e : Evidence) :
    inspectCase check_931a7814ace7_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_931a7814ace7_42.situation = .yes ∧ e.responseScope check_931a7814ace7_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_931a7814ace7_42.branch e = .yes ∧
    e.record check_931a7814ace7_42.branch check_931a7814ace7_42.response = .yes :=
  documented_iff check_931a7814ace7_42 e
example : tests check_931a7814ace7_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第五十二条（节选）　违反本条例的规定，涉嫌犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_1da57659e7a6_52 : Rule :=
  ⟨"违反本条例的规定，涉嫌犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_1da57659e7a6_52 (e : Evidence) :
    inspectCase check_1da57659e7a6_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1da57659e7a6_52.situation = .yes ∧ e.responseScope check_1da57659e7a6_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1da57659e7a6_52.branch e = .yes ∧
    e.record check_1da57659e7a6_52.branch check_1da57659e7a6_52.response = .yes :=
  documented_iff check_1da57659e7a6_52 e
example : tests check_1da57659e7a6_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第三十四条（节选）　违反本条例第二十三条的规定，未经许可向农民销售蚕种的，责令立即停止销售；拒不停止的，没收蚕种及其收入，并处相当于违法所得四至八倍的罚款。
责令事项及前提核对
-/
def check_d25c6b33b03c_34 : Rule :=
  ⟨"违反本条例第二十三条的规定，未经许可向农民销售蚕种的", "责令立即停止销售", .rectify⟩
theorem rule_d25c6b33b03c_34 (e : Evidence) :
    inspectCase check_d25c6b33b03c_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d25c6b33b03c_34.situation = .yes ∧ e.responseScope check_d25c6b33b03c_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d25c6b33b03c_34.branch e = .yes ∧
    e.record check_d25c6b33b03c_34.branch check_d25c6b33b03c_34.response = .yes :=
  documented_iff check_d25c6b33b03c_34 e
example : tests check_d25c6b33b03c_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第三十九条（节选）　违反本条例其他规定的，由工商、技术监督、物价、环境保护等行政主管部门依法予以处罚。
处罚条件及认定核对
-/
def check_d25c6b33b03c_39 : Rule :=
  ⟨"违反本条例其他规定的", "由工商、技术监督、物价、环境保护等行政主管部门依法予以处罚", .impose⟩
theorem rule_d25c6b33b03c_39 (e : Evidence) :
    inspectCase check_d25c6b33b03c_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d25c6b33b03c_39.situation = .yes ∧ e.responseScope check_d25c6b33b03c_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d25c6b33b03c_39.branch e = .yes ∧
    e.record check_d25c6b33b03c_39.branch check_d25c6b33b03c_39.response = .yes :=
  documented_iff check_d25c6b33b03c_39 e
example : tests check_d25c6b33b03c_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第七十一条（节选）　对破坏赤水河流域自然资源、污染赤水河流域环境、损害赤水河流域生态系统等违法行为，本条例未作行政处罚规定的，适用有关法律、行政法规的规定。
处理依据转引核对
-/
def check_f328f43bb027_71 : Rule :=
  ⟨"对破坏赤水河流域自然资源、污染赤水河流域环境、损害赤水河流域生态系统等违法行为，本条例未作行政处罚规定的", "适用有关法律、行政法规的规定", .refer⟩
theorem rule_f328f43bb027_71 (e : Evidence) :
    inspectCase check_f328f43bb027_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f328f43bb027_71.situation = .yes ∧ e.responseScope check_f328f43bb027_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f328f43bb027_71.branch e = .yes ∧
    e.record check_f328f43bb027_71.branch check_f328f43bb027_71.response = .yes :=
  documented_iff check_f328f43bb027_71 e
example : tests check_f328f43bb027_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第四十五条（节选）　违反本条例第十五条第一款、第三十三条、第三十四条、第四十二条第一项规定的，按照《中华人民共和国邮政法》有关规定进行处罚。
处理依据转引核对
-/
def check_128215ca4c03_45 : Rule :=
  ⟨"违反本条例第十五条第一款、第三十三条、第三十四条、第四十二条第一项规定的", "按照《中华人民共和国邮政法》有关规定进行处罚", .refer⟩
theorem rule_128215ca4c03_45 (e : Evidence) :
    inspectCase check_128215ca4c03_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_128215ca4c03_45.situation = .yes ∧ e.responseScope check_128215ca4c03_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_128215ca4c03_45.branch e = .yes ∧
    e.record check_128215ca4c03_45.branch check_128215ca4c03_45.response = .yes :=
  documented_iff check_128215ca4c03_45 e
example : tests check_128215ca4c03_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第四十七条（节选）　邮政企业、快递企业未按照规定向用户明示其业务资费标准，或者有其他价格违法行为的，由政府价格主管部门依照《中华人民共和国价格法》的规定处罚。
处罚条件及认定核对
-/
def check_128215ca4c03_47 : Rule :=
  ⟨"邮政企业、快递企业未按照规定向用户明示其业务资费标准，或者有其他价格违法行为的", "由政府价格主管部门依照《中华人民共和国价格法》的规定处罚", .impose⟩
theorem rule_128215ca4c03_47 (e : Evidence) :
    inspectCase check_128215ca4c03_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_128215ca4c03_47.situation = .yes ∧ e.responseScope check_128215ca4c03_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_128215ca4c03_47.branch e = .yes ∧
    e.record check_128215ca4c03_47.branch check_128215ca4c03_47.response = .yes :=
  documented_iff check_128215ca4c03_47 e
example : tests check_128215ca4c03_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第五十条（节选）　邮政管理部门工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_128215ca4c03_50 : Rule :=
  ⟨"邮政管理部门工作人员在监督管理工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_128215ca4c03_50 (e : Evidence) :
    inspectCase check_128215ca4c03_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_128215ca4c03_50.situation = .yes ∧ e.responseScope check_128215ca4c03_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_128215ca4c03_50.branch e = .yes ∧
    e.record check_128215ca4c03_50.branch check_128215ca4c03_50.response = .yes :=
  documented_iff check_128215ca4c03_50 e
example : tests check_128215ca4c03_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十五条（节选）　违反第六条规定，采伐和损害重点保护地区植被的，责令赔偿损失，补种或者恢复相当于被损害面积10倍以上的植被，并处以违法所得5至8倍的罚款；难以计算违法所得的，根据情节轻重处以500元至2万元的罚款；情节严重，构成犯罪的，由司法机关依法对直接责任人追究刑事责任。
责令事项及前提核对
-/
def check_7a3dcbde77b3_25 : Rule :=
  ⟨"违反第六条规定，采伐和损害重点保护地区植被的", "责令赔偿损失，补种或者恢复相当于被损害面积10倍以上的植被，并处以违法所得5至8倍的罚款", .rectify⟩
theorem rule_7a3dcbde77b3_25 (e : Evidence) :
    inspectCase check_7a3dcbde77b3_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a3dcbde77b3_25.situation = .yes ∧ e.responseScope check_7a3dcbde77b3_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a3dcbde77b3_25.branch e = .yes ∧
    e.record check_7a3dcbde77b3_25.branch check_7a3dcbde77b3_25.response = .yes :=
  documented_iff check_7a3dcbde77b3_25 e
example : tests check_7a3dcbde77b3_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十七条（节选）　违反第八条规定，对水源涵养林体系的林木进行皆伐的，责令赔偿损失，补种皆伐面积10倍的树木，没收皆伐的全部林木和违法所得，并处以违法所得5至10倍的罚款。
责令事项及前提核对
-/
def check_7a3dcbde77b3_27 : Rule :=
  ⟨"违反第八条规定，对水源涵养林体系的林木进行皆伐的", "责令赔偿损失，补种皆伐面积10倍的树木，没收皆伐的全部林木和违法所得，并处以违法所得5至10倍的罚款", .rectify⟩
theorem rule_7a3dcbde77b3_27 (e : Evidence) :
    inspectCase check_7a3dcbde77b3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a3dcbde77b3_27.situation = .yes ∧ e.responseScope check_7a3dcbde77b3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a3dcbde77b3_27.branch e = .yes ∧
    e.record check_7a3dcbde77b3_27.branch check_7a3dcbde77b3_27.response = .yes :=
  documented_iff check_7a3dcbde77b3_27 e
example : tests check_7a3dcbde77b3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十八条（节选）　违反第十四条规定，未经批准在主要江河常年洪水位以上两岸的200米范围内挖沙、淘金、采石、取土的，责令停止其违法行为，没收开挖出的产品和违法所得，并处以违法所得3至7倍的罚款；情节严重，构成犯罪的，由司法机关依法对直接责任人追究刑事责任。
责令事项及前提核对
-/
def check_7a3dcbde77b3_28 : Rule :=
  ⟨"违反第十四条规定，未经批准在主要江河常年洪水位以上两岸的200米范围内挖沙、淘金、采石、取土的", "责令停止其违法行为，没收开挖出的产品和违法所得，并处以违法所得3至7倍的罚款", .rectify⟩
theorem rule_7a3dcbde77b3_28 (e : Evidence) :
    inspectCase check_7a3dcbde77b3_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a3dcbde77b3_28.situation = .yes ∧ e.responseScope check_7a3dcbde77b3_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a3dcbde77b3_28.branch e = .yes ∧
    e.record check_7a3dcbde77b3_28.branch check_7a3dcbde77b3_28.response = .yes :=
  documented_iff check_7a3dcbde77b3_28 e
example : tests check_7a3dcbde77b3_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第二十九条（节选）　国家工作人员因失职或越权审批造成水源涵养损失的，由当事人所在单位或者上级有关机关给予行政处分，并处以罚款；情节严重，构成犯罪的，由司法机关依法追究刑事责任。
处分对象及认定核对
-/
def check_7a3dcbde77b3_29 : Rule :=
  ⟨"国家工作人员因失职或越权审批造成水源涵养损失的", "由当事人所在单位或者上级有关机关给予行政处分，并处以罚款", .discipline⟩
theorem rule_7a3dcbde77b3_29 (e : Evidence) :
    inspectCase check_7a3dcbde77b3_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7a3dcbde77b3_29.situation = .yes ∧ e.responseScope check_7a3dcbde77b3_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7a3dcbde77b3_29.branch e = .yes ∧
    e.record check_7a3dcbde77b3_29.branch check_7a3dcbde77b3_29.response = .yes :=
  documented_iff check_7a3dcbde77b3_29 e
example : tests check_7a3dcbde77b3_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第四十一条（节选）　违反本条例第十三条的规定，不按照批准的总体规划和作业设计施工的，责令限期改正；拒不改正造成经济损失的，责令赔偿损失，没收非法所得，并处以相当于施工费用二倍以下的罚款。
责令事项及前提核对
-/
def check_e5ac3e7d973e_41 : Rule :=
  ⟨"违反本条例第十三条的规定，不按照批准的总体规划和作业设计施工的", "责令限期改正", .rectify⟩
theorem rule_e5ac3e7d973e_41 (e : Evidence) :
    inspectCase check_e5ac3e7d973e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e5ac3e7d973e_41.situation = .yes ∧ e.responseScope check_e5ac3e7d973e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e5ac3e7d973e_41.branch e = .yes ∧
    e.record check_e5ac3e7d973e_41.branch check_e5ac3e7d973e_41.response = .yes :=
  documented_iff check_e5ac3e7d973e_41 e
example : tests check_e5ac3e7d973e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第三十八条（节选）　违反本条例第二十九条第四项规定的，由阆中古城保护管理机构或者有关部门依照法定权限，责令停止违法行为、限期恢复原状或者采取其他补救措施，可以并处工程造价百分之五以上、百分之十以下的罚款。
责令事项及前提核对
-/
def check_0ee331bcb530_38 : Rule :=
  ⟨"违反本条例第二十九条第四项规定的", "由阆中古城保护管理机构或者有关部门依照法定权限，责令停止违法行为、限期恢复原状或者采取其他补救措施，可以并处工程造价百分之五以上、百分之十以下的罚款", .rectify⟩
theorem rule_0ee331bcb530_38 (e : Evidence) :
    inspectCase check_0ee331bcb530_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ee331bcb530_38.situation = .yes ∧ e.responseScope check_0ee331bcb530_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ee331bcb530_38.branch e = .yes ∧
    e.record check_0ee331bcb530_38.branch check_0ee331bcb530_38.response = .yes :=
  documented_iff check_0ee331bcb530_38 e
example : tests check_0ee331bcb530_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第四十五条（节选）　违法行为造成水污染损害的，依法承担民事赔偿责任。
赔偿和致损归属核对
-/
def check_9a7ad601dfb4_45 : Rule :=
  ⟨"违法行为造成水污染损害的", "依法承担民事赔偿责任", .compensate⟩
theorem rule_9a7ad601dfb4_45 (e : Evidence) :
    inspectCase check_9a7ad601dfb4_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a7ad601dfb4_45.situation = .yes ∧ e.responseScope check_9a7ad601dfb4_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a7ad601dfb4_45.branch e = .yes ∧
    e.record check_9a7ad601dfb4_45.branch check_9a7ad601dfb4_45.response = .yes :=
  documented_iff check_9a7ad601dfb4_45 e
example : tests check_9a7ad601dfb4_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

end LocalLaw.Supplement
