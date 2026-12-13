import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第五十条（节选）　适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本条例规定送适龄儿童、少年接受义务教育的，由乡镇人民政府、街道办事处或者县级人民政府教育主管部门给予批评教育，责令限期改正。
责令事项及前提核对
-/
def check_741d521c1464_50 : Rule :=
  ⟨"适龄儿童、少年的父母或者其他法定监护人无正当理由未依照本条例规定送适龄儿童、少年接受义务教育的", "由乡镇人民政府、街道办事处或者县级人民政府教育主管部门给予批评教育，责令限期改正", .rectify⟩
theorem rule_741d521c1464_50 (e : Evidence) :
    inspectCase check_741d521c1464_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_741d521c1464_50.situation = .yes ∧ e.responseScope check_741d521c1464_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_741d521c1464_50.branch e = .yes ∧
    e.record check_741d521c1464_50.branch check_741d521c1464_50.response = .yes :=
  documented_iff check_741d521c1464_50 e
example : tests check_741d521c1464_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省乌溪江环境保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e23fd1d5b
原文节选
第十三条（节选）　违反本规定和国家、省有关环境保护、水土保持、水污染防治和水资源利用等法律、法规规定的，依照有关法律、法规的规定进行处罚。
处理依据转引核对
-/
def check_dd9aa989e981_13 : Rule :=
  ⟨"违反本规定和国家、省有关环境保护、水土保持、水污染防治和水资源利用等法律、法规规定的", "依照有关法律、法规的规定进行处罚", .refer⟩
theorem rule_dd9aa989e981_13 (e : Evidence) :
    inspectCase check_dd9aa989e981_13 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dd9aa989e981_13.situation = .yes ∧ e.responseScope check_dd9aa989e981_13.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dd9aa989e981_13.branch e = .yes ∧
    e.record check_dd9aa989e981_13.branch check_dd9aa989e981_13.response = .yes :=
  documented_iff check_dd9aa989e981_13 e
example : tests check_dd9aa989e981_13 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十七条（节选）　违反本条例第八条第（二）项规定的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出和未售出的产品，下同）货值金额等值以上三倍以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_1987789056d3_27 : Rule :=
  ⟨"违反本条例第八条第（二）项规定的", "责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品（包括已售出和未售出的产品，下同）货值金额等值以上三倍以下的罚款", .rectify⟩
theorem rule_1987789056d3_27 (e : Evidence) :
    inspectCase check_1987789056d3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1987789056d3_27.situation = .yes ∧ e.responseScope check_1987789056d3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1987789056d3_27.branch e = .yes ∧
    e.record check_1987789056d3_27.branch check_1987789056d3_27.response = .yes :=
  documented_iff check_1987789056d3_27 e
example : tests check_1987789056d3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十九条（节选）　违反本条例第八条第（四）项、第（五）项规定的，责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_1987789056d3_29 : Rule :=
  ⟨"违反本条例第八条第（四）项、第（五）项规定的", "责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额等值以下的罚款", .rectify⟩
theorem rule_1987789056d3_29 (e : Evidence) :
    inspectCase check_1987789056d3_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1987789056d3_29.situation = .yes ∧ e.responseScope check_1987789056d3_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1987789056d3_29.branch e = .yes ∧
    e.record check_1987789056d3_29.branch check_1987789056d3_29.response = .yes :=
  documented_iff check_1987789056d3_29 e
example : tests check_1987789056d3_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十条（节选）　违反本条例第八条第（六）项规定的，责令改正；拒不改正的，处违法生产、销售产品货值金额百分之三十以下的罚款；有违法所得的，并处没收违法所得。
责令事项及前提核对
-/
def check_1987789056d3_30 : Rule :=
  ⟨"违反本条例第八条第（六）项规定的", "责令改正", .rectify⟩
theorem rule_1987789056d3_30 (e : Evidence) :
    inspectCase check_1987789056d3_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1987789056d3_30.situation = .yes ∧ e.responseScope check_1987789056d3_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1987789056d3_30.branch e = .yes ∧
    e.record check_1987789056d3_30.branch check_1987789056d3_30.response = .yes :=
  documented_iff check_1987789056d3_30 e
example : tests check_1987789056d3_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十六条（节选）　违反本条例第十二条规定的，责令改正，没收违法所得；拒不改正的，处违法生产、销售产品货值金额等值以下的罚款。
责令事项及前提核对
-/
def check_1987789056d3_36 : Rule :=
  ⟨"违反本条例第十二条规定的", "责令改正，没收违法所得", .rectify⟩
theorem rule_1987789056d3_36 (e : Evidence) :
    inspectCase check_1987789056d3_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1987789056d3_36.situation = .yes ∧ e.responseScope check_1987789056d3_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1987789056d3_36.branch e = .yes ∧
    e.record check_1987789056d3_36.branch check_1987789056d3_36.response = .yes :=
  documented_iff check_1987789056d3_36 e
example : tests check_1987789056d3_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第三十九条（节选）　法律、法规对行使行政处罚权的机关另有规定的，依照有关法律、法规的规定执行。
处理依据转引核对
-/
def check_1987789056d3_39 : Rule :=
  ⟨"法律、法规对行使行政处罚权的机关另有规定的", "依照有关法律、法规的规定执行", .refer⟩
theorem rule_1987789056d3_39 (e : Evidence) :
    inspectCase check_1987789056d3_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1987789056d3_39.situation = .yes ∧ e.responseScope check_1987789056d3_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1987789056d3_39.branch e = .yes ∧
    e.record check_1987789056d3_39.branch check_1987789056d3_39.response = .yes :=
  documented_iff check_1987789056d3_39 e
example : tests check_1987789056d3_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第三十八条（节选）　人力资源社会保障主管部门和劳动保障监察员违法行使职权，侵犯用人单位或者劳动者合法权益的，依法承担赔偿责任。
追责前提及认定核对
-/
def check_6dd90267e2bc_38 : Rule :=
  ⟨"人力资源社会保障主管部门和劳动保障监察员违法行使职权，侵犯用人单位或者劳动者合法权益的", "依法承担赔偿责任", .liability⟩
theorem rule_6dd90267e2bc_38 (e : Evidence) :
    inspectCase check_6dd90267e2bc_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6dd90267e2bc_38.situation = .yes ∧ e.responseScope check_6dd90267e2bc_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6dd90267e2bc_38.branch e = .yes ∧
    e.record check_6dd90267e2bc_38.branch check_6dd90267e2bc_38.response = .yes :=
  documented_iff check_6dd90267e2bc_38 e
example : tests check_6dd90267e2bc_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第二十二条（节选）　行政执法监督人员在行政执法监督活动中，滥用职权、玩忽职守、徇私舞弊或者有其他渎职行为的，由发证机关收缴其监督检查证件，并由有权机关依法给予处分。
处分对象及认定核对
-/
def check_2df6c33edfb3_22 : Rule :=
  ⟨"行政执法监督人员在行政执法监督活动中，滥用职权、玩忽职守、徇私舞弊或者有其他渎职行为的", "由发证机关收缴其监督检查证件，并由有权机关依法给予处分", .discipline⟩
theorem rule_2df6c33edfb3_22 (e : Evidence) :
    inspectCase check_2df6c33edfb3_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2df6c33edfb3_22.situation = .yes ∧ e.responseScope check_2df6c33edfb3_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2df6c33edfb3_22.branch e = .yes ∧
    e.record check_2df6c33edfb3_22.branch check_2df6c33edfb3_22.response = .yes :=
  documented_iff check_2df6c33edfb3_22 e
example : tests check_2df6c33edfb3_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第七十五条（节选）　未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由乡镇人民政府、街道办事处责令停止建设，限期改正；对其中违法行为情节严重且违法行为人逾期不改正的，乡镇人民政府、街道办事处应当拆除。
责令事项及前提核对
-/
def check_60cad60d0f0b_75 : Rule :=
  ⟨"未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的", "由乡镇人民政府、街道办事处责令停止建设，限期改正", .rectify⟩
theorem rule_60cad60d0f0b_75 (e : Evidence) :
    inspectCase check_60cad60d0f0b_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_60cad60d0f0b_75.situation = .yes ∧ e.responseScope check_60cad60d0f0b_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_60cad60d0f0b_75.branch e = .yes ∧
    e.record check_60cad60d0f0b_75.branch check_60cad60d0f0b_75.response = .yes :=
  documented_iff check_60cad60d0f0b_75 e
example : tests check_60cad60d0f0b_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十五条（节选）　《土地违法行为行政处罚决定书》或《土地侵权行为处理决定书》送达后，作出行政处罚（处理）决定的机关应依法督促当事人履行。
处罚条件及认定核对
-/
def check_148161758c79_35 : Rule :=
  ⟨"《土地违法行为行政处罚决定书》或《土地侵权行为处理决定书》送达后", "作出行政处罚（处理）决定的机关应依法督促当事人履行", .impose⟩
theorem rule_148161758c79_35 (e : Evidence) :
    inspectCase check_148161758c79_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_148161758c79_35.situation = .yes ∧ e.responseScope check_148161758c79_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_148161758c79_35.branch e = .yes ∧
    e.record check_148161758c79_35.branch check_148161758c79_35.response = .yes :=
  documented_iff check_148161758c79_35 e
example : tests check_148161758c79_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十九条（节选）　违反本条例规定，未经批准或者采取欺骗手段骗取批准，将未利用地改为建设用地的，依照土地管理法律、法规关于未经批准或者采取欺骗手段骗取批准，将农用地改为建设用地的规定处罚。
处理依据转引核对
-/
def check_e17812b3f9ad_69 : Rule :=
  ⟨"违反本条例规定，未经批准或者采取欺骗手段骗取批准，将未利用地改为建设用地的", "依照土地管理法律、法规关于未经批准或者采取欺骗手段骗取批准，将农用地改为建设用地的规定处罚", .refer⟩
theorem rule_e17812b3f9ad_69 (e : Evidence) :
    inspectCase check_e17812b3f9ad_69 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e17812b3f9ad_69.situation = .yes ∧ e.responseScope check_e17812b3f9ad_69.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e17812b3f9ad_69.branch e = .yes ∧
    e.record check_e17812b3f9ad_69.branch check_e17812b3f9ad_69.response = .yes :=
  documented_iff check_e17812b3f9ad_69 e
example : tests check_e17812b3f9ad_69 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第五十四条（节选）　幼儿园工作人员违反本条例规定，虐待、歧视、体罚、变相体罚、侮辱学龄前儿童，实施其他损害学龄前儿童身心健康行为，或者收受、索取学龄前儿童家长财物，尚未构成犯罪的，由所在幼儿园或者教育行政部门给予处分，幼儿园可以依法解除聘用合同或者劳动合同。
处分对象及认定核对
-/
def check_0c1cdcfae74b_54 : Rule :=
  ⟨"幼儿园工作人员违反本条例规定，虐待、歧视、体罚、变相体罚、侮辱学龄前儿童，实施其他损害学龄前儿童身心健康行为，或者收受、索取学龄前儿童家长财物，尚未构成犯罪的", "由所在幼儿园或者教育行政部门给予处分，幼儿园可以依法解除聘用合同或者劳动合同", .discipline⟩
theorem rule_0c1cdcfae74b_54 (e : Evidence) :
    inspectCase check_0c1cdcfae74b_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c1cdcfae74b_54.situation = .yes ∧ e.responseScope check_0c1cdcfae74b_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c1cdcfae74b_54.branch e = .yes ∧
    e.record check_0c1cdcfae74b_54.branch check_0c1cdcfae74b_54.response = .yes :=
  documented_iff check_0c1cdcfae74b_54 e
example : tests check_0c1cdcfae74b_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第四十七条（节选）　矿山安全监督人员和安全管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；不构成犯罪的，给予行政处分。
追责前提及认定核对
-/
def check_faaa796157c7_47 : Rule :=
  ⟨"矿山安全监督人员和安全管理人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_faaa796157c7_47 (e : Evidence) :
    inspectCase check_faaa796157c7_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_faaa796157c7_47.situation = .yes ∧ e.responseScope check_faaa796157c7_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_faaa796157c7_47.branch e = .yes ∧
    e.record check_faaa796157c7_47.branch check_faaa796157c7_47.response = .yes :=
  documented_iff check_faaa796157c7_47 e
example : tests check_faaa796157c7_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第二十八条（节选）　工会劳动法律监督员未按规定履行监督职责或者徇私舞弊，损害劳动者或者用人单位合法权益的，由所在工会责令改正，依照有关规定给予处分。
责令事项及前提核对
-/
def check_27b8b8410cb3_28 : Rule :=
  ⟨"工会劳动法律监督员未按规定履行监督职责或者徇私舞弊，损害劳动者或者用人单位合法权益的", "由所在工会责令改正，依照有关规定给予处分", .rectify⟩
theorem rule_27b8b8410cb3_28 (e : Evidence) :
    inspectCase check_27b8b8410cb3_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27b8b8410cb3_28.situation = .yes ∧ e.responseScope check_27b8b8410cb3_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27b8b8410cb3_28.branch e = .yes ∧
    e.record check_27b8b8410cb3_28.branch check_27b8b8410cb3_28.response = .yes :=
  documented_iff check_27b8b8410cb3_28 e
example : tests check_27b8b8410cb3_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第三十一条（节选）　违反本条例第六条第二款规定，发布广告未按照规定明示有关内容的，由市场监督管理部门责令停止发布广告，对广告主处十万元以下罚款。
责令事项及前提核对
-/
def check_f88a3c505d39_31 : Rule :=
  ⟨"违反本条例第六条第二款规定，发布广告未按照规定明示有关内容的", "由市场监督管理部门责令停止发布广告，对广告主处十万元以下罚款", .rectify⟩
theorem rule_f88a3c505d39_31 (e : Evidence) :
    inspectCase check_f88a3c505d39_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f88a3c505d39_31.situation = .yes ∧ e.responseScope check_f88a3c505d39_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f88a3c505d39_31.branch e = .yes ∧
    e.record check_f88a3c505d39_31.branch check_f88a3c505d39_31.response = .yes :=
  documented_iff check_f88a3c505d39_31 e
example : tests check_f88a3c505d39_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第四十二条（节选）　广播电视台（站）违反《中华人民共和国著作权法》的，由著作权行政管理部门依法处罚。
处罚条件及认定核对
-/
def check_572cf33c114c_42 : Rule :=
  ⟨"广播电视台（站）违反《中华人民共和国著作权法》的", "由著作权行政管理部门依法处罚", .impose⟩
theorem rule_572cf33c114c_42 (e : Evidence) :
    inspectCase check_572cf33c114c_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_572cf33c114c_42.situation = .yes ∧ e.responseScope check_572cf33c114c_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_572cf33c114c_42.branch e = .yes ∧
    e.record check_572cf33c114c_42.branch check_572cf33c114c_42.response = .yes :=
  documented_iff check_572cf33c114c_42 e
example : tests check_572cf33c114c_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十条（节选）　因建设监理机构的过错造成建设工程损失的，建设监理机构应依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_f1f575bc8621_30 : Rule :=
  ⟨"因建设监理机构的过错造成建设工程损失的", "建设监理机构应依法承担赔偿责任", .compensate⟩
theorem rule_f1f575bc8621_30 (e : Evidence) :
    inspectCase check_f1f575bc8621_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1f575bc8621_30.situation = .yes ∧ e.responseScope check_f1f575bc8621_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1f575bc8621_30.branch e = .yes ∧
    e.record check_f1f575bc8621_30.branch check_f1f575bc8621_30.response = .yes :=
  documented_iff check_f1f575bc8621_30 e
example : tests check_f1f575bc8621_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第四十条（节选）　工程勘察设计单位违反工程勘察设计标准、规范、规程，勘察设计质量低劣的，由县级以上建设行政主管部门或者会同有关部门责令其限期纠正，予以通报批评，并可按规定的权限责令其停业整顿或者吊销其资格证书。
责令事项及前提核对
-/
def check_9a4dde59e5ff_40 : Rule :=
  ⟨"工程勘察设计单位违反工程勘察设计标准、规范、规程，勘察设计质量低劣的", "由县级以上建设行政主管部门或者会同有关部门责令其限期纠正，予以通报批评，并可按规定的权限责令其停业整顿或者吊销其资格证书", .rectify⟩
theorem rule_9a4dde59e5ff_40 (e : Evidence) :
    inspectCase check_9a4dde59e5ff_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a4dde59e5ff_40.situation = .yes ∧ e.responseScope check_9a4dde59e5ff_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a4dde59e5ff_40.branch e = .yes ∧
    e.record check_9a4dde59e5ff_40.branch check_9a4dde59e5ff_40.response = .yes :=
  documented_iff check_9a4dde59e5ff_40 e
example : tests check_9a4dde59e5ff_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第三十九条（节选）　业主、承包商、建设监理机构的工作人员以及建设工程质量监督管理人员，在工程建设活动中玩忽职守、徇私舞弊、滥用职权、行贿受贿，构成犯罪的，依法追究刑事责任；不构成犯罪的，由其所在单位或上级主管部门给予行政处分。
追责前提及认定核对
-/
def check_8ef5f872e704_39 : Rule :=
  ⟨"业主、承包商、建设监理机构的工作人员以及建设工程质量监督管理人员，在工程建设活动中玩忽职守、徇私舞弊、滥用职权、行贿受贿，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8ef5f872e704_39 (e : Evidence) :
    inspectCase check_8ef5f872e704_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ef5f872e704_39.situation = .yes ∧ e.responseScope check_8ef5f872e704_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ef5f872e704_39.branch e = .yes ∧
    e.record check_8ef5f872e704_39.branch check_8ef5f872e704_39.response = .yes :=
  documented_iff check_8ef5f872e704_39 e
example : tests check_8ef5f872e704_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb96eeb2328
原文节选
第四十二条（节选）　因业主或勘察、设计、施工、监理的原因以及因建筑材料、设备、构配件不合格的原因产生建设工程质量问题，造成他人人身、财产损害的，应按合同约定及国家和省的有关规定承担相应赔偿责任。
赔偿和致损归属核对
-/
def check_8ef5f872e704_42 : Rule :=
  ⟨"因业主或勘察、设计、施工、监理的原因以及因建筑材料、设备、构配件不合格的原因产生建设工程质量问题，造成他人人身、财产损害的", "应按合同约定及国家和省的有关规定承担相应赔偿责任", .compensate⟩
theorem rule_8ef5f872e704_42 (e : Evidence) :
    inspectCase check_8ef5f872e704_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8ef5f872e704_42.situation = .yes ∧ e.responseScope check_8ef5f872e704_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8ef5f872e704_42.branch e = .yes ∧
    e.record check_8ef5f872e704_42.branch check_8ef5f872e704_42.response = .yes :=
  documented_iff check_8ef5f872e704_42 e
example : tests check_8ef5f872e704_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六十七条（节选）　取得娱乐经营许可证的酒吧经营者有本条例第三十三条规定行为的，由文化广电旅游部门依法予以处罚。
处罚条件及认定核对
-/
def check_ccccba7c81f0_67 : Rule :=
  ⟨"取得娱乐经营许可证的酒吧经营者有本条例第三十三条规定行为的", "由文化广电旅游部门依法予以处罚", .impose⟩
theorem rule_ccccba7c81f0_67 (e : Evidence) :
    inspectCase check_ccccba7c81f0_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ccccba7c81f0_67.situation = .yes ∧ e.responseScope check_ccccba7c81f0_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ccccba7c81f0_67.branch e = .yes ∧
    e.record check_ccccba7c81f0_67.branch check_ccccba7c81f0_67.response = .yes :=
  documented_iff check_ccccba7c81f0_67 e
example : tests check_ccccba7c81f0_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第五十八条（节选）　违反本条例第三十四条规定向林农收取费用的，责令如数退还林农，并对单位主管人员和直接责任人员，按管理权限由有关部门给予行政处分。
处分对象及认定核对
-/
def check_1c112990b7c6_58 : Rule :=
  ⟨"违反本条例第三十四条规定向林农收取费用的", "责令如数退还林农，并对单位主管人员和直接责任人员，按管理权限由有关部门给予行政处分", .discipline⟩
theorem rule_1c112990b7c6_58 (e : Evidence) :
    inspectCase check_1c112990b7c6_58 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c112990b7c6_58.situation = .yes ∧ e.responseScope check_1c112990b7c6_58.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c112990b7c6_58.branch e = .yes ∧
    e.record check_1c112990b7c6_58.branch check_1c112990b7c6_58.response = .yes :=
  documented_iff check_1c112990b7c6_58 e
example : tests check_1c112990b7c6_58 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第六十条（节选）　林业行政执法人员在执行公务中玩忽职守，滥用职权，徇私舞弊的，按管理权限由有关部门给予行政处分。
处分对象及认定核对
-/
def check_1c112990b7c6_60 : Rule :=
  ⟨"林业行政执法人员在执行公务中玩忽职守，滥用职权，徇私舞弊的", "按管理权限由有关部门给予行政处分", .discipline⟩
theorem rule_1c112990b7c6_60 (e : Evidence) :
    inspectCase check_1c112990b7c6_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c112990b7c6_60.situation = .yes ∧ e.responseScope check_1c112990b7c6_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c112990b7c6_60.branch e = .yes ∧
    e.record check_1c112990b7c6_60.branch check_1c112990b7c6_60.response = .yes :=
  documented_iff check_1c112990b7c6_60 e
example : tests check_1c112990b7c6_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第六十一条（节选）　违反《森林法》《森林法实施条例》规定构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_1c112990b7c6_61 : Rule :=
  ⟨"违反《森林法》《森林法实施条例》规定构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_1c112990b7c6_61 (e : Evidence) :
    inspectCase check_1c112990b7c6_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1c112990b7c6_61.situation = .yes ∧ e.responseScope check_1c112990b7c6_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1c112990b7c6_61.branch e = .yes ∧
    e.record check_1c112990b7c6_61.branch check_1c112990b7c6_61.response = .yes :=
  documented_iff check_1c112990b7c6_61 e
example : tests check_1c112990b7c6_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第五十四条（节选）　违反本条例第二十七条、第二十八条规定，内河农（林）自用船舶的所有人未申请办理船舶编号、未按规定在船舶显著位置设置船号牌、乘载人员未穿着救生衣或者未有乘载人员携带手机等通信设备的，由海事管理机构、交通运输主管部门、政府确定的负有水上活动安全监督管理职责的部门或者机构、乡镇人民政府、街道办事处给予批评教育，责令改正。
责令事项及前提核对
-/
def check_b99909327e05_54 : Rule :=
  ⟨"违反本条例第二十七条、第二十八条规定，内河农（林）自用船舶的所有人未申请办理船舶编号、未按规定在船舶显著位置设置船号牌、乘载人员未穿着救生衣或者未有乘载人员携带手机等通信设备的", "由海事管理机构、交通运输主管部门、政府确定的负有水上活动安全监督管理职责的部门或者机构、乡镇人民政府、街道办事处给予批评教育，责令改正", .rectify⟩
theorem rule_b99909327e05_54 (e : Evidence) :
    inspectCase check_b99909327e05_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b99909327e05_54.situation = .yes ∧ e.responseScope check_b99909327e05_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b99909327e05_54.branch e = .yes ∧
    e.record check_b99909327e05_54.branch check_b99909327e05_54.response = .yes :=
  documented_iff check_b99909327e05_54 e
example : tests check_b99909327e05_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第三十八条（节选）　水土保持方案编制、水土保持监测的技术服务机构及其从业人员违反法律、法规和国家有关技术标准规定，弄虚作假、徇私舞弊或者严重失职的，依照有关法律、法规规定处罚。
处理依据转引核对
-/
def check_db26658be02c_38 : Rule :=
  ⟨"水土保持方案编制、水土保持监测的技术服务机构及其从业人员违反法律、法规和国家有关技术标准规定，弄虚作假、徇私舞弊或者严重失职的", "依照有关法律、法规规定处罚", .refer⟩
theorem rule_db26658be02c_38 (e : Evidence) :
    inspectCase check_db26658be02c_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db26658be02c_38.situation = .yes ∧ e.responseScope check_db26658be02c_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db26658be02c_38.branch e = .yes ∧
    e.record check_db26658be02c_38.branch check_db26658be02c_38.response = .yes :=
  documented_iff check_db26658be02c_38 e
example : tests check_db26658be02c_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第四十八条（节选）　违反本条例规定受到行政处罚的行为，属于《浙江省公共信用信息管理条例》规定的不良信息的，按照有关规定记入信用档案。
处理依据转引核对
-/
def check_8356279fe0f8_48 : Rule :=
  ⟨"违反本条例规定受到行政处罚的行为，属于《浙江省公共信用信息管理条例》规定的不良信息的", "按照有关规定记入信用档案", .refer⟩
theorem rule_8356279fe0f8_48 (e : Evidence) :
    inspectCase check_8356279fe0f8_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8356279fe0f8_48.situation = .yes ∧ e.responseScope check_8356279fe0f8_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8356279fe0f8_48.branch e = .yes ∧
    e.record check_8356279fe0f8_48.branch check_8356279fe0f8_48.response = .yes :=
  documented_iff check_8356279fe0f8_48 e
example : tests check_8356279fe0f8_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第二十七条（节选）　电子商务经营者违反本条例第十四条规定，构成滥用市场支配地位行为的，依照反垄断有关法律、行政法规规定处罚。
处理依据转引核对
-/
def check_c1d8ab18291e_27 : Rule :=
  ⟨"电子商务经营者违反本条例第十四条规定，构成滥用市场支配地位行为的", "依照反垄断有关法律、行政法规规定处罚", .refer⟩
theorem rule_c1d8ab18291e_27 (e : Evidence) :
    inspectCase check_c1d8ab18291e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c1d8ab18291e_27.situation = .yes ∧ e.responseScope check_c1d8ab18291e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c1d8ab18291e_27.branch e = .yes ∧
    e.record check_c1d8ab18291e_27.branch check_c1d8ab18291e_27.response = .yes :=
  documented_iff check_c1d8ab18291e_27 e
example : tests check_c1d8ab18291e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第三十七条（节选）　对违反本条例规定的行为，法律、行政法规已有处罚规定的，依照有关规定执行。
处理依据转引核对
-/
def check_92bb65534183_37 : Rule :=
  ⟨"对违反本条例规定的行为，法律、行政法规已有处罚规定的", "依照有关规定执行", .refer⟩
theorem rule_92bb65534183_37 (e : Evidence) :
    inspectCase check_92bb65534183_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92bb65534183_37.situation = .yes ∧ e.responseScope check_92bb65534183_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92bb65534183_37.branch e = .yes ∧
    e.record check_92bb65534183_37.branch check_92bb65534183_37.response = .yes :=
  documented_iff check_92bb65534183_37 e
example : tests check_92bb65534183_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第三十九条（节选）　违反本条例第二十三条、第二十七条规定的，由县级以上地质矿产主管部门按规定权限责令改正，并处以相当于矿产资源损失价值百分之五十以下的罚款；情节严重的，由原登记发证机关吊销许可证。
责令事项及前提核对
-/
def check_92bb65534183_39 : Rule :=
  ⟨"违反本条例第二十三条、第二十七条规定的", "由县级以上地质矿产主管部门按规定权限责令改正，并处以相当于矿产资源损失价值百分之五十以下的罚款", .rectify⟩
theorem rule_92bb65534183_39 (e : Evidence) :
    inspectCase check_92bb65534183_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_92bb65534183_39.situation = .yes ∧ e.responseScope check_92bb65534183_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_92bb65534183_39.branch e = .yes ∧
    e.record check_92bb65534183_39.branch check_92bb65534183_39.response = .yes :=
  documented_iff check_92bb65534183_39 e
example : tests check_92bb65534183_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第五十一条（节选）　违反本条例规定，用人单位伪造、变造、故意毁灭有关账册、材料，或者不设账册，致使基本养老保险费数额无法确定的，依照有关法律、行政法规的规定给予处罚，并依照本条例第十四条规定征缴。
处理依据转引核对
-/
def check_e81b1a594a42_51 : Rule :=
  ⟨"违反本条例规定，用人单位伪造、变造、故意毁灭有关账册、材料，或者不设账册，致使基本养老保险费数额无法确定的", "依照有关法律、行政法规的规定给予处罚，并依照本条例第十四条规定征缴", .refer⟩
theorem rule_e81b1a594a42_51 (e : Evidence) :
    inspectCase check_e81b1a594a42_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e81b1a594a42_51.situation = .yes ∧ e.responseScope check_e81b1a594a42_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e81b1a594a42_51.branch e = .yes ∧
    e.record check_e81b1a594a42_51.branch check_e81b1a594a42_51.response = .yes :=
  documented_iff check_e81b1a594a42_51 e
example : tests check_e81b1a594a42_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
