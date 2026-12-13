import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第五十三条（节选）　违反本条例规定的其他行为，依照《中华人民共和国专利法》及其有关法律、法规处罚。
处理依据转引核对
-/
def check_f7f5119d8a14_53 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照《中华人民共和国专利法》及其有关法律、法规处罚", .refer⟩
theorem rule_f7f5119d8a14_53 (e : Evidence) :
    inspectCase check_f7f5119d8a14_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f7f5119d8a14_53.situation = .yes ∧ e.responseScope check_f7f5119d8a14_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f7f5119d8a14_53.branch e = .yes ∧
    e.record check_f7f5119d8a14_53.branch check_f7f5119d8a14_53.response = .yes :=
  documented_iff check_f7f5119d8a14_53 e
example : tests check_f7f5119d8a14_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第四十条（节选）　违反本条例规定的其他违法行为，由工商、税务、人力资源和社会保障、价格、质量技术监督、卫生和计划生育、环境保护等行政管理部门在各自的职权范围内依法予以处罚。
处罚条件及认定核对
-/
def check_2b3f3302ce0d_40 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "由工商、税务、人力资源和社会保障、价格、质量技术监督、卫生和计划生育、环境保护等行政管理部门在各自的职权范围内依法予以处罚", .impose⟩
theorem rule_2b3f3302ce0d_40 (e : Evidence) :
    inspectCase check_2b3f3302ce0d_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b3f3302ce0d_40.situation = .yes ∧ e.responseScope check_2b3f3302ce0d_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b3f3302ce0d_40.branch e = .yes ∧
    e.record check_2b3f3302ce0d_40.branch check_2b3f3302ce0d_40.response = .yes :=
  documented_iff check_2b3f3302ce0d_40 e
example : tests check_2b3f3302ce0d_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第四十三条（节选）　国家机关及其工作人员有其他违法行使职权的行为，或者徇私舞弊、收受贿赂，或者侵犯个体工商户和私营企业合法权益，情节严重的，由其上级主管部门或者所在单位或者行政监察机关对主要负责人和直接责任人给予行政处分；需要追究刑事责任的，由司法机关依法予以追究。
处分对象及认定核对
-/
def check_2b3f3302ce0d_43 : Rule :=
  ⟨"国家机关及其工作人员有其他违法行使职权的行为，或者徇私舞弊、收受贿赂，或者侵犯个体工商户和私营企业合法权益，情节严重的", "由其上级主管部门或者所在单位或者行政监察机关对主要负责人和直接责任人给予行政处分", .discipline⟩
theorem rule_2b3f3302ce0d_43 (e : Evidence) :
    inspectCase check_2b3f3302ce0d_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b3f3302ce0d_43.situation = .yes ∧ e.responseScope check_2b3f3302ce0d_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b3f3302ce0d_43.branch e = .yes ∧
    e.record check_2b3f3302ce0d_43.branch check_2b3f3302ce0d_43.response = .yes :=
  documented_iff check_2b3f3302ce0d_43 e
example : tests check_2b3f3302ce0d_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十一条（节选）　违反本条例规定体罚或者变相体罚学生，侮辱学生人格，情节严重的，由学校或者上级主管部门对直接责任人给予行政处分；造成严重后果的，由司法机关依照有关法律予以处罚。
处分对象及认定核对
-/
def check_4ad3348aae31_21 : Rule :=
  ⟨"违反本条例规定体罚或者变相体罚学生，侮辱学生人格，情节严重的", "由学校或者上级主管部门对直接责任人给予行政处分", .discipline⟩
theorem rule_4ad3348aae31_21 (e : Evidence) :
    inspectCase check_4ad3348aae31_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ad3348aae31_21.situation = .yes ∧ e.responseScope check_4ad3348aae31_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ad3348aae31_21.branch e = .yes ∧
    e.record check_4ad3348aae31_21.branch check_4ad3348aae31_21.response = .yes :=
  documented_iff check_4ad3348aae31_21 e
example : tests check_4ad3348aae31_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十二条（节选）　违反本条例规定在校门附近随便摆摊设点的，由工商行政管理部门依照《城乡个体工商户管理暂行条例》予以处罚。
处罚条件及认定核对
-/
def check_4ad3348aae31_22 : Rule :=
  ⟨"违反本条例规定在校门附近随便摆摊设点的", "由工商行政管理部门依照《城乡个体工商户管理暂行条例》予以处罚", .impose⟩
theorem rule_4ad3348aae31_22 (e : Evidence) :
    inspectCase check_4ad3348aae31_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ad3348aae31_22.situation = .yes ∧ e.responseScope check_4ad3348aae31_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ad3348aae31_22.branch e = .yes ∧
    e.record check_4ad3348aae31_22.branch check_4ad3348aae31_22.response = .yes :=
  documented_iff check_4ad3348aae31_22 e
example : tests check_4ad3348aae31_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十三条（节选）　违反本条例规定在学校周围建造产生污染、噪音的工厂等设施，或者在校门附近修建厕所、垃圾台的，由县级以上人民政府城市规划行政主管部门依照《中华人民共和国城乡规划法》责令其停止建设，限期拆除并处以罚款。
责令事项及前提核对
-/
def check_4ad3348aae31_23 : Rule :=
  ⟨"违反本条例规定在学校周围建造产生污染、噪音的工厂等设施，或者在校门附近修建厕所、垃圾台的", "由县级以上人民政府城市规划行政主管部门依照《中华人民共和国城乡规划法》责令其停止建设，限期拆除并处以罚款", .rectify⟩
theorem rule_4ad3348aae31_23 (e : Evidence) :
    inspectCase check_4ad3348aae31_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ad3348aae31_23.situation = .yes ∧ e.responseScope check_4ad3348aae31_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ad3348aae31_23.branch e = .yes ∧
    e.record check_4ad3348aae31_23.branch check_4ad3348aae31_23.response = .yes :=
  documented_iff check_4ad3348aae31_23 e
example : tests check_4ad3348aae31_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十四条（节选）　违反本条例规定在学校周围建造的工厂或者其他设施，污染学校环境超过规定标准的，由环境保护行政主管部门依照《中华人民共和国环境保护法》予以处罚，并可责令其赔偿损失、停产治理。
责令事项及前提核对
-/
def check_4ad3348aae31_24 : Rule :=
  ⟨"违反本条例规定在学校周围建造的工厂或者其他设施，污染学校环境超过规定标准的", "由环境保护行政主管部门依照《中华人民共和国环境保护法》予以处罚，并可责令其赔偿损失、停产治理", .rectify⟩
theorem rule_4ad3348aae31_24 (e : Evidence) :
    inspectCase check_4ad3348aae31_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4ad3348aae31_24.situation = .yes ∧ e.responseScope check_4ad3348aae31_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4ad3348aae31_24.branch e = .yes ∧
    e.record check_4ad3348aae31_24.branch check_4ad3348aae31_24.response = .yes :=
  documented_iff check_4ad3348aae31_24 e
example : tests check_4ad3348aae31_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第二十六条（节选）　属于处理品未予显著标明而销售的，责令改正；拒不改正的，没收违法销售所得，可以并处违法销售所得一倍以下的罚款。
责令事项及前提核对
-/
def check_e3da6f85d14c_26 : Rule :=
  ⟨"属于处理品未予显著标明而销售的", "责令改正", .rectify⟩
theorem rule_e3da6f85d14c_26 (e : Evidence) :
    inspectCase check_e3da6f85d14c_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e3da6f85d14c_26.situation = .yes ∧ e.responseScope check_e3da6f85d14c_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e3da6f85d14c_26.branch e = .yes ∧
    e.record check_e3da6f85d14c_26.branch check_e3da6f85d14c_26.response = .yes :=
  documented_iff check_e3da6f85d14c_26 e
example : tests check_e3da6f85d14c_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第七十五条（节选）　国家机关及其工作人员违反本条例规定，损害营商环境的，依法给予政务处分，取消单位当年评先评优资格；工作人员受到通报批评、停职检查、调离工作岗位等责任追究的，取消其当年评先评优资格，情节严重的，当年度考核评为不称职等次。
处分对象及认定核对
-/
def check_7d5f79c19065_75 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，损害营商环境的", "依法给予政务处分，取消单位当年评先评优资格", .discipline⟩
theorem rule_7d5f79c19065_75 (e : Evidence) :
    inspectCase check_7d5f79c19065_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7d5f79c19065_75.situation = .yes ∧ e.responseScope check_7d5f79c19065_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7d5f79c19065_75.branch e = .yes ∧
    e.record check_7d5f79c19065_75.branch check_7d5f79c19065_75.response = .yes :=
  documented_iff check_7d5f79c19065_75 e
example : tests check_7d5f79c19065_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文节选
第三十四条（节选）　劳动保障行政部门对本条例第十九条所列事项进行监督检查时，发现用人单位有违法行为的，应当依照劳动保障法律、法规、规章的规定实施行政处理和行政处罚。
处理依据转引核对
-/
def check_f5b1dab6d0c9_34 : Rule :=
  ⟨"劳动保障行政部门对本条例第十九条所列事项进行监督检查时，发现用人单位有违法行为的", "应当依照劳动保障法律、法规、规章的规定实施行政处理和行政处罚", .refer⟩
theorem rule_f5b1dab6d0c9_34 (e : Evidence) :
    inspectCase check_f5b1dab6d0c9_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f5b1dab6d0c9_34.situation = .yes ∧ e.responseScope check_f5b1dab6d0c9_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f5b1dab6d0c9_34.branch e = .yes ∧
    e.record check_f5b1dab6d0c9_34.branch check_f5b1dab6d0c9_34.response = .yes :=
  documented_iff check_f5b1dab6d0c9_34 e
example : tests check_f5b1dab6d0c9_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第三十四条（节选）　违反本办法规定转让、出租、抵押土地使用权的，其转让、出租、抵押行为无效，由县级以上土地管理部门没收非法所得，并可处非法所得百分之五十以下的罚款。
处罚条件及认定核对
-/
def check_550fe6edd2e0_34 : Rule :=
  ⟨"违反本办法规定转让、出租、抵押土地使用权的", "其转让、出租、抵押行为无效，由县级以上土地管理部门没收非法所得，并可处非法所得百分之五十以下的罚款", .impose⟩
theorem rule_550fe6edd2e0_34 (e : Evidence) :
    inspectCase check_550fe6edd2e0_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_550fe6edd2e0_34.situation = .yes ∧ e.responseScope check_550fe6edd2e0_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_550fe6edd2e0_34.branch e = .yes ∧
    e.record check_550fe6edd2e0_34.branch check_550fe6edd2e0_34.response = .yes :=
  documented_iff check_550fe6edd2e0_34 e
example : tests check_550fe6edd2e0_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第五十四条（节选）　违反本条例规定，造成地下水污染的，依照《中华人民共和国生态环境法典》、《中华人民共和国水法》的规定予以处罚。
处理依据转引核对
-/
def check_5cbe3c1717c0_54 : Rule :=
  ⟨"违反本条例规定，造成地下水污染的", "依照《中华人民共和国生态环境法典》、《中华人民共和国水法》的规定予以处罚", .refer⟩
theorem rule_5cbe3c1717c0_54 (e : Evidence) :
    inspectCase check_5cbe3c1717c0_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5cbe3c1717c0_54.situation = .yes ∧ e.responseScope check_5cbe3c1717c0_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5cbe3c1717c0_54.branch e = .yes ∧
    e.record check_5cbe3c1717c0_54.branch check_5cbe3c1717c0_54.response = .yes :=
  documented_iff check_5cbe3c1717c0_54 e
example : tests check_5cbe3c1717c0_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省地方政府规章设定罚款限额规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ffd5c7384
原文节选
第一条（节选）　为了明确地方政府规章对违反行政管理秩序的行为设定罚款的限额，根据《中华人民共和国立法法》和《中华人民共和国行政处罚法》的有关规定，结合我省实际，制定本规定。
处理依据转引核对
-/
def check_d235f8a92493_1 : Rule :=
  ⟨"为了明确地方政府规章对违反行政管理秩序的行为设定罚款的限额", "根据《中华人民共和国立法法》和《中华人民共和国行政处罚法》的有关规定，结合我省实际，制定本规定", .refer⟩
theorem rule_d235f8a92493_1 (e : Evidence) :
    inspectCase check_d235f8a92493_1 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d235f8a92493_1.situation = .yes ∧ e.responseScope check_d235f8a92493_1.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d235f8a92493_1.branch e = .yes ∧
    e.record check_d235f8a92493_1.branch check_d235f8a92493_1.response = .yes :=
  documented_iff check_d235f8a92493_1 e
example : tests check_d235f8a92493_1 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十五条（节选）　单位和个人违反本条例造成严重后果，构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_b07df037f05a_25 : Rule :=
  ⟨"单位和个人违反本条例造成严重后果，构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_b07df037f05a_25 (e : Evidence) :
    inspectCase check_b07df037f05a_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b07df037f05a_25.situation = .yes ∧ e.responseScope check_b07df037f05a_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b07df037f05a_25.branch e = .yes ∧
    e.record check_b07df037f05a_25.branch check_b07df037f05a_25.response = .yes :=
  documented_iff check_b07df037f05a_25 e
example : tests check_b07df037f05a_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十七条（节选）　违反本条例规定的行为，依照《中华人民共和国城乡规划法》的规定实施行政处罚。
处理依据转引核对
-/
def check_ec7ce2025d74_57 : Rule :=
  ⟨"违反本条例规定的行为", "依照《中华人民共和国城乡规划法》的规定实施行政处罚", .refer⟩
theorem rule_ec7ce2025d74_57 (e : Evidence) :
    inspectCase check_ec7ce2025d74_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ec7ce2025d74_57.situation = .yes ∧ e.responseScope check_ec7ce2025d74_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ec7ce2025d74_57.branch e = .yes ∧
    e.record check_ec7ce2025d74_57.branch check_ec7ce2025d74_57.response = .yes :=
  documented_iff check_ec7ce2025d74_57 e
example : tests check_ec7ce2025d74_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第四十九条（节选）　违反本条例第三十一条第二款规定出租房屋的，责令改正，没收违法所得，并处以违法所得一倍以下的罚款。
责令事项及前提核对
-/
def check_08a127f5685d_49 : Rule :=
  ⟨"违反本条例第三十一条第二款规定出租房屋的", "责令改正，没收违法所得，并处以违法所得一倍以下的罚款", .rectify⟩
theorem rule_08a127f5685d_49 (e : Evidence) :
    inspectCase check_08a127f5685d_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_08a127f5685d_49.situation = .yes ∧ e.responseScope check_08a127f5685d_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_08a127f5685d_49.branch e = .yes ∧
    e.record check_08a127f5685d_49.branch check_08a127f5685d_49.response = .yes :=
  documented_iff check_08a127f5685d_49 e
example : tests check_08a127f5685d_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四十六条（节选）　退休人员或其他人员以违法手段获取基本养老金的，由社会保险经办机构追回其全部违法所得，并由劳动行政部门处以违法所得二倍的罚款。
处罚条件及认定核对
-/
def check_2445d4f8a228_46 : Rule :=
  ⟨"退休人员或其他人员以违法手段获取基本养老金的", "由社会保险经办机构追回其全部违法所得，并由劳动行政部门处以违法所得二倍的罚款", .impose⟩
theorem rule_2445d4f8a228_46 (e : Evidence) :
    inspectCase check_2445d4f8a228_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2445d4f8a228_46.situation = .yes ∧ e.responseScope check_2445d4f8a228_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2445d4f8a228_46.branch e = .yes ∧
    e.record check_2445d4f8a228_46.branch check_2445d4f8a228_46.response = .yes :=
  documented_iff check_2445d4f8a228_46 e
example : tests check_2445d4f8a228_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第七十六条（节选）　违反本条例规定处理数据未履行安全保障责任的，依照《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规予以处罚。
处理依据转引核对
-/
def check_81c10b79a073_76 : Rule :=
  ⟨"违反本条例规定处理数据未履行安全保障责任的", "依照《中华人民共和国数据安全法》《中华人民共和国个人信息保护法》等法律、行政法规予以处罚", .refer⟩
theorem rule_81c10b79a073_76 (e : Evidence) :
    inspectCase check_81c10b79a073_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81c10b79a073_76.situation = .yes ∧ e.responseScope check_81c10b79a073_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81c10b79a073_76.branch e = .yes ∧
    e.record check_81c10b79a073_76.branch check_81c10b79a073_76.response = .yes :=
  documented_iff check_81c10b79a073_76 e
example : tests check_81c10b79a073_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第六十条（节选）　县级以上人民政府及其有关部门违反本办法规定，有强制或者变相强制中小企业参加考核、评比、表彰、培训等活动的行为，违法向中小企业收费、罚款、摊派财物的行为，以及其他侵犯中小企业合法权益的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_4bdb5d66fb2b_60 : Rule :=
  ⟨"县级以上人民政府及其有关部门违反本办法规定，有强制或者变相强制中小企业参加考核、评比、表彰、培训等活动的行为，违法向中小企业收费、罚款、摊派财物的行为，以及其他侵犯中小企业合法权益的行为的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_4bdb5d66fb2b_60 (e : Evidence) :
    inspectCase check_4bdb5d66fb2b_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bdb5d66fb2b_60.situation = .yes ∧ e.responseScope check_4bdb5d66fb2b_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bdb5d66fb2b_60.branch e = .yes ∧
    e.record check_4bdb5d66fb2b_60.branch check_4bdb5d66fb2b_60.response = .yes :=
  documented_iff check_4bdb5d66fb2b_60 e
example : tests check_4bdb5d66fb2b_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第三十五条（节选）　违反本办法，其他法律、法规有规定的，由主管部门依照有关法律、法规追究法律责任。
追责前提及认定核对
-/
def check_62363bf19671_35 : Rule :=
  ⟨"违反本办法，其他法律、法规有规定的", "由主管部门依照有关法律、法规追究法律责任", .liability⟩
theorem rule_62363bf19671_35 (e : Evidence) :
    inspectCase check_62363bf19671_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62363bf19671_35.situation = .yes ∧ e.responseScope check_62363bf19671_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62363bf19671_35.branch e = .yes ∧
    e.record check_62363bf19671_35.branch check_62363bf19671_35.response = .yes :=
  documented_iff check_62363bf19671_35 e
example : tests check_62363bf19671_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第五十四条（节选）　自然人、法人和其他组织违反本办法规定的行为，按照《中华人民共和国慈善法》、国务院《志愿服务条例》和其他有关法律法规的规定追究法律责任。
处理依据转引核对
-/
def check_ede803ddb212_54 : Rule :=
  ⟨"自然人、法人和其他组织违反本办法规定的行为", "按照《中华人民共和国慈善法》、国务院《志愿服务条例》和其他有关法律法规的规定追究法律责任", .refer⟩
theorem rule_ede803ddb212_54 (e : Evidence) :
    inspectCase check_ede803ddb212_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ede803ddb212_54.situation = .yes ∧ e.responseScope check_ede803ddb212_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ede803ddb212_54.branch e = .yes ∧
    e.record check_ede803ddb212_54.branch check_ede803ddb212_54.response = .yes :=
  documented_iff check_ede803ddb212_54 e
example : tests check_ede803ddb212_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第三十八条（节选）　村民委员会成员、村民小组长协助人民政府从事行政管理工作中，利用职务上的便利非法占有公共财物、挪用公款、索取他人财物或者非法收受他人财物构成犯罪的，由司法机关依法追究刑事责任。
追责前提及认定核对
-/
def check_30bb1f1dd100_38 : Rule :=
  ⟨"村民委员会成员、村民小组长协助人民政府从事行政管理工作中，利用职务上的便利非法占有公共财物、挪用公款、索取他人财物或者非法收受他人财物构成犯罪的", "由司法机关依法追究刑事责任", .liability⟩
theorem rule_30bb1f1dd100_38 (e : Evidence) :
    inspectCase check_30bb1f1dd100_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30bb1f1dd100_38.situation = .yes ∧ e.responseScope check_30bb1f1dd100_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30bb1f1dd100_38.branch e = .yes ∧
    e.record check_30bb1f1dd100_38.branch check_30bb1f1dd100_38.response = .yes :=
  documented_iff check_30bb1f1dd100_38 e
example : tests check_30bb1f1dd100_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第五十四条（节选）　违反本办法规定的其他行为，依照《中华人民共和国残疾人保障法》及相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_bed25dc007e5_54 : Rule :=
  ⟨"违反本办法规定的其他行为", "依照《中华人民共和国残疾人保障法》及相关法律、法规的规定处罚", .refer⟩
theorem rule_bed25dc007e5_54 (e : Evidence) :
    inspectCase check_bed25dc007e5_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bed25dc007e5_54.situation = .yes ∧ e.responseScope check_bed25dc007e5_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bed25dc007e5_54.branch e = .yes ∧
    e.record check_bed25dc007e5_54.branch check_bed25dc007e5_54.response = .yes :=
  documented_iff check_bed25dc007e5_54 e
example : tests check_bed25dc007e5_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第六十条（节选）　大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的，依法承担法律责任。
追责前提及认定核对
-/
def check_5824505e4a11_60 : Rule :=
  ⟨"大型企业违反法律、行政法规规定或者合同约定，拒绝或者拖延支付中小民营经济组织账款的", "依法承担法律责任", .liability⟩
theorem rule_5824505e4a11_60 (e : Evidence) :
    inspectCase check_5824505e4a11_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5824505e4a11_60.situation = .yes ∧ e.responseScope check_5824505e4a11_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5824505e4a11_60.branch e = .yes ∧
    e.record check_5824505e4a11_60.branch check_5824505e4a11_60.response = .yes :=
  documented_iff check_5824505e4a11_60 e
example : tests check_5824505e4a11_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十九条（节选）　供电、供水、供气、供热相关企业对养老机构违反本办法规定收费的，由县级以上市场监督管理部门依照价格管理法律法规的规定予以处罚。
处罚条件及认定核对
-/
def check_d8db80da7842_69 : Rule :=
  ⟨"供电、供水、供气、供热相关企业对养老机构违反本办法规定收费的", "由县级以上市场监督管理部门依照价格管理法律法规的规定予以处罚", .impose⟩
theorem rule_d8db80da7842_69 (e : Evidence) :
    inspectCase check_d8db80da7842_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8db80da7842_69.situation = .yes ∧ e.responseScope check_d8db80da7842_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8db80da7842_69.branch e = .yes ∧
    e.record check_d8db80da7842_69.branch check_d8db80da7842_69.response = .yes :=
  documented_iff check_d8db80da7842_69 e
example : tests check_d8db80da7842_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十九条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，未按规定最低数量配建、增建停车场的，由县级以上城乡规划部门依照有关法律、法规处罚，并责令其补建。
责令事项及前提核对
-/
def check_d4eb0b0ee6bd_99 : Rule :=
  ⟨"新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，未按规定最低数量配建、增建停车场的", "由县级以上城乡规划部门依照有关法律、法规处罚，并责令其补建", .rectify⟩
theorem rule_d4eb0b0ee6bd_99 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_99 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_99.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_99.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_99.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_99.branch check_d4eb0b0ee6bd_99.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_99 e
example : tests check_d4eb0b0ee6bd_99 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第一百零一条（节选）　违反本办法规定的其他行为，依照有关法律、法规规定处罚。
处理依据转引核对
-/
def check_d4eb0b0ee6bd_101 : Rule :=
  ⟨"违反本办法规定的其他行为", "依照有关法律、法规规定处罚", .refer⟩
theorem rule_d4eb0b0ee6bd_101 (e : Evidence) :
    inspectCase check_d4eb0b0ee6bd_101 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4eb0b0ee6bd_101.situation = .yes ∧ e.responseScope check_d4eb0b0ee6bd_101.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4eb0b0ee6bd_101.branch e = .yes ∧
    e.record check_d4eb0b0ee6bd_101.branch check_d4eb0b0ee6bd_101.response = .yes :=
  documented_iff check_d4eb0b0ee6bd_101 e
example : tests check_d4eb0b0ee6bd_101 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第四十三条（节选）　违反本办法规定的行为构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_0fe6b905fee2_43 : Rule :=
  ⟨"违反本办法规定的行为构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0fe6b905fee2_43 (e : Evidence) :
    inspectCase check_0fe6b905fee2_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0fe6b905fee2_43.situation = .yes ∧ e.responseScope check_0fe6b905fee2_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0fe6b905fee2_43.branch e = .yes ∧
    e.record check_0fe6b905fee2_43.branch check_0fe6b905fee2_43.response = .yes :=
  documented_iff check_0fe6b905fee2_43 e
example : tests check_0fe6b905fee2_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第二十三条（节选）　举行集会、游行、示威，违反《集会游行示威法》和本办法，或者有其他违法犯罪行为的，依法追究法律责任。
追责前提及认定核对
-/
def check_a67d45cffd37_23 : Rule :=
  ⟨"举行集会、游行、示威，违反《集会游行示威法》和本办法，或者有其他违法犯罪行为的", "依法追究法律责任", .liability⟩
theorem rule_a67d45cffd37_23 (e : Evidence) :
    inspectCase check_a67d45cffd37_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a67d45cffd37_23.situation = .yes ∧ e.responseScope check_a67d45cffd37_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a67d45cffd37_23.branch e = .yes ∧
    e.record check_a67d45cffd37_23.branch check_a67d45cffd37_23.response = .yes :=
  documented_iff check_a67d45cffd37_23 e
example : tests check_a67d45cffd37_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第二十五条（节选）　工会劳动法律监督员不履行或者不按照规定履行职责的，由同级工会责令改正；造成损害后果的，依法承担相应的法律责任。
责令事项及前提核对
-/
def check_30978083a6d0_25 : Rule :=
  ⟨"工会劳动法律监督员不履行或者不按照规定履行职责的", "由同级工会责令改正", .rectify⟩
theorem rule_30978083a6d0_25 (e : Evidence) :
    inspectCase check_30978083a6d0_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30978083a6d0_25.situation = .yes ∧ e.responseScope check_30978083a6d0_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30978083a6d0_25.branch e = .yes ∧
    e.record check_30978083a6d0_25.branch check_30978083a6d0_25.response = .yes :=
  documented_iff check_30978083a6d0_25 e
example : tests check_30978083a6d0_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第四十条（节选）　违反本条例规定，侵占、私分或者挪用志愿服务经费和物资的，依法追究有关人员的法律责任。
追责前提及认定核对
-/
def check_9a8640773da2_40 : Rule :=
  ⟨"违反本条例规定，侵占、私分或者挪用志愿服务经费和物资的", "依法追究有关人员的法律责任", .liability⟩
theorem rule_9a8640773da2_40 (e : Evidence) :
    inspectCase check_9a8640773da2_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a8640773da2_40.situation = .yes ∧ e.responseScope check_9a8640773da2_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a8640773da2_40.branch e = .yes ∧
    e.record check_9a8640773da2_40.branch check_9a8640773da2_40.response = .yes :=
  documented_iff check_9a8640773da2_40 e
example : tests check_9a8640773da2_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第八十四条（节选）　违反本条例规定的其他行为，依照《中华人民共和国旅游法》及相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_115f71d614de_84 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照《中华人民共和国旅游法》及相关法律、法规的规定处罚", .refer⟩
theorem rule_115f71d614de_84 (e : Evidence) :
    inspectCase check_115f71d614de_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_115f71d614de_84.situation = .yes ∧ e.responseScope check_115f71d614de_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_115f71d614de_84.branch e = .yes ∧
    e.record check_115f71d614de_84.branch check_115f71d614de_84.response = .yes :=
  documented_iff check_115f71d614de_84 e
example : tests check_115f71d614de_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第四十六条（节选）　对违反本条例的行为实施行政处罚，依照《中华人民共和国行政处罚法》的规定执行。
处理依据转引核对
-/
def check_44d0d7093bf8_46 : Rule :=
  ⟨"对违反本条例的行为实施行政处罚", "依照《中华人民共和国行政处罚法》的规定执行", .refer⟩
theorem rule_44d0d7093bf8_46 (e : Evidence) :
    inspectCase check_44d0d7093bf8_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_44d0d7093bf8_46.situation = .yes ∧ e.responseScope check_44d0d7093bf8_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_44d0d7093bf8_46.branch e = .yes ∧
    e.record check_44d0d7093bf8_46.branch check_44d0d7093bf8_46.response = .yes :=
  documented_iff check_44d0d7093bf8_46 e
example : tests check_44d0d7093bf8_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第二十八条（节选）　违反本条例第二十一条规定，未进行资产评估或随意处置水工程国有、集体资产造成损失的，由其主管部门对责任人给予行政处分；需要追究刑事责任的，由司法机关依法予以追究。
处分对象及认定核对
-/
def check_7b5cea3799a4_28 : Rule :=
  ⟨"违反本条例第二十一条规定，未进行资产评估或随意处置水工程国有、集体资产造成损失的", "由其主管部门对责任人给予行政处分", .discipline⟩
theorem rule_7b5cea3799a4_28 (e : Evidence) :
    inspectCase check_7b5cea3799a4_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7b5cea3799a4_28.situation = .yes ∧ e.responseScope check_7b5cea3799a4_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7b5cea3799a4_28.branch e = .yes ∧
    e.record check_7b5cea3799a4_28.branch check_7b5cea3799a4_28.response = .yes :=
  documented_iff check_7b5cea3799a4_28 e
example : tests check_7b5cea3799a4_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第四十八条（节选）　违反本条例第三十四条第二款的规定，使用无船名牌、无船籍港、无船舶证书的船舶进行航行、作业的，由县级以上交通运输主管部门责令停止航行或者作业；情节严重的，予以没收。
责令事项及前提核对
-/
def check_6a6d80b280cc_48 : Rule :=
  ⟨"违反本条例第三十四条第二款的规定，使用无船名牌、无船籍港、无船舶证书的船舶进行航行、作业的", "由县级以上交通运输主管部门责令停止航行或者作业", .rectify⟩
theorem rule_6a6d80b280cc_48 (e : Evidence) :
    inspectCase check_6a6d80b280cc_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6a6d80b280cc_48.situation = .yes ∧ e.responseScope check_6a6d80b280cc_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6a6d80b280cc_48.branch e = .yes ∧
    e.record check_6a6d80b280cc_48.branch check_6a6d80b280cc_48.response = .yes :=
  documented_iff check_6a6d80b280cc_48 e
example : tests check_6a6d80b280cc_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第四十六条（节选）　违反本条例规定的其他行为，依照相关法律、法规的规定处罚。
处理依据转引核对
-/
def check_8f2b8b2069c3_46 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照相关法律、法规的规定处罚", .refer⟩
theorem rule_8f2b8b2069c3_46 (e : Evidence) :
    inspectCase check_8f2b8b2069c3_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f2b8b2069c3_46.situation = .yes ∧ e.responseScope check_8f2b8b2069c3_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f2b8b2069c3_46.branch e = .yes ∧
    e.record check_8f2b8b2069c3_46.branch check_8f2b8b2069c3_46.response = .yes :=
  documented_iff check_8f2b8b2069c3_46 e
example : tests check_8f2b8b2069c3_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第六十七条（节选）　违反本条例规定的其他行为，依照《中华人民共和国邮政法》及有关法律、行政法规规定处罚。
处理依据转引核对
-/
def check_1dd78c77459d_67 : Rule :=
  ⟨"违反本条例规定的其他行为", "依照《中华人民共和国邮政法》及有关法律、行政法规规定处罚", .refer⟩
theorem rule_1dd78c77459d_67 (e : Evidence) :
    inspectCase check_1dd78c77459d_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1dd78c77459d_67.situation = .yes ∧ e.responseScope check_1dd78c77459d_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1dd78c77459d_67.branch e = .yes ∧
    e.record check_1dd78c77459d_67.branch check_1dd78c77459d_67.response = .yes :=
  documented_iff check_1dd78c77459d_67 e
example : tests check_1dd78c77459d_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第五十七条（节选）　违反本条例规定的其他行为，按照《中华人民共和国食品安全法》等法律、法规规定，予以处罚。
处理依据转引核对
-/
def check_24bcf4fbd2f5_57 : Rule :=
  ⟨"违反本条例规定的其他行为", "按照《中华人民共和国食品安全法》等法律、法规规定，予以处罚", .refer⟩
theorem rule_24bcf4fbd2f5_57 (e : Evidence) :
    inspectCase check_24bcf4fbd2f5_57 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_24bcf4fbd2f5_57.situation = .yes ∧ e.responseScope check_24bcf4fbd2f5_57.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_24bcf4fbd2f5_57.branch e = .yes ∧
    e.record check_24bcf4fbd2f5_57.branch check_24bcf4fbd2f5_57.response = .yes :=
  documented_iff check_24bcf4fbd2f5_57 e
example : tests check_24bcf4fbd2f5_57 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十八条（节选）　（二）刻划钉钉、剥皮挖根、攀树折枝、缠绕悬挂物品等损害古树名木的，由古树名木行政部门依照有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_8a1329c7f4f4_28 : Rule :=
  ⟨"（二）刻划钉钉、剥皮挖根、攀树折枝、缠绕悬挂物品等损害古树名木的", "由古树名木行政部门依照有关法律、法规予以处罚", .impose⟩
theorem rule_8a1329c7f4f4_28 (e : Evidence) :
    inspectCase check_8a1329c7f4f4_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8a1329c7f4f4_28.situation = .yes ∧ e.responseScope check_8a1329c7f4f4_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8a1329c7f4f4_28.branch e = .yes ∧
    e.record check_8a1329c7f4f4_28.branch check_8a1329c7f4f4_28.response = .yes :=
  documented_iff check_8a1329c7f4f4_28 e
example : tests check_8a1329c7f4f4_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
