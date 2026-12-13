import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五十四条（节选）　园区管委会及其工作人员违反有关法律法规，导致重大决策错误，造成严重经济损失和严重社会后果的，应当依照有关法律、法规、规章规定，追究决策过错责任。
处理依据转引核对
-/
def check_d28d182bb973_54 : Rule :=
  ⟨"园区管委会及其工作人员违反有关法律法规，导致重大决策错误，造成严重经济损失和严重社会后果的", "应当依照有关法律、法规、规章规定，追究决策过错责任", .refer⟩
theorem rule_d28d182bb973_54 (e : Evidence) :
    inspectCase check_d28d182bb973_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d28d182bb973_54.situation = .yes ∧ e.responseScope check_d28d182bb973_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d28d182bb973_54.branch e = .yes ∧
    e.record check_d28d182bb973_54.branch check_d28d182bb973_54.response = .yes :=
  documented_iff check_d28d182bb973_54 e
example : tests check_d28d182bb973_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第三十四条（节选）　违反本条例第二十九条规定，会展的举办者允许未提供相应证明文件的产品或者技术以专利产品、专利技术名义参展的，由专利管理部门责令举办者改正，可以处一万元以下的罚款。
处罚条件及认定核对
-/
def check_eff5ff5e8164_34 : Rule :=
  ⟨"违反本条例第二十九条规定，会展的举办者允许未提供相应证明文件的产品或者技术以专利产品、专利技术名义参展的", "由专利管理部门责令举办者改正，可以处一万元以下的罚款", .impose⟩
theorem rule_eff5ff5e8164_34 (e : Evidence) :
    inspectCase check_eff5ff5e8164_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eff5ff5e8164_34.situation = .yes ∧ e.responseScope check_eff5ff5e8164_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eff5ff5e8164_34.branch e = .yes ∧
    e.record check_eff5ff5e8164_34.branch check_eff5ff5e8164_34.response = .yes :=
  documented_iff check_eff5ff5e8164_34 e
example : tests check_eff5ff5e8164_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十七条（节选）　违反本条例第六条规定，违法扣缴个体工商户营业执照的，由其行政主管部门责令归还，依法追究直接责任人的行政责任；造成经济损失的，依法赔偿。
追责前提及认定核对
-/
def check_7dfbe8463b86_17 : Rule :=
  ⟨"违反本条例第六条规定，违法扣缴个体工商户营业执照的", "由其行政主管部门责令归还，依法追究直接责任人的行政责任", .liability⟩
theorem rule_7dfbe8463b86_17 (e : Evidence) :
    inspectCase check_7dfbe8463b86_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7dfbe8463b86_17.situation = .yes ∧ e.responseScope check_7dfbe8463b86_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7dfbe8463b86_17.branch e = .yes ∧
    e.record check_7dfbe8463b86_17.branch check_7dfbe8463b86_17.response = .yes :=
  documented_iff check_7dfbe8463b86_17 e
example : tests check_7dfbe8463b86_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区个体工商户条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b0064c4c4b
原文节选
第十九条（节选）　县级以上人民政府有关行政主管部门及其工作人员不履行职责、玩忽职守、滥用职权、徇私舞弊的，依法追究行政责任；给个体工商户造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_7dfbe8463b86_19 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门及其工作人员不履行职责、玩忽职守、滥用职权、徇私舞弊的", "依法追究行政责任", .liability⟩
theorem rule_7dfbe8463b86_19 (e : Evidence) :
    inspectCase check_7dfbe8463b86_19 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7dfbe8463b86_19.situation = .yes ∧ e.responseScope check_7dfbe8463b86_19.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7dfbe8463b86_19.branch e = .yes ∧
    e.record check_7dfbe8463b86_19.branch check_7dfbe8463b86_19.response = .yes :=
  documented_iff check_7dfbe8463b86_19 e
example : tests check_7dfbe8463b86_19 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180bad7482129d3
原文节选
第八十五条（节选）　各级人民政府及其有关部门、有关组织及其工作人员违反本条例规定不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_0abd633ae6c7_85 : Rule :=
  ⟨"各级人民政府及其有关部门、有关组织及其工作人员违反本条例规定不履行或者不正确履行职责的", "依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分", .refer⟩
theorem rule_0abd633ae6c7_85 (e : Evidence) :
    inspectCase check_0abd633ae6c7_85 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0abd633ae6c7_85.situation = .yes ∧ e.responseScope check_0abd633ae6c7_85.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0abd633ae6c7_85.branch e = .yes ∧
    e.record check_0abd633ae6c7_85.branch check_0abd633ae6c7_85.response = .yes :=
  documented_iff check_0abd633ae6c7_85 e
example : tests check_0abd633ae6c7_85 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第五十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_0506156c8070_56 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_0506156c8070_56 (e : Evidence) :
    inspectCase check_0506156c8070_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0506156c8070_56.situation = .yes ∧ e.responseScope check_0506156c8070_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0506156c8070_56.branch e = .yes ∧
    e.record check_0506156c8070_56.branch check_0506156c8070_56.response = .yes :=
  documented_iff check_0506156c8070_56 e
example : tests check_0506156c8070_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第六十一条（节选）　农村建筑工匠或者其他人员违反本条例第三十二条第一款规定，不按照工程设计图或者施工技术标准施工，在施工中偷工减料，或者使用不合格的建筑材料、建筑构配件和设备的，由县级人民政府建设主管部门责令改正，处二千元以上二万元以下罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失。
责令事项及前提核对
-/
def check_0506156c8070_61 : Rule :=
  ⟨"农村建筑工匠或者其他人员违反本条例第三十二条第一款规定，不按照工程设计图或者施工技术标准施工，在施工中偷工减料，或者使用不合格的建筑材料、建筑构配件和设备的", "由县级人民政府建设主管部门责令改正，处二千元以上二万元以下罚款", .rectify⟩
theorem rule_0506156c8070_61 (e : Evidence) :
    inspectCase check_0506156c8070_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0506156c8070_61.situation = .yes ∧ e.responseScope check_0506156c8070_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0506156c8070_61.branch e = .yes ∧
    e.record check_0506156c8070_61.branch check_0506156c8070_61.response = .yes :=
  documented_iff check_0506156c8070_61 e
example : tests check_0506156c8070_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区乡村规划建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c13af11f2dcb
原文节选
第六十二条（节选）　违反本条例第五十条第二款规定，擅自占用和损坏乡村公共设施的，由乡（镇）人民政府或者其委托的乡（镇）综合执法机构责令恢复原状，对单位可以处一千元以上一万元以下罚款，对个人可以处十元以上一百元以下罚款；造成损失的，应当依法承担赔偿责任。
责令事项及前提核对
-/
def check_0506156c8070_62 : Rule :=
  ⟨"违反本条例第五十条第二款规定，擅自占用和损坏乡村公共设施的", "由乡（镇）人民政府或者其委托的乡（镇）综合执法机构责令恢复原状，对单位可以处一千元以上一万元以下罚款，对个人可以处十元以上一百元以下罚款", .rectify⟩
theorem rule_0506156c8070_62 (e : Evidence) :
    inspectCase check_0506156c8070_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0506156c8070_62.situation = .yes ∧ e.responseScope check_0506156c8070_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0506156c8070_62.branch e = .yes ∧
    e.record check_0506156c8070_62.branch check_0506156c8070_62.response = .yes :=
  documented_iff check_0506156c8070_62 e
example : tests check_0506156c8070_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十七条（节选）　违反本条例第二十三条第一项规定，生产、销售国家明令淘汰和禁止生产销售的产品的，由市场监督管理部门按照职权责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，并处没收违法所得；情节严重的，依照《中华人民共和国产品质量法》的有关规定吊销营业执照。
责令事项及前提核对
-/
def check_b689571f0aea_27 : Rule :=
  ⟨"违反本条例第二十三条第一项规定，生产、销售国家明令淘汰和禁止生产销售的产品的", "由市场监督管理部门按照职权责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款", .rectify⟩
theorem rule_b689571f0aea_27 (e : Evidence) :
    inspectCase check_b689571f0aea_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b689571f0aea_27.situation = .yes ∧ e.responseScope check_b689571f0aea_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b689571f0aea_27.branch e = .yes ∧
    e.record check_b689571f0aea_27.branch check_b689571f0aea_27.response = .yes :=
  documented_iff check_b689571f0aea_27 e
example : tests check_b689571f0aea_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第五十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_9384ca51bc0b_50 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_9384ca51bc0b_50 (e : Evidence) :
    inspectCase check_9384ca51bc0b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9384ca51bc0b_50.situation = .yes ∧ e.responseScope check_9384ca51bc0b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9384ca51bc0b_50.branch e = .yes ∧
    e.record check_9384ca51bc0b_50.branch check_9384ca51bc0b_50.response = .yes :=
  documented_iff check_9384ca51bc0b_50 e
example : tests check_9384ca51bc0b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第五十三条（节选）　公共人力资源服务机构及其工作人员违反本条例规定的，由上级人民政府人力资源社会保障行政部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_9384ca51bc0b_53 : Rule :=
  ⟨"公共人力资源服务机构及其工作人员违反本条例规定的", "由上级人民政府人力资源社会保障行政部门责令改正", .rectify⟩
theorem rule_9384ca51bc0b_53 (e : Evidence) :
    inspectCase check_9384ca51bc0b_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9384ca51bc0b_53.situation = .yes ∧ e.responseScope check_9384ca51bc0b_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9384ca51bc0b_53.branch e = .yes ∧
    e.record check_9384ca51bc0b_53.branch check_9384ca51bc0b_53.response = .yes :=
  documented_iff check_9384ca51bc0b_53 e
example : tests check_9384ca51bc0b_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201771a19ffdb2582
原文节选
第五十条（节选）　违反本条例规定，对代表建议、批评和意见拖延不办，或者不按照规定及时公开办理情况的，由自治区人民代表大会常务委员会办公厅通报批评，责令限期改正；对提出建议、批评和意见的代表进行打击报复，或者办理工作弄虚作假，或者拒不配合督办检查工作的，应当由有关机关、组织依法追究承办单位负责人及有关责任人员的责任。
责令事项及前提核对
-/
def check_0dc394c97bb9_50 : Rule :=
  ⟨"违反本条例规定，对代表建议、批评和意见拖延不办，或者不按照规定及时公开办理情况的", "由自治区人民代表大会常务委员会办公厅通报批评，责令限期改正", .rectify⟩
theorem rule_0dc394c97bb9_50 (e : Evidence) :
    inspectCase check_0dc394c97bb9_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0dc394c97bb9_50.situation = .yes ∧ e.responseScope check_0dc394c97bb9_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0dc394c97bb9_50.branch e = .yes ∧
    e.record check_0dc394c97bb9_50.branch check_0dc394c97bb9_50.response = .yes :=
  documented_iff check_0dc394c97bb9_50 e
example : tests check_0dc394c97bb9_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_666f3d3ea3ae_47 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_666f3d3ea3ae_47 (e : Evidence) :
    inspectCase check_666f3d3ea3ae_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_666f3d3ea3ae_47.situation = .yes ∧ e.responseScope check_666f3d3ea3ae_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_666f3d3ea3ae_47.branch e = .yes ∧
    e.record check_666f3d3ea3ae_47.branch check_666f3d3ea3ae_47.response = .yes :=
  documented_iff check_666f3d3ea3ae_47 e
example : tests check_666f3d3ea3ae_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十条（节选）　职工方违反本条例第四十条第一项规定，拒绝或者故意拖延工资集体协商的，由县级以上人民政府人力资源和社会保障部门或者上级工会责令改正。
责令事项及前提核对
-/
def check_666f3d3ea3ae_50 : Rule :=
  ⟨"职工方违反本条例第四十条第一项规定，拒绝或者故意拖延工资集体协商的", "由县级以上人民政府人力资源和社会保障部门或者上级工会责令改正", .rectify⟩
theorem rule_666f3d3ea3ae_50 (e : Evidence) :
    inspectCase check_666f3d3ea3ae_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_666f3d3ea3ae_50.situation = .yes ∧ e.responseScope check_666f3d3ea3ae_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_666f3d3ea3ae_50.branch e = .yes ∧
    e.record check_666f3d3ea3ae_50.branch check_666f3d3ea3ae_50.response = .yes :=
  documented_iff check_666f3d3ea3ae_50 e
example : tests check_666f3d3ea3ae_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十四条（节选）　工会工作人员违反本条例规定，不依法履行职责或者损害职工权益的，由同级工会或者上级工会责令改正；情节严重的，依照《中国工会章程》予以罢免，或者依法给予处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_666f3d3ea3ae_54 : Rule :=
  ⟨"工会工作人员违反本条例规定，不依法履行职责或者损害职工权益的", "由同级工会或者上级工会责令改正", .rectify⟩
theorem rule_666f3d3ea3ae_54 (e : Evidence) :
    inspectCase check_666f3d3ea3ae_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_666f3d3ea3ae_54.situation = .yes ∧ e.responseScope check_666f3d3ea3ae_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_666f3d3ea3ae_54.branch e = .yes ∧
    e.record check_666f3d3ea3ae_54.branch check_666f3d3ea3ae_54.response = .yes :=
  documented_iff check_666f3d3ea3ae_54 e
example : tests check_666f3d3ea3ae_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e2678f47b8
原文节选
第五十五条（节选）　人力资源和社会保障部门工作人员违反本条例规定，在工资集体协商指导、协调或者工资集体合同审查、监督工作中，滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_666f3d3ea3ae_55 : Rule :=
  ⟨"人力资源和社会保障部门工作人员违反本条例规定，在工资集体协商指导、协调或者工资集体合同审查、监督工作中，滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_666f3d3ea3ae_55 (e : Evidence) :
    inspectCase check_666f3d3ea3ae_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_666f3d3ea3ae_55.situation = .yes ∧ e.responseScope check_666f3d3ea3ae_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_666f3d3ea3ae_55.branch e = .yes ∧
    e.record check_666f3d3ea3ae_55.branch check_666f3d3ea3ae_55.response = .yes :=
  documented_iff check_666f3d3ea3ae_55 e
example : tests check_666f3d3ea3ae_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第七十四条（节选）　各级人民政府和有关部门及其工作人员未按照本条例的规定依法履行职责或者侵犯企业合法权益的，依法依规追究责任。
追责前提及认定核对
-/
def check_07de1756cc35_74 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员未按照本条例的规定依法履行职责或者侵犯企业合法权益的", "依法依规追究责任", .liability⟩
theorem rule_07de1756cc35_74 (e : Evidence) :
    inspectCase check_07de1756cc35_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_07de1756cc35_74.situation = .yes ∧ e.responseScope check_07de1756cc35_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_07de1756cc35_74.branch e = .yes ∧
    e.record check_07de1756cc35_74.branch check_07de1756cc35_74.response = .yes :=
  documented_iff check_07de1756cc35_74 e
example : tests check_07de1756cc35_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第二十一条（节选）　体育场地管理工作人员，因玩忽职守或者以权谋私，致使体育场地遭受严重损坏的，由其所在单位或者上级机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_ad8573023733_21 : Rule :=
  ⟨"体育场地管理工作人员，因玩忽职守或者以权谋私，致使体育场地遭受严重损坏的", "由其所在单位或者上级机关给予行政处分", .discipline⟩
theorem rule_ad8573023733_21 (e : Evidence) :
    inspectCase check_ad8573023733_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad8573023733_21.situation = .yes ∧ e.responseScope check_ad8573023733_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad8573023733_21.branch e = .yes ∧
    e.record check_ad8573023733_21.branch check_ad8573023733_21.response = .yes :=
  documented_iff check_ad8573023733_21 e
example : tests check_ad8573023733_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第二十三条（节选）　体育场所的经营者违反本条例第十六条规定，为未按国家有关规定和本条例规定举办的体育经营活动提供场地的，由市场监督管理部门责令改正，没收违法所得；拒不改正的，责令停业。
责令事项及前提核对
-/
def check_97341722720b_23 : Rule :=
  ⟨"体育场所的经营者违反本条例第十六条规定，为未按国家有关规定和本条例规定举办的体育经营活动提供场地的", "由市场监督管理部门责令改正，没收违法所得", .rectify⟩
theorem rule_97341722720b_23 (e : Evidence) :
    inspectCase check_97341722720b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97341722720b_23.situation = .yes ∧ e.responseScope check_97341722720b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97341722720b_23.branch e = .yes ∧
    e.record check_97341722720b_23.branch check_97341722720b_23.response = .yes :=
  documented_iff check_97341722720b_23 e
example : tests check_97341722720b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区体育市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e101b452ef
原文节选
第二十四条（节选）　行政部门工作人员在管理工作中玩忽职守，滥用职权，徇私舞弊的，由其上级主管部门或者所在单位给予行政处分；造成经济损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_97341722720b_24 : Rule :=
  ⟨"行政部门工作人员在管理工作中玩忽职守，滥用职权，徇私舞弊的", "由其上级主管部门或者所在单位给予行政处分", .discipline⟩
theorem rule_97341722720b_24 (e : Evidence) :
    inspectCase check_97341722720b_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97341722720b_24.situation = .yes ∧ e.responseScope check_97341722720b_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97341722720b_24.branch e = .yes ∧
    e.record check_97341722720b_24.branch check_97341722720b_24.response = .yes :=
  documented_iff check_97341722720b_24 e
example : tests check_97341722720b_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十六条（节选）　违反本条例的行为，法律法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_bb61ac1fccbc_26 : Rule :=
  ⟨"违反本条例的行为，法律法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_bb61ac1fccbc_26 (e : Evidence) :
    inspectCase check_bb61ac1fccbc_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb61ac1fccbc_26.situation = .yes ∧ e.responseScope check_bb61ac1fccbc_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb61ac1fccbc_26.branch e = .yes ∧
    e.record check_bb61ac1fccbc_26.branch check_bb61ac1fccbc_26.response = .yes :=
  documented_iff check_bb61ac1fccbc_26 e
example : tests check_bb61ac1fccbc_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十七条（节选）　因违法行为人虚报、伪造或者拒不提供相关数据资料，致使袋装水泥、现场搅拌混凝土或者砂浆使用量无法计算的，按照建筑施工面积或者砌砖、抹灰作业面积处每平方米二十元以上三十元以下罚款。
处罚条件及认定核对
-/
def check_bb61ac1fccbc_27 : Rule :=
  ⟨"因违法行为人虚报、伪造或者拒不提供相关数据资料，致使袋装水泥、现场搅拌混凝土或者砂浆使用量无法计算的", "按照建筑施工面积或者砌砖、抹灰作业面积处每平方米二十元以上三十元以下罚款", .impose⟩
theorem rule_bb61ac1fccbc_27 (e : Evidence) :
    inspectCase check_bb61ac1fccbc_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb61ac1fccbc_27.situation = .yes ∧ e.responseScope check_bb61ac1fccbc_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb61ac1fccbc_27.branch e = .yes ∧
    e.record check_bb61ac1fccbc_27.branch check_bb61ac1fccbc_27.response = .yes :=
  documented_iff check_bb61ac1fccbc_27 e
example : tests check_bb61ac1fccbc_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
原文节选
第二十八条（节选）　违反本条例第十四条规定，使用散装水泥（含预拌混凝土或者预拌砂浆折算水泥量）未达到规定的最低比例标准的，由县级以上人民政府散装水泥主管部门按照其低于规定比例的数量处每吨二百元以上三百元以下的罚款。
处罚条件及认定核对
-/
def check_bb61ac1fccbc_28 : Rule :=
  ⟨"违反本条例第十四条规定，使用散装水泥（含预拌混凝土或者预拌砂浆折算水泥量）未达到规定的最低比例标准的", "由县级以上人民政府散装水泥主管部门按照其低于规定比例的数量处每吨二百元以上三百元以下的罚款", .impose⟩
theorem rule_bb61ac1fccbc_28 (e : Evidence) :
    inspectCase check_bb61ac1fccbc_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb61ac1fccbc_28.situation = .yes ∧ e.responseScope check_bb61ac1fccbc_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb61ac1fccbc_28.branch e = .yes ∧
    e.record check_bb61ac1fccbc_28.branch check_bb61ac1fccbc_28.response = .yes :=
  documented_iff check_bb61ac1fccbc_28 e
example : tests check_bb61ac1fccbc_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第九条（节选）　凡对举报人打击报复，构成犯罪的，由司法机关依法追究其刑事责任；未构成犯罪的，由监察机关作出处理决定。
追责前提及认定核对
-/
def check_971a5fdc17ba_9 : Rule :=
  ⟨"凡对举报人打击报复，构成犯罪的", "由司法机关依法追究其刑事责任", .liability⟩
theorem rule_971a5fdc17ba_9 (e : Evidence) :
    inspectCase check_971a5fdc17ba_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_971a5fdc17ba_9.situation = .yes ∧ e.responseScope check_971a5fdc17ba_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_971a5fdc17ba_9.branch e = .yes ∧
    e.record check_971a5fdc17ba_9.branch check_971a5fdc17ba_9.response = .yes :=
  documented_iff check_971a5fdc17ba_9 e
example : tests check_971a5fdc17ba_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
原文节选
第十一条（节选）　凡制造伪证，捏造事实，利用举报诬告陷害他人构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_971a5fdc17ba_11 : Rule :=
  ⟨"凡制造伪证，捏造事实，利用举报诬告陷害他人构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_971a5fdc17ba_11 (e : Evidence) :
    inspectCase check_971a5fdc17ba_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_971a5fdc17ba_11.situation = .yes ∧ e.responseScope check_971a5fdc17ba_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_971a5fdc17ba_11.branch e = .yes ∧
    e.record check_971a5fdc17ba_11.branch check_971a5fdc17ba_11.response = .yes :=
  documented_iff check_971a5fdc17ba_11 e
example : tests check_971a5fdc17ba_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_9d2660b36a4d_70 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_9d2660b36a4d_70 (e : Evidence) :
    inspectCase check_9d2660b36a4d_70 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d2660b36a4d_70.situation = .yes ∧ e.responseScope check_9d2660b36a4d_70.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d2660b36a4d_70.branch e = .yes ∧
    e.record check_9d2660b36a4d_70.branch check_9d2660b36a4d_70.response = .yes :=
  documented_iff check_9d2660b36a4d_70 e
example : tests check_9d2660b36a4d_70 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十一条（节选）　违反本条例第十四条规定，建设单位未同步移交配套养老服务设施的，由县级以上人民政府住房城乡建设部门责令限期改正；逾期不改正的，处配套养老服务设施建设工程造价二倍以上五倍以下罚款。
责令事项及前提核对
-/
def check_9d2660b36a4d_71 : Rule :=
  ⟨"违反本条例第十四条规定，建设单位未同步移交配套养老服务设施的", "由县级以上人民政府住房城乡建设部门责令限期改正", .rectify⟩
theorem rule_9d2660b36a4d_71 (e : Evidence) :
    inspectCase check_9d2660b36a4d_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d2660b36a4d_71.situation = .yes ∧ e.responseScope check_9d2660b36a4d_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d2660b36a4d_71.branch e = .yes ∧
    e.record check_9d2660b36a4d_71.branch check_9d2660b36a4d_71.response = .yes :=
  documented_iff check_9d2660b36a4d_71 e
example : tests check_9d2660b36a4d_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十二条（节选）　违反本条例第二十二条规定，侵占、破坏或者擅自拆除政府投资、资助或者配套、配置的养老服务设施的，由县级以上人民政府民政部门责令限期改正；逾期不改正的，责令退回补助、补贴和有关费用，处二万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。
责令事项及前提核对
-/
def check_9d2660b36a4d_72 : Rule :=
  ⟨"违反本条例第二十二条规定，侵占、破坏或者擅自拆除政府投资、资助或者配套、配置的养老服务设施的", "由县级以上人民政府民政部门责令限期改正", .rectify⟩
theorem rule_9d2660b36a4d_72 (e : Evidence) :
    inspectCase check_9d2660b36a4d_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d2660b36a4d_72.situation = .yes ∧ e.responseScope check_9d2660b36a4d_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d2660b36a4d_72.branch e = .yes ∧
    e.record check_9d2660b36a4d_72.branch check_9d2660b36a4d_72.response = .yes :=
  documented_iff check_9d2660b36a4d_72 e
example : tests check_9d2660b36a4d_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552f4c10d6752
原文节选
第七十四条（节选）　违反本条例第三十五条规定，养老机构暂停或者终止养老服务，未妥善安置收住老年人的，由县级以上人民政府民政部门责令改正，处一万元以上十万元以下罚款；情节严重的，处十万元以上二十万元以下罚款。
责令事项及前提核对
-/
def check_9d2660b36a4d_74 : Rule :=
  ⟨"违反本条例第三十五条规定，养老机构暂停或者终止养老服务，未妥善安置收住老年人的", "由县级以上人民政府民政部门责令改正，处一万元以上十万元以下罚款", .rectify⟩
theorem rule_9d2660b36a4d_74 (e : Evidence) :
    inspectCase check_9d2660b36a4d_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9d2660b36a4d_74.situation = .yes ∧ e.responseScope check_9d2660b36a4d_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9d2660b36a4d_74.branch e = .yes ∧
    e.record check_9d2660b36a4d_74.branch check_9d2660b36a4d_74.response = .yes :=
  documented_iff check_9d2660b36a4d_74 e
example : tests check_9d2660b36a4d_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第三十条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_b059cde410f3_30 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_b059cde410f3_30 (e : Evidence) :
    inspectCase check_b059cde410f3_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b059cde410f3_30.situation = .yes ∧ e.responseScope check_b059cde410f3_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b059cde410f3_30.branch e = .yes ∧
    e.record check_b059cde410f3_30.branch check_b059cde410f3_30.response = .yes :=
  documented_iff check_b059cde410f3_30 e
example : tests check_b059cde410f3_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第三十一条（节选）　违反本条例第十五条第二款规定，不具备规定的条件开展培训活动或者未进行备案的，由县级以上人民政府农业机械化主管部门责令限期改正。
责令事项及前提核对
-/
def check_b059cde410f3_31 : Rule :=
  ⟨"违反本条例第十五条第二款规定，不具备规定的条件开展培训活动或者未进行备案的", "由县级以上人民政府农业机械化主管部门责令限期改正", .rectify⟩
theorem rule_b059cde410f3_31 (e : Evidence) :
    inspectCase check_b059cde410f3_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b059cde410f3_31.situation = .yes ∧ e.responseScope check_b059cde410f3_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b059cde410f3_31.branch e = .yes ∧
    e.record check_b059cde410f3_31.branch check_b059cde410f3_31.response = .yes :=
  documented_iff check_b059cde410f3_31 e
example : tests check_b059cde410f3_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十五条（节选）　违反本条例第二十七条第二款规定，未取得实行登记管理的农业机械驾驶操作证件，或者在被依法吊销、暂扣驾驶操作证件期间，驾驶实行登记管理的农业机械的，由县级以上农机监理机构处100元以上500元以下罚款。
处罚条件及认定核对
-/
def check_db16ac8789e5_35 : Rule :=
  ⟨"违反本条例第二十七条第二款规定，未取得实行登记管理的农业机械驾驶操作证件，或者在被依法吊销、暂扣驾驶操作证件期间，驾驶实行登记管理的农业机械的", "由县级以上农机监理机构处100元以上500元以下罚款", .impose⟩
theorem rule_db16ac8789e5_35 (e : Evidence) :
    inspectCase check_db16ac8789e5_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db16ac8789e5_35.situation = .yes ∧ e.responseScope check_db16ac8789e5_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db16ac8789e5_35.branch e = .yes ∧
    e.record check_db16ac8789e5_35.branch check_db16ac8789e5_35.response = .yes :=
  documented_iff check_db16ac8789e5_35 e
example : tests check_db16ac8789e5_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674e2ab5
原文节选
第三十六条（节选）　违反本条例第二十八条第二项规定，将农业机械交给未取得或者被依法吊销、暂扣驾驶操作证件的人驾驶的，由县级以上农机监理机构处100元以上300元以下罚款，可以并处吊销驾驶操作证件。
处罚条件及认定核对
-/
def check_db16ac8789e5_36 : Rule :=
  ⟨"违反本条例第二十八条第二项规定，将农业机械交给未取得或者被依法吊销、暂扣驾驶操作证件的人驾驶的", "由县级以上农机监理机构处100元以上300元以下罚款，可以并处吊销驾驶操作证件", .impose⟩
theorem rule_db16ac8789e5_36 (e : Evidence) :
    inspectCase check_db16ac8789e5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db16ac8789e5_36.situation = .yes ∧ e.responseScope check_db16ac8789e5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db16ac8789e5_36.branch e = .yes ∧
    e.record check_db16ac8789e5_36.branch check_db16ac8789e5_36.response = .yes :=
  documented_iff check_db16ac8789e5_36 e
example : tests check_db16ac8789e5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十条（节选）　禁止新建土硫磺、土炼焦、小造纸等污染项目，对已建成且污染农业环境的，按有关规定责令其限期治理。
责令事项及前提核对
-/
def check_38c2bb4ab0e1_20 : Rule :=
  ⟨"禁止新建土硫磺、土炼焦、小造纸等污染项目，对已建成且污染农业环境的", "按有关规定责令其限期治理", .rectify⟩
theorem rule_38c2bb4ab0e1_20 (e : Evidence) :
    inspectCase check_38c2bb4ab0e1_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38c2bb4ab0e1_20.situation = .yes ∧ e.responseScope check_38c2bb4ab0e1_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38c2bb4ab0e1_20.branch e = .yes ∧
    e.record check_38c2bb4ab0e1_20.branch check_38c2bb4ab0e1_20.response = .yes :=
  documented_iff check_38c2bb4ab0e1_20 e
example : tests check_38c2bb4ab0e1_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区农业环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb500030e1f51
原文节选
第二十九条（节选）　农业环境监督员滥用职权、玩忽职守、徇私舞弊的，由其所在单位或者有关主管机关给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_38c2bb4ab0e1_29 : Rule :=
  ⟨"农业环境监督员滥用职权、玩忽职守、徇私舞弊的", "由其所在单位或者有关主管机关给予行政处分", .discipline⟩
theorem rule_38c2bb4ab0e1_29 (e : Evidence) :
    inspectCase check_38c2bb4ab0e1_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_38c2bb4ab0e1_29.situation = .yes ∧ e.responseScope check_38c2bb4ab0e1_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_38c2bb4ab0e1_29.branch e = .yes ∧
    e.record check_38c2bb4ab0e1_29.branch check_38c2bb4ab0e1_29.response = .yes :=
  documented_iff check_38c2bb4ab0e1_29 e
example : tests check_38c2bb4ab0e1_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第三十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_d4664004c6ae_36 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_d4664004c6ae_36 (e : Evidence) :
    inspectCase check_d4664004c6ae_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d4664004c6ae_36.situation = .yes ∧ e.responseScope check_d4664004c6ae_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d4664004c6ae_36.branch e = .yes ∧
    e.record check_d4664004c6ae_36.branch check_d4664004c6ae_36.response = .yes :=
  documented_iff check_d4664004c6ae_36 e
example : tests check_d4664004c6ae_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十八条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_b794883fe0ab_48 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_b794883fe0ab_48 (e : Evidence) :
    inspectCase check_b794883fe0ab_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b794883fe0ab_48.situation = .yes ∧ e.responseScope check_b794883fe0ab_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b794883fe0ab_48.branch e = .yes ∧
    e.record check_b794883fe0ab_48.branch check_b794883fe0ab_48.response = .yes :=
  documented_iff check_b794883fe0ab_48 e
example : tests check_b794883fe0ab_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第四十九条（节选）　违反本条例第三十五条第一款规定，城市公共汽车客运经营者未与设区的市、县（市）人民政府交通运输主管部门签订补充协议或者变更协议，擅自从事延伸农村的城市公共汽车客运线路运营的，由设区的市、县（市）人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构责令其停止运营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下罚款；违法所得不足二万元或者没有违法所得的，处二万元以上十万元以下罚款。
责令事项及前提核对
-/
def check_b794883fe0ab_49 : Rule :=
  ⟨"违反本条例第三十五条第一款规定，城市公共汽车客运经营者未与设区的市、县（市）人民政府交通运输主管部门签订补充协议或者变更协议，擅自从事延伸农村的城市公共汽车客运线路运营的", "由设区的市、县（市）人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构责令其停止运营", .rectify⟩
theorem rule_b794883fe0ab_49 (e : Evidence) :
    inspectCase check_b794883fe0ab_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b794883fe0ab_49.situation = .yes ∧ e.responseScope check_b794883fe0ab_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b794883fe0ab_49.branch e = .yes ∧
    e.record check_b794883fe0ab_49.branch check_b794883fe0ab_49.response = .yes :=
  documented_iff check_b794883fe0ab_49 e
example : tests check_b794883fe0ab_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十三条（节选）　违反本条例第四十五条第一款规定，违法超限运输车辆和超过农村公路限载、限高、限宽、限长标准的车辆，在农村公路上行驶的，由县级人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构责令改正，可以处三万元以下罚款。
责令事项及前提核对
-/
def check_b794883fe0ab_53 : Rule :=
  ⟨"违反本条例第四十五条第一款规定，违法超限运输车辆和超过农村公路限载、限高、限宽、限长标准的车辆，在农村公路上行驶的", "由县级人民政府交通运输主管部门或者承担市辖区交通运输综合行政执法职能的机构责令改正，可以处三万元以下罚款", .rectify⟩
theorem rule_b794883fe0ab_53 (e : Evidence) :
    inspectCase check_b794883fe0ab_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b794883fe0ab_53.situation = .yes ∧ e.responseScope check_b794883fe0ab_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b794883fe0ab_53.branch e = .yes ∧
    e.record check_b794883fe0ab_53.branch check_b794883fe0ab_53.response = .yes :=
  documented_iff check_b794883fe0ab_53 e
example : tests check_b794883fe0ab_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
原文节选
第五十五条（节选）　县级以上人民政府以及交通运输主管部门、乡镇人民政府、街道办事处以及有关部门工作人员在农村公路工作中玩忽职守、徇私舞弊、滥用职权的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_b794883fe0ab_55 : Rule :=
  ⟨"县级以上人民政府以及交通运输主管部门、乡镇人民政府、街道办事处以及有关部门工作人员在农村公路工作中玩忽职守、徇私舞弊、滥用职权的", "依法给予处分", .discipline⟩
theorem rule_b794883fe0ab_55 (e : Evidence) :
    inspectCase check_b794883fe0ab_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b794883fe0ab_55.situation = .yes ∧ e.responseScope check_b794883fe0ab_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b794883fe0ab_55.branch e = .yes ∧
    e.record check_b794883fe0ab_55.branch check_b794883fe0ab_55.response = .yes :=
  documented_iff check_b794883fe0ab_55 e
example : tests check_b794883fe0ab_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844ec140452
原文节选
第二十五条（节选）　农村能源主管部门的工作人员不履行职责，玩忽职守，滥用职权，徇私舞弊的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_81c1f7a66fad_25 : Rule :=
  ⟨"农村能源主管部门的工作人员不履行职责，玩忽职守，滥用职权，徇私舞弊的", "由其所在单位或者上级主管部门依法给予行政处分", .discipline⟩
theorem rule_81c1f7a66fad_25 (e : Evidence) :
    inspectCase check_81c1f7a66fad_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81c1f7a66fad_25.situation = .yes ∧ e.responseScope check_81c1f7a66fad_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81c1f7a66fad_25.branch e = .yes ∧
    e.record check_81c1f7a66fad_25.branch check_81c1f7a66fad_25.response = .yes :=
  documented_iff check_81c1f7a66fad_25 e
example : tests check_81c1f7a66fad_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第二十九条（节选）　非法干涉承包合同的签订和履行，或者非法干涉承包方的正常生产经营，造成当事人经济损失的，应当予以赔偿。
赔偿和致损归属核对
-/
def check_3b4bc875ad85_29 : Rule :=
  ⟨"非法干涉承包合同的签订和履行，或者非法干涉承包方的正常生产经营，造成当事人经济损失的", "应当予以赔偿", .compensate⟩
theorem rule_3b4bc875ad85_29 (e : Evidence) :
    inspectCase check_3b4bc875ad85_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3b4bc875ad85_29.situation = .yes ∧ e.responseScope check_3b4bc875ad85_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3b4bc875ad85_29.branch e = .yes ∧
    e.record check_3b4bc875ad85_29.branch check_3b4bc875ad85_29.response = .yes :=
  documented_iff check_3b4bc875ad85_29 e
example : tests check_3b4bc875ad85_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第二十八条（节选）　损坏集体资产的，应当恢复原状或者折价赔偿。
赔偿和致损归属核对
-/
def check_7fdd8cbc6f7a_28 : Rule :=
  ⟨"损坏集体资产的", "应当恢复原状或者折价赔偿", .compensate⟩
theorem rule_7fdd8cbc6f7a_28 (e : Evidence) :
    inspectCase check_7fdd8cbc6f7a_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fdd8cbc6f7a_28.situation = .yes ∧ e.responseScope check_7fdd8cbc6f7a_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fdd8cbc6f7a_28.branch e = .yes ∧
    e.record check_7fdd8cbc6f7a_28.branch check_7fdd8cbc6f7a_28.response = .yes :=
  documented_iff check_7fdd8cbc6f7a_28 e
example : tests check_7fdd8cbc6f7a_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第三十一条（节选）　违反本条例规定，挪用集体资金三个月以内的，由县（市）农村经济经营管理机构责令限期归还，可并处以挪用金额10%至30%的罚款；拖欠集体资金的，应当限期归还；逾期不还的，农村集体经济组织可以比照银行规定的贷款利率加倍收取利息。
责令事项及前提核对
-/
def check_7fdd8cbc6f7a_31 : Rule :=
  ⟨"违反本条例规定，挪用集体资金三个月以内的", "由县（市）农村经济经营管理机构责令限期归还，可并处以挪用金额10%至30%的罚款", .rectify⟩
theorem rule_7fdd8cbc6f7a_31 (e : Evidence) :
    inspectCase check_7fdd8cbc6f7a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fdd8cbc6f7a_31.situation = .yes ∧ e.responseScope check_7fdd8cbc6f7a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fdd8cbc6f7a_31.branch e = .yes ∧
    e.record check_7fdd8cbc6f7a_31.branch check_7fdd8cbc6f7a_31.response = .yes :=
  documented_iff check_7fdd8cbc6f7a_31 e
example : tests check_7fdd8cbc6f7a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d479d0c0b
原文节选
第三十二条（节选）　集体资产管理人员失职，造成集体资产损失的，由农村集体经济组织按照规定权限追究责任；构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_7fdd8cbc6f7a_32 : Rule :=
  ⟨"集体资产管理人员失职，造成集体资产损失的", "由农村集体经济组织按照规定权限追究责任", .liability⟩
theorem rule_7fdd8cbc6f7a_32 (e : Evidence) :
    inspectCase check_7fdd8cbc6f7a_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7fdd8cbc6f7a_32.situation = .yes ∧ e.responseScope check_7fdd8cbc6f7a_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7fdd8cbc6f7a_32.branch e = .yes ∧
    e.record check_7fdd8cbc6f7a_32.branch check_7fdd8cbc6f7a_32.response = .yes :=
  documented_iff check_7fdd8cbc6f7a_32 e
example : tests check_7fdd8cbc6f7a_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_ee0877faad2f_62 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_ee0877faad2f_62 (e : Evidence) :
    inspectCase check_ee0877faad2f_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee0877faad2f_62.situation = .yes ∧ e.responseScope check_ee0877faad2f_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee0877faad2f_62.branch e = .yes ∧
    e.record check_ee0877faad2f_62.branch check_ee0877faad2f_62.response = .yes :=
  documented_iff check_ee0877faad2f_62 e
example : tests check_ee0877faad2f_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第二十一条（节选）　因开发建设造成北海银滩生态环境破坏的，由有关行政主管部门按照权限责令限期治理；开发建设单位逾期不治理或者治理不符合要求的，由县级以上人民政府责令停止开发建设。
责令事项及前提核对
-/
def check_a758dd9a3a8e_21 : Rule :=
  ⟨"因开发建设造成北海银滩生态环境破坏的", "由有关行政主管部门按照权限责令限期治理", .rectify⟩
theorem rule_a758dd9a3a8e_21 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_21.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_21.branch e = .yes ∧
    e.record check_a758dd9a3a8e_21.branch check_a758dd9a3a8e_21.response = .yes :=
  documented_iff check_a758dd9a3a8e_21 e
example : tests check_a758dd9a3a8e_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十二条（节选）　违反本条例规定，越权审批建设项目、擅自修改北海银滩核心保护区总体规划或者详细规划的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_a758dd9a3a8e_32 : Rule :=
  ⟨"违反本条例规定，越权审批建设项目、擅自修改北海银滩核心保护区总体规划或者详细规划的", "对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_a758dd9a3a8e_32 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_32.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_32.branch e = .yes ∧
    e.record check_a758dd9a3a8e_32.branch check_a758dd9a3a8e_32.response = .yes :=
  documented_iff check_a758dd9a3a8e_32 e
example : tests check_a758dd9a3a8e_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十三条（节选）　违反本条例第十五条规定，新建、扩建永久性建筑物的，由县级以上人民政府城乡规划行政主管部门责令停止违法行为，对单位处二十万元以上五十万元以下罚款，对个人处五万元以上十万元以下罚款，并依法拆除违法建筑物。
责令事项及前提核对
-/
def check_a758dd9a3a8e_33 : Rule :=
  ⟨"违反本条例第十五条规定，新建、扩建永久性建筑物的", "由县级以上人民政府城乡规划行政主管部门责令停止违法行为，对单位处二十万元以上五十万元以下罚款，对个人处五万元以上十万元以下罚款，并依法拆除违法建筑物", .rectify⟩
theorem rule_a758dd9a3a8e_33 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_33.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_33.branch e = .yes ∧
    e.record check_a758dd9a3a8e_33.branch check_a758dd9a3a8e_33.response = .yes :=
  documented_iff check_a758dd9a3a8e_33 e
example : tests check_a758dd9a3a8e_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十四条（节选）　违反本条例第十八条和第二十五条第四项规定，在北海银滩保护范围内毁坏或者擅自砍伐林木、采挖植被的，由县级以上人民政府城市管理或者林业行政主管部门按照管理权限责令停止违法行为，并依照《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和《城市绿化条例》处以罚款；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_a758dd9a3a8e_34 : Rule :=
  ⟨"违反本条例第十八条和第二十五条第四项规定，在北海银滩保护范围内毁坏或者擅自砍伐林木、采挖植被的", "由县级以上人民政府城市管理或者林业行政主管部门按照管理权限责令停止违法行为，并依照《中华人民共和国森林法》、《中华人民共和国森林法实施条例》和《城市绿化条例》处以罚款", .rectify⟩
theorem rule_a758dd9a3a8e_34 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_34.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_34.branch e = .yes ∧
    e.record check_a758dd9a3a8e_34.branch check_a758dd9a3a8e_34.response = .yes :=
  documented_iff check_a758dd9a3a8e_34 e
example : tests check_a758dd9a3a8e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十六条（节选）　违反本条例第二十八条规定，在沙坝上新建、扩建永久性建筑物或损毁沙坝、降低沙坝高度、破坏海岸景观的，由北海市海洋行政主管部门责令停止违法行为，采取补救措施，对单位处二十万元以上五十万元以下罚款，对个人处二万元以上五万元以下罚款。
责令事项及前提核对
-/
def check_a758dd9a3a8e_36 : Rule :=
  ⟨"违反本条例第二十八条规定，在沙坝上新建、扩建永久性建筑物或损毁沙坝、降低沙坝高度、破坏海岸景观的", "由北海市海洋行政主管部门责令停止违法行为，采取补救措施，对单位处二十万元以上五十万元以下罚款，对个人处二万元以上五万元以下罚款", .rectify⟩
theorem rule_a758dd9a3a8e_36 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_36.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_36.branch e = .yes ∧
    e.record check_a758dd9a3a8e_36.branch check_a758dd9a3a8e_36.response = .yes :=
  documented_iff check_a758dd9a3a8e_36 e
example : tests check_a758dd9a3a8e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_a758dd9a3a8e_38 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_a758dd9a3a8e_38 (e : Evidence) :
    inspectCase check_a758dd9a3a8e_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a758dd9a3a8e_38.situation = .yes ∧ e.responseScope check_a758dd9a3a8e_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a758dd9a3a8e_38.branch e = .yes ∧
    e.record check_a758dd9a3a8e_38.branch check_a758dd9a3a8e_38.response = .yes :=
  documented_iff check_a758dd9a3a8e_38 e
example : tests check_a758dd9a3a8e_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十七条（节选）　经营者违反本条例第七条规定，假冒他人注册商标的，依照《中华人民共和国商标法》及其实施条例的规定给予行政处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_1249672d3bd7_27 : Rule :=
  ⟨"经营者违反本条例第七条规定，假冒他人注册商标的", "依照《中华人民共和国商标法》及其实施条例的规定给予行政处罚", .refer⟩
theorem rule_1249672d3bd7_27 (e : Evidence) :
    inspectCase check_1249672d3bd7_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_27.situation = .yes ∧ e.responseScope check_1249672d3bd7_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_27.branch e = .yes ∧
    e.record check_1249672d3bd7_27.branch check_1249672d3bd7_27.response = .yes :=
  documented_iff check_1249672d3bd7_27 e
example : tests check_1249672d3bd7_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十八条（节选）　经营者违反本条例第八条、第十一条、第十二条、第十五条、第十六条、第十八条、第十九条规定的，依照《中华人民共和国反不正当竞争法》的规定给予行政处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_1249672d3bd7_28 : Rule :=
  ⟨"经营者违反本条例第八条、第十一条、第十二条、第十五条、第十六条、第十八条、第十九条规定的", "依照《中华人民共和国反不正当竞争法》的规定给予行政处罚", .refer⟩
theorem rule_1249672d3bd7_28 (e : Evidence) :
    inspectCase check_1249672d3bd7_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_28.situation = .yes ∧ e.responseScope check_1249672d3bd7_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_28.branch e = .yes ∧
    e.record check_1249672d3bd7_28.branch check_1249672d3bd7_28.response = .yes :=
  documented_iff check_1249672d3bd7_28 e
example : tests check_1249672d3bd7_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第二十九条（节选）　经营者违反本条例第九条规定的，依照《中华人民共和国产品质量法》、《广西壮族自治区产品质量监督管理条例》的规定给予行政处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_1249672d3bd7_29 : Rule :=
  ⟨"经营者违反本条例第九条规定的", "依照《中华人民共和国产品质量法》、《广西壮族自治区产品质量监督管理条例》的规定给予行政处罚", .refer⟩
theorem rule_1249672d3bd7_29 (e : Evidence) :
    inspectCase check_1249672d3bd7_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_29.situation = .yes ∧ e.responseScope check_1249672d3bd7_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_29.branch e = .yes ∧
    e.record check_1249672d3bd7_29.branch check_1249672d3bd7_29.response = .yes :=
  documented_iff check_1249672d3bd7_29 e
example : tests check_1249672d3bd7_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十条（节选）　经营者违反本条例第十条规定的，依照《中华人民共和国反不正当竞争法》、《中华人民共和国广告法》的规定给予行政处罚；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_1249672d3bd7_30 : Rule :=
  ⟨"经营者违反本条例第十条规定的", "依照《中华人民共和国反不正当竞争法》、《中华人民共和国广告法》的规定给予行政处罚", .refer⟩
theorem rule_1249672d3bd7_30 (e : Evidence) :
    inspectCase check_1249672d3bd7_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_30.situation = .yes ∧ e.responseScope check_1249672d3bd7_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_30.branch e = .yes ∧
    e.record check_1249672d3bd7_30.branch check_1249672d3bd7_30.response = .yes :=
  documented_iff check_1249672d3bd7_30 e
example : tests check_1249672d3bd7_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0adc90f4c11
原文节选
第三十七条（节选）　监督检查部门违法行使职权侵犯经营者合法权益造成损害的，应当依法承担行政赔偿责任。
赔偿和致损归属核对
-/
def check_1249672d3bd7_37 : Rule :=
  ⟨"监督检查部门违法行使职权侵犯经营者合法权益造成损害的", "应当依法承担行政赔偿责任", .compensate⟩
theorem rule_1249672d3bd7_37 (e : Evidence) :
    inspectCase check_1249672d3bd7_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1249672d3bd7_37.situation = .yes ∧ e.responseScope check_1249672d3bd7_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1249672d3bd7_37.branch e = .yes ∧
    e.record check_1249672d3bd7_37.branch check_1249672d3bd7_37.response = .yes :=
  documented_iff check_1249672d3bd7_37 e
example : tests check_1249672d3bd7_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d47eb16e860a3
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_84cb87b14cc1_36 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_84cb87b14cc1_36 (e : Evidence) :
    inspectCase check_84cb87b14cc1_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84cb87b14cc1_36.situation = .yes ∧ e.responseScope check_84cb87b14cc1_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84cb87b14cc1_36.branch e = .yes ∧
    e.record check_84cb87b14cc1_36.branch check_84cb87b14cc1_36.response = .yes :=
  documented_iff check_84cb87b14cc1_36 e
example : tests check_84cb87b14cc1_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_31a6894971ec_40 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_31a6894971ec_40 (e : Evidence) :
    inspectCase check_31a6894971ec_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a6894971ec_40.situation = .yes ∧ e.responseScope check_31a6894971ec_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a6894971ec_40.branch e = .yes ∧
    e.record check_31a6894971ec_40.branch check_31a6894971ec_40.response = .yes :=
  documented_iff check_31a6894971ec_40 e
example : tests check_31a6894971ec_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十一条（节选）　违反本条例规定，未经登记从事司法鉴定业务的，由设区的市以上人民政府司法行政部门责令停止违法活动，并处一万元以上三万元以下的罚款；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_31a6894971ec_41 : Rule :=
  ⟨"违反本条例规定，未经登记从事司法鉴定业务的", "由设区的市以上人民政府司法行政部门责令停止违法活动，并处一万元以上三万元以下的罚款", .rectify⟩
theorem rule_31a6894971ec_41 (e : Evidence) :
    inspectCase check_31a6894971ec_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a6894971ec_41.situation = .yes ∧ e.responseScope check_31a6894971ec_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a6894971ec_41.branch e = .yes ∧
    e.record check_31a6894971ec_41.branch check_31a6894971ec_41.response = .yes :=
  documented_iff check_31a6894971ec_41 e
example : tests check_31a6894971ec_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十四条（节选）　司法鉴定人故意作虚假鉴定或者因严重不负责任给当事人合法权益造成重大损失的，由自治区人民政府司法行政部门给予停止执业三个月以上一年以下的处罚。
处罚条件及认定核对
-/
def check_31a6894971ec_44 : Rule :=
  ⟨"司法鉴定人故意作虚假鉴定或者因严重不负责任给当事人合法权益造成重大损失的", "由自治区人民政府司法行政部门给予停止执业三个月以上一年以下的处罚", .impose⟩
theorem rule_31a6894971ec_44 (e : Evidence) :
    inspectCase check_31a6894971ec_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a6894971ec_44.situation = .yes ∧ e.responseScope check_31a6894971ec_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a6894971ec_44.branch e = .yes ∧
    e.record check_31a6894971ec_44.branch check_31a6894971ec_44.response = .yes :=
  documented_iff check_31a6894971ec_44 e
example : tests check_31a6894971ec_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十六条（节选）　司法鉴定机构违反司法鉴定收费规定的，由价格主管部门依法给予处罚。
处罚条件及认定核对
-/
def check_31a6894971ec_46 : Rule :=
  ⟨"司法鉴定机构违反司法鉴定收费规定的", "由价格主管部门依法给予处罚", .impose⟩
theorem rule_31a6894971ec_46 (e : Evidence) :
    inspectCase check_31a6894971ec_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a6894971ec_46.situation = .yes ∧ e.responseScope check_31a6894971ec_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a6894971ec_46.branch e = .yes ∧
    e.record check_31a6894971ec_46.branch check_31a6894971ec_46.response = .yes :=
  documented_iff check_31a6894971ec_46 e
example : tests check_31a6894971ec_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十七条（节选）　司法鉴定机构和司法鉴定人违法执业或者因过错给当事人造成损失的，由司法鉴定机构依法承担赔偿责任；司法鉴定机构不是法人的，设立司法鉴定机构的法人或者其他组织应当承担连带责任。
赔偿和致损归属核对
-/
def check_31a6894971ec_47 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人违法执业或者因过错给当事人造成损失的", "由司法鉴定机构依法承担赔偿责任", .compensate⟩
theorem rule_31a6894971ec_47 (e : Evidence) :
    inspectCase check_31a6894971ec_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a6894971ec_47.situation = .yes ∧ e.responseScope check_31a6894971ec_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a6894971ec_47.branch e = .yes ∧
    e.record check_31a6894971ec_47.branch check_31a6894971ec_47.response = .yes :=
  documented_iff check_31a6894971ec_47 e
example : tests check_31a6894971ec_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《广西壮族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f9ba16f2
原文节选
第四十八条（节选）　司法行政部门及其工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_31a6894971ec_48 : Rule :=
  ⟨"司法行政部门及其工作人员在司法鉴定管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_31a6894971ec_48 (e : Evidence) :
    inspectCase check_31a6894971ec_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_31a6894971ec_48.situation = .yes ∧ e.responseScope check_31a6894971ec_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_31a6894971ec_48.branch e = .yes ∧
    e.record check_31a6894971ec_48.branch check_31a6894971ec_48.response = .yes :=
  documented_iff check_31a6894971ec_48 e
example : tests check_31a6894971ec_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十九条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_27510068e21b_29 : Rule :=
  ⟨"违反本条例规定的行为，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_27510068e21b_29 (e : Evidence) :
    inspectCase check_27510068e21b_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27510068e21b_29.situation = .yes ∧ e.responseScope check_27510068e21b_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27510068e21b_29.branch e = .yes ∧
    e.record check_27510068e21b_29.branch check_27510068e21b_29.response = .yes :=
  documented_iff check_27510068e21b_29 e
example : tests check_27510068e21b_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第三十二条（节选）　违反本条例第十九条规定，合同提供方未将其制定或者使用的含有格式条款的合同文本在其经营所在地的市场监督管理部门网站进行公示的，由市场监督管理部门责令限期改正；逾期不改正的，处一千元以上三千元以下罚款。
责令事项及前提核对
-/
def check_27510068e21b_32 : Rule :=
  ⟨"违反本条例第十九条规定，合同提供方未将其制定或者使用的含有格式条款的合同文本在其经营所在地的市场监督管理部门网站进行公示的", "由市场监督管理部门责令限期改正", .rectify⟩
theorem rule_27510068e21b_32 (e : Evidence) :
    inspectCase check_27510068e21b_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27510068e21b_32.situation = .yes ∧ e.responseScope check_27510068e21b_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27510068e21b_32.branch e = .yes ∧
    e.record check_27510068e21b_32.branch check_27510068e21b_32.response = .yes :=
  documented_iff check_27510068e21b_32 e
example : tests check_27510068e21b_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第三十三条（节选）　市场监督管理部门未按照规定履行职责的，依照有关规定对直接负责的主管人员和直接责任人员给予处分。
处理依据转引核对
-/
def check_27510068e21b_33 : Rule :=
  ⟨"市场监督管理部门未按照规定履行职责的", "依照有关规定对直接负责的主管人员和直接责任人员给予处分", .refer⟩
theorem rule_27510068e21b_33 (e : Evidence) :
    inspectCase check_27510068e21b_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27510068e21b_33.situation = .yes ∧ e.responseScope check_27510068e21b_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27510068e21b_33.branch e = .yes ∧
    e.record check_27510068e21b_33.branch check_27510068e21b_33.response = .yes :=
  documented_iff check_27510068e21b_33 e
example : tests check_27510068e21b_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十二条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_1bb91f5e4999_52 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_1bb91f5e4999_52 (e : Evidence) :
    inspectCase check_1bb91f5e4999_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bb91f5e4999_52.situation = .yes ∧ e.responseScope check_1bb91f5e4999_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bb91f5e4999_52.branch e = .yes ∧
    e.record check_1bb91f5e4999_52.branch check_1bb91f5e4999_52.response = .yes :=
  documented_iff check_1bb91f5e4999_52 e
example : tests check_1bb91f5e4999_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十四条（节选）　违反本条例第二十二条第三款规定，未按照规定在指定的地点分类投放生活垃圾的，由县级人民政府环境卫生主管部门责令改正；多次违反投放规定或者有其他严重情节的，对单位处五万元以上十万元以下罚款，对个人处二百元以下罚款。
责令事项及前提核对
-/
def check_1bb91f5e4999_54 : Rule :=
  ⟨"违反本条例第二十二条第三款规定，未按照规定在指定的地点分类投放生活垃圾的", "由县级人民政府环境卫生主管部门责令改正", .rectify⟩
theorem rule_1bb91f5e4999_54 (e : Evidence) :
    inspectCase check_1bb91f5e4999_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1bb91f5e4999_54.situation = .yes ∧ e.responseScope check_1bb91f5e4999_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1bb91f5e4999_54.branch e = .yes ∧
    e.record check_1bb91f5e4999_54.branch check_1bb91f5e4999_54.response = .yes :=
  documented_iff check_1bb91f5e4999_54 e
example : tests check_1bb91f5e4999_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第四十条（节选）　国家工作人员违反本条例规定，在调解、处理权属纠纷工作中，滥用职权、索贿受贿、徇私舞弊或者怂恿、挑唆群众的，依法给予处分。
处分对象及认定核对
-/
def check_edea94233596_40 : Rule :=
  ⟨"国家工作人员违反本条例规定，在调解、处理权属纠纷工作中，滥用职权、索贿受贿、徇私舞弊或者怂恿、挑唆群众的", "依法给予处分", .discipline⟩
theorem rule_edea94233596_40 (e : Evidence) :
    inspectCase check_edea94233596_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edea94233596_40.situation = .yes ∧ e.responseScope check_edea94233596_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edea94233596_40.branch e = .yes ∧
    e.record check_edea94233596_40.branch check_edea94233596_40.response = .yes :=
  documented_iff check_edea94233596_40 e
example : tests check_edea94233596_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第四十一条（节选）　违反本条例第六条规定，擅自改变争议范围内的土地、山林和水利的利用现状，毁坏地上农作物、经济作物、附着物和水利设施等或者砍伐有争议的林木的，依据有关法律、法规进行处罚；造成损失的，应当依法承担赔偿责任。
处理依据转引核对
-/
def check_edea94233596_41 : Rule :=
  ⟨"违反本条例第六条规定，擅自改变争议范围内的土地、山林和水利的利用现状，毁坏地上农作物、经济作物、附着物和水利设施等或者砍伐有争议的林木的", "依据有关法律、法规进行处罚", .refer⟩
theorem rule_edea94233596_41 (e : Evidence) :
    inspectCase check_edea94233596_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_edea94233596_41.situation = .yes ∧ e.responseScope check_edea94233596_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_edea94233596_41.branch e = .yes ∧
    e.record check_edea94233596_41.branch check_edea94233596_41.response = .yes :=
  documented_iff check_edea94233596_41 e
example : tests check_edea94233596_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第二十一条（节选）　土地违法案件是指违反土地法律、法规，依法应当追究法律责任的案件。
追责前提及认定核对
-/
def check_0955e979829f_21 : Rule :=
  ⟨"土地违法案件是指违反土地法律、法规", "依法应当追究法律责任的案件", .liability⟩
theorem rule_0955e979829f_21 (e : Evidence) :
    inspectCase check_0955e979829f_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0955e979829f_21.situation = .yes ∧ e.responseScope check_0955e979829f_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0955e979829f_21.branch e = .yes ∧
    e.record check_0955e979829f_21.branch check_0955e979829f_21.response = .yes :=
  documented_iff check_0955e979829f_21 e
example : tests check_0955e979829f_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三十五条（节选）　自然资源行政主管部门及其工作人员不依法履行土地监察职责，或者在土地监察活动中徇私舞弊、玩忽职守、滥用职权的，由其所在单位或主管机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0955e979829f_35 : Rule :=
  ⟨"自然资源行政主管部门及其工作人员不依法履行土地监察职责，或者在土地监察活动中徇私舞弊、玩忽职守、滥用职权的", "由其所在单位或主管机关给予处分", .discipline⟩
theorem rule_0955e979829f_35 (e : Evidence) :
    inspectCase check_0955e979829f_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0955e979829f_35.situation = .yes ∧ e.responseScope check_0955e979829f_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0955e979829f_35.branch e = .yes ∧
    e.record check_0955e979829f_35.branch check_0955e979829f_35.response = .yes :=
  documented_iff check_0955e979829f_35 e
example : tests check_0955e979829f_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_0cca74435909_62 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_0cca74435909_62 (e : Evidence) :
    inspectCase check_0cca74435909_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cca74435909_62.situation = .yes ∧ e.responseScope check_0cca74435909_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cca74435909_62.branch e = .yes ∧
    e.record check_0cca74435909_62.branch check_0cca74435909_62.response = .yes :=
  documented_iff check_0cca74435909_62 e
example : tests check_0cca74435909_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六十三条（节选）　违反本条例第三十条第二款规定，未经批准或者采取欺骗手段骗取批准，将未利用地改为建设用地的，依照土地管理法律、行政法规关于未经批准或者采取欺骗手段骗取批准，将农用地改为建设用地的规定处罚。
处理依据转引核对
-/
def check_0cca74435909_63 : Rule :=
  ⟨"违反本条例第三十条第二款规定，未经批准或者采取欺骗手段骗取批准，将未利用地改为建设用地的", "依照土地管理法律、行政法规关于未经批准或者采取欺骗手段骗取批准，将农用地改为建设用地的规定处罚", .refer⟩
theorem rule_0cca74435909_63 (e : Evidence) :
    inspectCase check_0cca74435909_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cca74435909_63.situation = .yes ∧ e.responseScope check_0cca74435909_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cca74435909_63.branch e = .yes ∧
    e.record check_0cca74435909_63.branch check_0cca74435909_63.response = .yes :=
  documented_iff check_0cca74435909_63 e
example : tests check_0cca74435909_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六十四条（节选）　违反本条例第二十五条第四款规定，破坏或者擅自改变永久基本农田保护标志的，由乡（镇）人民政府、街道办事处责令恢复原状，可处以三百元以上一千元以下罚款。
责令事项及前提核对
-/
def check_0cca74435909_64 : Rule :=
  ⟨"违反本条例第二十五条第四款规定，破坏或者擅自改变永久基本农田保护标志的", "由乡（镇）人民政府、街道办事处责令恢复原状，可处以三百元以上一千元以下罚款", .rectify⟩
theorem rule_0cca74435909_64 (e : Evidence) :
    inspectCase check_0cca74435909_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cca74435909_64.situation = .yes ∧ e.responseScope check_0cca74435909_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cca74435909_64.branch e = .yes ∧
    e.record check_0cca74435909_64.branch check_0cca74435909_64.response = .yes :=
  documented_iff check_0cca74435909_64 e
example : tests check_0cca74435909_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六十五条（节选）　各级人民政府和有关部门的工作人员在土地管理工作中玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0cca74435909_65 : Rule :=
  ⟨"各级人民政府和有关部门的工作人员在土地管理工作中玩忽职守、滥用职权、徇私舞弊的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_0cca74435909_65 (e : Evidence) :
    inspectCase check_0cca74435909_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0cca74435909_65.situation = .yes ∧ e.responseScope check_0cca74435909_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0cca74435909_65.branch e = .yes ∧
    e.record check_0cca74435909_65.branch check_0cca74435909_65.response = .yes :=
  documented_iff check_0cca74435909_65 e
example : tests check_0cca74435909_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第六十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_47c7ed41ecfb_60 : Rule :=
  ⟨"违反本条例规定，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_47c7ed41ecfb_60 (e : Evidence) :
    inspectCase check_47c7ed41ecfb_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47c7ed41ecfb_60.situation = .yes ∧ e.responseScope check_47c7ed41ecfb_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47c7ed41ecfb_60.branch e = .yes ∧
    e.record check_47c7ed41ecfb_60.branch check_47c7ed41ecfb_60.response = .yes :=
  documented_iff check_47c7ed41ecfb_60 e
example : tests check_47c7ed41ecfb_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第六十三条（节选）　违反本条例第三十一条第二款规定，受委托从事风险管控、修复的单位从事同一项目的风险管控效果评估、修复效果评估的，由县级以上人民政府生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款，并依法另行委托有关单位对风险管控效果、修复效果进行评估，所需费用由土壤污染责任人或者土地使用权人承担；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。
责令事项及前提核对
-/
def check_47c7ed41ecfb_63 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，受委托从事风险管控、修复的单位从事同一项目的风险管控效果评估、修复效果评估的", "由县级以上人民政府生态环境主管部门或者其他负有土壤污染防治监督管理职责的部门责令改正，处二万元以上二十万元以下罚款", .rectify⟩
theorem rule_47c7ed41ecfb_63 (e : Evidence) :
    inspectCase check_47c7ed41ecfb_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47c7ed41ecfb_63.situation = .yes ∧ e.responseScope check_47c7ed41ecfb_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47c7ed41ecfb_63.branch e = .yes ∧
    e.record check_47c7ed41ecfb_63.branch check_47c7ed41ecfb_63.response = .yes :=
  documented_iff check_47c7ed41ecfb_63 e
example : tests check_47c7ed41ecfb_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定；构成犯罪的，依法追究刑事责任。
处理依据转引核对
-/
def check_5d3eb1b531dd_39 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_5d3eb1b531dd_39 (e : Evidence) :
    inspectCase check_5d3eb1b531dd_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d3eb1b531dd_39.situation = .yes ∧ e.responseScope check_5d3eb1b531dd_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d3eb1b531dd_39.branch e = .yes ∧
    e.record check_5d3eb1b531dd_39.branch check_5d3eb1b531dd_39.response = .yes :=
  documented_iff check_5d3eb1b531dd_39 e
example : tests check_5d3eb1b531dd_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第四十条（节选）　违反本条例第七条第一款规定，从事相关金融业务未按照国家有关规定办理备案手续，或者地方金融组织变更相关事项，未按照国家有关规定办理备案等手续的，由自治区人民政府地方金融监督管理部门责令限期改正；逾期不改正的，处五万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_5d3eb1b531dd_40 : Rule :=
  ⟨"违反本条例第七条第一款规定，从事相关金融业务未按照国家有关规定办理备案手续，或者地方金融组织变更相关事项，未按照国家有关规定办理备案等手续的", "由自治区人民政府地方金融监督管理部门责令限期改正", .rectify⟩
theorem rule_5d3eb1b531dd_40 (e : Evidence) :
    inspectCase check_5d3eb1b531dd_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5d3eb1b531dd_40.situation = .yes ∧ e.responseScope check_5d3eb1b531dd_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5d3eb1b531dd_40.branch e = .yes ∧
    e.record check_5d3eb1b531dd_40.branch check_5d3eb1b531dd_40.response = .yes :=
  documented_iff check_5d3eb1b531dd_40 e
example : tests check_5d3eb1b531dd_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第二十二条（节选）　违反本条例第十二条规定，采矿权人未依法履行地质环境治理责任的，由县级以上人民政府自然资源行政主管部门责令限期治理；逾期不治理的，可以处2万元以上20万元以下的罚款。
责令事项及前提核对
-/
def check_092116ffa523_22 : Rule :=
  ⟨"违反本条例第十二条规定，采矿权人未依法履行地质环境治理责任的", "由县级以上人民政府自然资源行政主管部门责令限期治理", .rectify⟩
theorem rule_092116ffa523_22 (e : Evidence) :
    inspectCase check_092116ffa523_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_092116ffa523_22.situation = .yes ∧ e.responseScope check_092116ffa523_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_092116ffa523_22.branch e = .yes ∧
    e.record check_092116ffa523_22.branch check_092116ffa523_22.response = .yes :=
  documented_iff check_092116ffa523_22 e
example : tests check_092116ffa523_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十三条（节选）　违反本条例第十条第二款规定，未取得资质证书从事房地产开发经营或者开发企业承担超过其资质等级规定规模的房地产开发项目的，由开发主管部门责令其停止开发经营活动，处五万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_9dd09d1d19e5_33 : Rule :=
  ⟨"违反本条例第十条第二款规定，未取得资质证书从事房地产开发经营或者开发企业承担超过其资质等级规定规模的房地产开发项目的", "由开发主管部门责令其停止开发经营活动，处五万元以上十万元以下的罚款", .rectify⟩
theorem rule_9dd09d1d19e5_33 (e : Evidence) :
    inspectCase check_9dd09d1d19e5_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dd09d1d19e5_33.situation = .yes ∧ e.responseScope check_9dd09d1d19e5_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dd09d1d19e5_33.branch e = .yes ∧
    e.record check_9dd09d1d19e5_33.branch check_9dd09d1d19e5_33.response = .yes :=
  documented_iff check_9dd09d1d19e5_33 e
example : tests check_9dd09d1d19e5_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十六条（节选）　违反本条例第二十四条第二款规定，未取得《商品房预售许可证》擅自预售商品房的，由开发主管部门责令其停止预售活动，没收违法所得，可处以商品房预售所得款项千分之二以上千分之十以下的罚款。
责令事项及前提核对
-/
def check_9dd09d1d19e5_36 : Rule :=
  ⟨"违反本条例第二十四条第二款规定，未取得《商品房预售许可证》擅自预售商品房的", "由开发主管部门责令其停止预售活动，没收违法所得，可处以商品房预售所得款项千分之二以上千分之十以下的罚款", .rectify⟩
theorem rule_9dd09d1d19e5_36 (e : Evidence) :
    inspectCase check_9dd09d1d19e5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dd09d1d19e5_36.situation = .yes ∧ e.responseScope check_9dd09d1d19e5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dd09d1d19e5_36.branch e = .yes ∧
    e.record check_9dd09d1d19e5_36.branch check_9dd09d1d19e5_36.response = .yes :=
  documented_iff check_9dd09d1d19e5_36 e
example : tests check_9dd09d1d19e5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十八条（节选）　开发企业不按规定办理变更或者注销房地产开发企业资质等级证书的，由开发主管部门责令限期改正；逾期不改的，可处以五百元以上一千元以下的罚款。
责令事项及前提核对
-/
def check_9dd09d1d19e5_38 : Rule :=
  ⟨"开发企业不按规定办理变更或者注销房地产开发企业资质等级证书的", "由开发主管部门责令限期改正", .rectify⟩
theorem rule_9dd09d1d19e5_38 (e : Evidence) :
    inspectCase check_9dd09d1d19e5_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dd09d1d19e5_38.situation = .yes ∧ e.responseScope check_9dd09d1d19e5_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dd09d1d19e5_38.branch e = .yes ∧
    e.record check_9dd09d1d19e5_38.branch check_9dd09d1d19e5_38.response = .yes :=
  documented_iff check_9dd09d1d19e5_38 e
example : tests check_9dd09d1d19e5_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十九条（节选）　构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_9dd09d1d19e5_39 : Rule :=
  ⟨"构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_9dd09d1d19e5_39 (e : Evidence) :
    inspectCase check_9dd09d1d19e5_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dd09d1d19e5_39.situation = .yes ∧ e.responseScope check_9dd09d1d19e5_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dd09d1d19e5_39.branch e = .yes ∧
    e.record check_9dd09d1d19e5_39.branch check_9dd09d1d19e5_39.response = .yes :=
  documented_iff check_9dd09d1d19e5_39 e
example : tests check_9dd09d1d19e5_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第四十条（节选）　违反本条例第三十一条第二款规定，向社会公开出售享受税费减免等优惠政策的保障性安居工程住房的，由开发主管部门责令其限期改正，已出售的责令其补缴减免的税费，并处以销售额百分之一以上百分之三以下的罚款。
责令事项及前提核对
-/
def check_9dd09d1d19e5_40 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，向社会公开出售享受税费减免等优惠政策的保障性安居工程住房的", "由开发主管部门责令其限期改正，已出售的责令其补缴减免的税费，并处以销售额百分之一以上百分之三以下的罚款", .rectify⟩
theorem rule_9dd09d1d19e5_40 (e : Evidence) :
    inspectCase check_9dd09d1d19e5_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9dd09d1d19e5_40.situation = .yes ∧ e.responseScope check_9dd09d1d19e5_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9dd09d1d19e5_40.branch e = .yes ∧
    e.record check_9dd09d1d19e5_40.branch check_9dd09d1d19e5_40.response = .yes :=
  documented_iff check_9dd09d1d19e5_40 e
example : tests check_9dd09d1d19e5_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十三条（节选）　违反本条例规定，法律、法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_168518b7c9d2_43 : Rule :=
  ⟨"违反本条例规定，法律、法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_168518b7c9d2_43 (e : Evidence) :
    inspectCase check_168518b7c9d2_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_168518b7c9d2_43.situation = .yes ∧ e.responseScope check_168518b7c9d2_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_168518b7c9d2_43.branch e = .yes ∧
    e.record check_168518b7c9d2_43.branch check_168518b7c9d2_43.response = .yes :=
  documented_iff check_168518b7c9d2_43 e
example : tests check_168518b7c9d2_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第七十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，从其规定。
处理依据转引核对
-/
def check_78b8edc354ce_75 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "从其规定", .refer⟩
theorem rule_78b8edc354ce_75 (e : Evidence) :
    inspectCase check_78b8edc354ce_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_78b8edc354ce_75.situation = .yes ∧ e.responseScope check_78b8edc354ce_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_78b8edc354ce_75.branch e = .yes ∧
    e.record check_78b8edc354ce_75.branch check_78b8edc354ce_75.response = .yes :=
  documented_iff check_78b8edc354ce_75 e
example : tests check_78b8edc354ce_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第五十九条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
处理依据转引核对
-/
def check_5a84430c13b4_59 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有法律责任规定的", "适用其规定", .refer⟩
theorem rule_5a84430c13b4_59 (e : Evidence) :
    inspectCase check_5a84430c13b4_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a84430c13b4_59.situation = .yes ∧ e.responseScope check_5a84430c13b4_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a84430c13b4_59.branch e = .yes ∧
    e.record check_5a84430c13b4_59.branch check_5a84430c13b4_59.response = .yes :=
  documented_iff check_5a84430c13b4_59 e
example : tests check_5a84430c13b4_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《广西壮族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5ac5f91340c
原文节选
第六十一条（节选）　负有安全生产监督管理职责的部门的工作人员，在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_5a84430c13b4_61 : Rule :=
  ⟨"负有安全生产监督管理职责的部门的工作人员，在安全生产监督管理工作中滥用职权、玩忽职守、徇私舞弊的", "依法给予处分", .discipline⟩
theorem rule_5a84430c13b4_61 (e : Evidence) :
    inspectCase check_5a84430c13b4_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a84430c13b4_61.situation = .yes ∧ e.responseScope check_5a84430c13b4_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a84430c13b4_61.branch e = .yes ∧
    e.record check_5a84430c13b4_61.branch check_5a84430c13b4_61.response = .yes :=
  documented_iff check_5a84430c13b4_61 e
example : tests check_5a84430c13b4_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第三十二条（节选）　义务教育阶段学校未经批准，擅自举办各种名目的实验班、兴趣班的，由县级人民政府教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_ef1d1c65a24d_32 : Rule :=
  ⟨"义务教育阶段学校未经批准，擅自举办各种名目的实验班、兴趣班的", "由县级人民政府教育行政部门责令限期改正", .rectify⟩
theorem rule_ef1d1c65a24d_32 (e : Evidence) :
    inspectCase check_ef1d1c65a24d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef1d1c65a24d_32.situation = .yes ∧ e.responseScope check_ef1d1c65a24d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef1d1c65a24d_32.branch e = .yes ∧
    e.record check_ef1d1c65a24d_32.branch check_ef1d1c65a24d_32.response = .yes :=
  documented_iff check_ef1d1c65a24d_32 e
example : tests check_ef1d1c65a24d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十二条（节选）　违反本办法第十四条规定，在新建、改建公路建筑控制区内擅自重建、扩建、改建原有建筑物或者构筑物的，由交通运输主管部门或者公路管理机构责令限期拆除，并可以处五万元以下的罚款。
责令事项及前提核对
-/
def check_88f858509487_32 : Rule :=
  ⟨"违反本办法第十四条规定，在新建、改建公路建筑控制区内擅自重建、扩建、改建原有建筑物或者构筑物的", "由交通运输主管部门或者公路管理机构责令限期拆除，并可以处五万元以下的罚款", .rectify⟩
theorem rule_88f858509487_32 (e : Evidence) :
    inspectCase check_88f858509487_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88f858509487_32.situation = .yes ∧ e.responseScope check_88f858509487_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88f858509487_32.branch e = .yes ∧
    e.record check_88f858509487_32.branch check_88f858509487_32.response = .yes :=
  documented_iff check_88f858509487_32 e
example : tests check_88f858509487_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十六条（节选）　违反本办法第二十四条第二款规定，拒缴、逃缴收费公路车辆通行费的，由收费站工作人员责令补缴；经劝说仍不补缴或者堵塞收费车道，影响其他车辆正常通行的，由交通运输主管部门或者公路管理机构将堵塞收费车道的车辆拖离，所需费用由当事人承担；强行冲卡，造成收费设施损毁的，依法承担赔偿责任。
责令事项及前提核对
-/
def check_88f858509487_36 : Rule :=
  ⟨"违反本办法第二十四条第二款规定，拒缴、逃缴收费公路车辆通行费的", "由收费站工作人员责令补缴", .rectify⟩
theorem rule_88f858509487_36 (e : Evidence) :
    inspectCase check_88f858509487_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_88f858509487_36.situation = .yes ∧ e.responseScope check_88f858509487_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_88f858509487_36.branch e = .yes ∧
    e.record check_88f858509487_36.branch check_88f858509487_36.response = .yes :=
  documented_iff check_88f858509487_36 e
example : tests check_88f858509487_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第二十三条（节选）　违反本办法第十一条或者第十三条规定推广农业技术的，由当地县级以上农业技术推广主管部门责令其停止推广行为；给农业生产经营组织或者农业劳动者造成损失的，应当承担民事赔偿责任，对直接负责的主管人员和其他直接责任人员可以由其所在单位或者上级机关给予行政处分。
责令事项及前提核对
-/
def check_6397d64f1279_23 : Rule :=
  ⟨"违反本办法第十一条或者第十三条规定推广农业技术的", "由当地县级以上农业技术推广主管部门责令其停止推广行为", .rectify⟩
theorem rule_6397d64f1279_23 (e : Evidence) :
    inspectCase check_6397d64f1279_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6397d64f1279_23.situation = .yes ∧ e.responseScope check_6397d64f1279_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6397d64f1279_23.branch e = .yes ∧
    e.record check_6397d64f1279_23.branch check_6397d64f1279_23.response = .yes :=
  documented_iff check_6397d64f1279_23 e
example : tests check_6397d64f1279_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第二十五条（节选）　农业技术推广主管部门、农业技术推广机构的工作人员在农业技术推广工作中玩忽职守、徇私舞弊，未构成犯罪的，对直接负责的主管人员和其他直接责任人员可以由其所在单位或者上级机关给予行政处分；给公民、法人和其他组织造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_6397d64f1279_25 : Rule :=
  ⟨"农业技术推广主管部门、农业技术推广机构的工作人员在农业技术推广工作中玩忽职守、徇私舞弊，未构成犯罪的", "对直接负责的主管人员和其他直接责任人员可以由其所在单位或者上级机关给予行政处分", .discipline⟩
theorem rule_6397d64f1279_25 (e : Evidence) :
    inspectCase check_6397d64f1279_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6397d64f1279_25.situation = .yes ∧ e.responseScope check_6397d64f1279_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6397d64f1279_25.branch e = .yes ∧
    e.record check_6397d64f1279_25.branch check_6397d64f1279_25.response = .yes :=
  documented_iff check_6397d64f1279_25 e
example : tests check_6397d64f1279_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee98d52e65
原文节选
第二十条（节选）　管理语言文字工作的部门和其他有关部门及其工作人员，不依法履行职务或者在执行公务中滥用职权、徇私舞弊的，由所在单位或者有关部门给予行政处分。
处分对象及认定核对
-/
def check_598f5d1b749b_20 : Rule :=
  ⟨"管理语言文字工作的部门和其他有关部门及其工作人员，不依法履行职务或者在执行公务中滥用职权、徇私舞弊的", "由所在单位或者有关部门给予行政处分", .discipline⟩
theorem rule_598f5d1b749b_20 (e : Evidence) :
    inspectCase check_598f5d1b749b_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_598f5d1b749b_20.situation = .yes ∧ e.responseScope check_598f5d1b749b_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_598f5d1b749b_20.branch e = .yes ∧
    e.record check_598f5d1b749b_20.branch check_598f5d1b749b_20.response = .yes :=
  documented_iff check_598f5d1b749b_20 e
example : tests check_598f5d1b749b_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十三条（节选）　上级人民政府或者城乡规划主管部门发现下级人民政府或者城乡规划主管部门违法编制、审批、修改和实施城乡规划的，应当责令有关人民政府或者城乡规划主管部门予以改正。
责令事项及前提核对
-/
def check_eb01f3285929_53 : Rule :=
  ⟨"上级人民政府或者城乡规划主管部门发现下级人民政府或者城乡规划主管部门违法编制、审批、修改和实施城乡规划的", "应当责令有关人民政府或者城乡规划主管部门予以改正", .rectify⟩
theorem rule_eb01f3285929_53 (e : Evidence) :
    inspectCase check_eb01f3285929_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb01f3285929_53.situation = .yes ∧ e.responseScope check_eb01f3285929_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb01f3285929_53.branch e = .yes ∧
    e.record check_eb01f3285929_53.branch check_eb01f3285929_53.response = .yes :=
  documented_iff check_eb01f3285929_53 e
example : tests check_eb01f3285929_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十四条（节选）　城乡规划主管部门对违反城乡规划许可进行建设的行为未依法制止，或者未责令建设单位限期改正的，本级人民政府或者上一级城乡规划主管部门应当责令其作出具体行政行为。
责令事项及前提核对
-/
def check_eb01f3285929_54 : Rule :=
  ⟨"城乡规划主管部门对违反城乡规划许可进行建设的行为未依法制止，或者未责令建设单位限期改正的", "本级人民政府或者上一级城乡规划主管部门应当责令其作出具体行政行为", .rectify⟩
theorem rule_eb01f3285929_54 (e : Evidence) :
    inspectCase check_eb01f3285929_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb01f3285929_54.situation = .yes ∧ e.responseScope check_eb01f3285929_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb01f3285929_54.branch e = .yes ∧
    e.record check_eb01f3285929_54.branch check_eb01f3285929_54.response = .yes :=
  documented_iff check_eb01f3285929_54 e
example : tests check_eb01f3285929_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《广西壮族自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5d662e63166
原文节选
第五十八条（节选）　违反本办法第三十一条第一款规定，未取得建设工程规划许可证进行建设的，由城乡规划主管部门或者自治区人民政府确定的镇人民政府责令停止建设。
责令事项及前提核对
-/
def check_eb01f3285929_58 : Rule :=
  ⟨"违反本办法第三十一条第一款规定，未取得建设工程规划许可证进行建设的", "由城乡规划主管部门或者自治区人民政府确定的镇人民政府责令停止建设", .rectify⟩
theorem rule_eb01f3285929_58 (e : Evidence) :
    inspectCase check_eb01f3285929_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb01f3285929_58.situation = .yes ∧ e.responseScope check_eb01f3285929_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb01f3285929_58.branch e = .yes ∧
    e.record check_eb01f3285929_58.branch check_eb01f3285929_58.response = .yes :=
  documented_iff check_eb01f3285929_58 e
example : tests check_eb01f3285929_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement
