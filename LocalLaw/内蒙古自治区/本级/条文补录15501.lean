import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第五十六条（节选）　违反本条例规定，擅自撤销或者合并公立中医医疗机构的，由上一级人民政府责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_ee63266b09b3_56 : Rule :=
  ⟨"违反本条例规定，擅自撤销或者合并公立中医医疗机构的", "由上一级人民政府责令限期改正", .rectify⟩
theorem rule_ee63266b09b3_56 (e : Evidence) :
    inspectCase check_ee63266b09b3_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee63266b09b3_56.situation = .yes ∧ e.responseScope check_ee63266b09b3_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee63266b09b3_56.branch e = .yes ∧
    e.record check_ee63266b09b3_56.branch check_ee63266b09b3_56.response = .yes :=
  documented_iff check_ee63266b09b3_56 e
example : tests check_ee63266b09b3_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第三十四条（节选）　违反本条例第十六条第四项规定，使用未经岗前培训的作业人员实施人工影响天气作业的，由旗县级以上气象主管机构责令改正，给予警告，可以并处10万元以下的罚款；
明示条件分句·处罚条件及认定核对
-/
def check_7472505594c4_34 : Rule :=
  ⟨"违反本条例第十六条第四项规定，使用未经岗前培训的作业人员实施人工影响天气作业的", "由旗县级以上气象主管机构责令改正，给予警告，可以并处10万元以下的罚款", .impose⟩
theorem rule_7472505594c4_34 (e : Evidence) :
    inspectCase check_7472505594c4_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7472505594c4_34.situation = .yes ∧ e.responseScope check_7472505594c4_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7472505594c4_34.branch e = .yes ∧
    e.record check_7472505594c4_34.branch check_7472505594c4_34.response = .yes :=
  documented_iff check_7472505594c4_34 e
example : tests check_7472505594c4_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三十九条（节选）　企业违反本条例规定，无正当理由降低协商代表工资、福利待遇的，由人力资源社会保障行政部门责令企业补发其应得的工资、福利待遇。
明示条件分句·责令事项及前提核对
-/
def check_4a1dbb6d9782_39 : Rule :=
  ⟨"企业违反本条例规定，无正当理由降低协商代表工资、福利待遇的", "由人力资源社会保障行政部门责令企业补发其应得的工资、福利待遇", .rectify⟩
theorem rule_4a1dbb6d9782_39 (e : Evidence) :
    inspectCase check_4a1dbb6d9782_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4a1dbb6d9782_39.situation = .yes ∧ e.responseScope check_4a1dbb6d9782_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4a1dbb6d9782_39.branch e = .yes ∧
    e.record check_4a1dbb6d9782_39.branch check_4a1dbb6d9782_39.response = .yes :=
  documented_iff check_4a1dbb6d9782_39 e
example : tests check_4a1dbb6d9782_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《内蒙古自治区反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb159e07038e
原文节选
第三十七条（节选）　学校、幼儿园、医疗机构、居民委员会、嘎查村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十条规定向公安机关报案，造成严重后果的，由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_ac0b4c0a419e_37 : Rule :=
  ⟨"学校、幼儿园、医疗机构、居民委员会、嘎查村民委员会、社会工作服务机构、救助管理机构、福利机构及其工作人员未依照本条例第二十条规定向公安机关报案，造成严重后果的", "由上级主管部门或者本单位对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ac0b4c0a419e_37 (e : Evidence) :
    inspectCase check_ac0b4c0a419e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ac0b4c0a419e_37.situation = .yes ∧ e.responseScope check_ac0b4c0a419e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ac0b4c0a419e_37.branch e = .yes ∧
    e.record check_ac0b4c0a419e_37.branch check_ac0b4c0a419e_37.response = .yes :=
  documented_iff check_ac0b4c0a419e_37 e
example : tests check_ac0b4c0a419e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三十五条（节选）　违反本条例规定的行为，《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等有关法律、法规已经作出具体处罚规定的，从其规定，由保护区管理机构依照职责进行处罚。
明示条件分句·处理依据转引核对
-/
def check_67ce7b90eb86_35 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》等有关法律、法规已经作出具体处罚规定的", "从其规定，由保护区管理机构依照职责进行处罚", .refer⟩
theorem rule_67ce7b90eb86_35 (e : Evidence) :
    inspectCase check_67ce7b90eb86_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_67ce7b90eb86_35.situation = .yes ∧ e.responseScope check_67ce7b90eb86_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_67ce7b90eb86_35.branch e = .yes ∧
    e.record check_67ce7b90eb86_35.branch check_67ce7b90eb86_35.response = .yes :=
  documented_iff check_67ce7b90eb86_35 e
example : tests check_67ce7b90eb86_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第四十五条（节选）　贪污、挪用、私分、截留、拖欠房屋征收补偿费用的，责令改正，追回有关款项，限期退还违法所得，对有关责任单位通报批评、给予警告；
明示条件分句·处罚条件及认定核对
-/
def check_ffa789dfe62e_45 : Rule :=
  ⟨"贪污、挪用、私分、截留、拖欠房屋征收补偿费用的", "责令改正，追回有关款项，限期退还违法所得，对有关责任单位通报批评、给予警告", .impose⟩
theorem rule_ffa789dfe62e_45 (e : Evidence) :
    inspectCase check_ffa789dfe62e_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ffa789dfe62e_45.situation = .yes ∧ e.responseScope check_ffa789dfe62e_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ffa789dfe62e_45.branch e = .yes ∧
    e.record check_ffa789dfe62e_45.branch check_ffa789dfe62e_45.response = .yes :=
  documented_iff check_ffa789dfe62e_45 e
example : tests check_ffa789dfe62e_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第五十六条（节选）　因交通、生产等事故造成城镇绿地及设施损坏的，由事故责任人恢复原状或者依法赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_06852a159302_56 : Rule :=
  ⟨"因交通、生产等事故造成城镇绿地及设施损坏的", "由事故责任人恢复原状或者依法赔偿", .compensate⟩
theorem rule_06852a159302_56 (e : Evidence) :
    inspectCase check_06852a159302_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_06852a159302_56.situation = .yes ∧ e.responseScope check_06852a159302_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_06852a159302_56.branch e = .yes ∧
    e.record check_06852a159302_56.branch check_06852a159302_56.response = .yes :=
  documented_iff check_06852a159302_56 e
example : tests check_06852a159302_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第六十四条（节选）　违反本条例第五十条第二款规定，投资承包经营宗教活动场所或者大型露天宗教造像、对宗教活动场所进行商业运作、将宗教活动场所作为企业资产打包上市或者进行资本运作、以宗教名义进行商业宣传的，由宗教事务部门会同市场监督管理、公安等部门责令改正，并没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_2e018201071f_64 : Rule :=
  ⟨"违反本条例第五十条第二款规定，投资承包经营宗教活动场所或者大型露天宗教造像、对宗教活动场所进行商业运作、将宗教活动场所作为企业资产打包上市或者进行资本运作、以宗教名义进行商业宣传的", "由宗教事务部门会同市场监督管理、公安等部门责令改正，并没收违法所得", .impose⟩
theorem rule_2e018201071f_64 (e : Evidence) :
    inspectCase check_2e018201071f_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e018201071f_64.situation = .yes ∧ e.responseScope check_2e018201071f_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e018201071f_64.branch e = .yes ∧
    e.record check_2e018201071f_64.branch check_2e018201071f_64.response = .yes :=
  documented_iff check_2e018201071f_64 e
example : tests check_2e018201071f_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第六十八条（节选）　买卖或者以其他形式非法转让土地的，由旗县级以上人民政府自然资源主管部门没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_6e04ed47fe64_68 : Rule :=
  ⟨"买卖或者以其他形式非法转让土地的", "由旗县级以上人民政府自然资源主管部门没收违法所得", .impose⟩
theorem rule_6e04ed47fe64_68 (e : Evidence) :
    inspectCase check_6e04ed47fe64_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6e04ed47fe64_68.situation = .yes ∧ e.responseScope check_6e04ed47fe64_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6e04ed47fe64_68.branch e = .yes ∧
    e.record check_6e04ed47fe64_68.branch check_6e04ed47fe64_68.response = .yes :=
  documented_iff check_6e04ed47fe64_68 e
example : tests check_6e04ed47fe64_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三十一条（节选）　违反本办法第十条和第二十条规定，生产、销售和使用假药、劣药的，由药品监督管理部门依照《中华人民共和国药品管理法》第一百一十六条至一百一十九条的规定给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a3bd5ca8520a_31 : Rule :=
  ⟨"违反本办法第十条和第二十条规定，生产、销售和使用假药、劣药的", "由药品监督管理部门依照《中华人民共和国药品管理法》第一百一十六条至一百一十九条的规定给予处罚", .impose⟩
theorem rule_a3bd5ca8520a_31 (e : Evidence) :
    inspectCase check_a3bd5ca8520a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3bd5ca8520a_31.situation = .yes ∧ e.responseScope check_a3bd5ca8520a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3bd5ca8520a_31.branch e = .yes ∧
    e.record check_a3bd5ca8520a_31.branch check_a3bd5ca8520a_31.response = .yes :=
  documented_iff check_a3bd5ca8520a_31 e
example : tests check_a3bd5ca8520a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第三十七条（节选）　违反本办法关于药品价格和广告管理规定的，依照《中华人民共和国价格法》和《中华人民共和国广告法》的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_a3bd5ca8520a_37 : Rule :=
  ⟨"违反本办法关于药品价格和广告管理规定的", "依照《中华人民共和国价格法》和《中华人民共和国广告法》的规定予以处罚", .refer⟩
theorem rule_a3bd5ca8520a_37 (e : Evidence) :
    inspectCase check_a3bd5ca8520a_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a3bd5ca8520a_37.situation = .yes ∧ e.responseScope check_a3bd5ca8520a_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a3bd5ca8520a_37.branch e = .yes ∧
    e.record check_a3bd5ca8520a_37.branch check_a3bd5ca8520a_37.response = .yes :=
  documented_iff check_a3bd5ca8520a_37 e
example : tests check_a3bd5ca8520a_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第三十四条（节选）　违反本条例规定的行为，《中华人民共和国兵役法》、《征兵工作条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_d6f02c8458f9_34 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国兵役法》、《征兵工作条例》等国家有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_d6f02c8458f9_34 (e : Evidence) :
    inspectCase check_d6f02c8458f9_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6f02c8458f9_34.situation = .yes ∧ e.responseScope check_d6f02c8458f9_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6f02c8458f9_34.branch e = .yes ∧
    e.record check_d6f02c8458f9_34.branch check_d6f02c8458f9_34.response = .yes :=
  documented_iff check_d6f02c8458f9_34 e
example : tests check_d6f02c8458f9_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019660b1bce33b1f
原文节选
第四十三条（节选）　无障碍设施所有权人或者管理人不履行维护管理职责，致使无障碍设施无法正常、安全使用，造成使用人人身伤害、财产损失的，依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_98fb0441b9e6_43 : Rule :=
  ⟨"无障碍设施所有权人或者管理人不履行维护管理职责，致使无障碍设施无法正常、安全使用，造成使用人人身伤害、财产损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_98fb0441b9e6_43 (e : Evidence) :
    inspectCase check_98fb0441b9e6_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_98fb0441b9e6_43.situation = .yes ∧ e.responseScope check_98fb0441b9e6_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_98fb0441b9e6_43.branch e = .yes ∧
    e.record check_98fb0441b9e6_43.branch check_98fb0441b9e6_43.response = .yes :=
  documented_iff check_98fb0441b9e6_43 e
example : tests check_98fb0441b9e6_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十六条（节选）　违反本条例规定，生产、经营假、劣林木种子和未取得林木种子生产经营许可证或者伪造、变造、买卖、租借林木种子生产经营许可证，或者未按照林木种子生产经营许可证的规定生产、经营林木种子的，依照国家有关法律、法规的规定进行处罚。
明示条件分句·处理依据转引核对
-/
def check_740fc5c5dd7d_26 : Rule :=
  ⟨"违反本条例规定，生产、经营假、劣林木种子和未取得林木种子生产经营许可证或者伪造、变造、买卖、租借林木种子生产经营许可证，或者未按照林木种子生产经营许可证的规定生产、经营林木种子的", "依照国家有关法律、法规的规定进行处罚", .refer⟩
theorem rule_740fc5c5dd7d_26 (e : Evidence) :
    inspectCase check_740fc5c5dd7d_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_740fc5c5dd7d_26.situation = .yes ∧ e.responseScope check_740fc5c5dd7d_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_740fc5c5dd7d_26.branch e = .yes ∧
    e.record check_740fc5c5dd7d_26.branch check_740fc5c5dd7d_26.response = .yes :=
  documented_iff check_740fc5c5dd7d_26 e
example : tests check_740fc5c5dd7d_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区查处生产和销售假冒伪劣商品行为的规定》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b8188712034
原文节选
第十九条（节选）　违反本规定第十条规定，在检查生产、销售假冒伪劣商品行为时，当事人未如实说明情况、未提供有关资料，或者拖延、阻碍履行公务的，给予警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_2593753e4812_19 : Rule :=
  ⟨"违反本规定第十条规定，在检查生产、销售假冒伪劣商品行为时，当事人未如实说明情况、未提供有关资料，或者拖延、阻碍履行公务的", "给予警告，责令改正", .impose⟩
theorem rule_2593753e4812_19 (e : Evidence) :
    inspectCase check_2593753e4812_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2593753e4812_19.situation = .yes ∧ e.responseScope check_2593753e4812_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2593753e4812_19.branch e = .yes ∧
    e.record check_2593753e4812_19.branch check_2593753e4812_19.response = .yes :=
  documented_iff check_2593753e4812_19 e
example : tests check_2593753e4812_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第六十二条（节选）　违反本条例规定的行为，《中华人民共和国消防法》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_f1006d1b24f5_62 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国消防法》等国家有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_f1006d1b24f5_62 (e : Evidence) :
    inspectCase check_f1006d1b24f5_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1006d1b24f5_62.situation = .yes ∧ e.responseScope check_f1006d1b24f5_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1006d1b24f5_62.branch e = .yes ∧
    e.record check_f1006d1b24f5_62.branch check_f1006d1b24f5_62.response = .yes :=
  documented_iff check_f1006d1b24f5_62 e
example : tests check_f1006d1b24f5_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c42ef6f5c
原文节选
第三十七条（节选）　违反本条例规定的行为，《中华人民共和国治安管理处罚法》《中华人民共和国电信条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
明示条件分句·处理依据转引核对
-/
def check_4ec95f7c3ceb_37 : Rule :=
  ⟨"违反本条例规定的行为，《中华人民共和国治安管理处罚法》《中华人民共和国电信条例》等国家有关法律、法规已经作出具体处罚规定的", "从其规定", .refer⟩
theorem rule_4ec95f7c3ceb_37 (e : Evidence) :
    inspectCase check_4ec95f7c3ceb_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ec95f7c3ceb_37.situation = .yes ∧ e.responseScope check_4ec95f7c3ceb_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ec95f7c3ceb_37.branch e = .yes ∧
    e.record check_4ec95f7c3ceb_37.branch check_4ec95f7c3ceb_37.response = .yes :=
  documented_iff check_4ec95f7c3ceb_37 e
example : tests check_4ec95f7c3ceb_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第四十二条（节选）　违反本条例规定，驾驶未经登记或者未按照规定在车辆指定位置悬挂、故意遮挡、污损号牌的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处警告或者50元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9139632c2e46_42 : Rule :=
  ⟨"违反本条例规定，驾驶未经登记或者未按照规定在车辆指定位置悬挂、故意遮挡、污损号牌的电动自行车上道路行驶的", "由公安机关交通管理部门责令改正，处警告或者50元罚款", .impose⟩
theorem rule_9139632c2e46_42 (e : Evidence) :
    inspectCase check_9139632c2e46_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9139632c2e46_42.situation = .yes ∧ e.responseScope check_9139632c2e46_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9139632c2e46_42.branch e = .yes ∧
    e.record check_9139632c2e46_42.branch check_9139632c2e46_42.response = .yes :=
  documented_iff check_9139632c2e46_42 e
example : tests check_9139632c2e46_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第四十三条（节选）　违反本条例规定，过渡期通行号牌有效期满后仍上道路行驶的，由公安机关交通管理部门责令改正，处警告或者50元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_9139632c2e46_43 : Rule :=
  ⟨"违反本条例规定，过渡期通行号牌有效期满后仍上道路行驶的", "由公安机关交通管理部门责令改正，处警告或者50元罚款", .impose⟩
theorem rule_9139632c2e46_43 (e : Evidence) :
    inspectCase check_9139632c2e46_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9139632c2e46_43.situation = .yes ∧ e.responseScope check_9139632c2e46_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9139632c2e46_43.branch e = .yes ∧
    e.record check_9139632c2e46_43.branch check_9139632c2e46_43.response = .yes :=
  documented_iff check_9139632c2e46_43 e
example : tests check_9139632c2e46_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
