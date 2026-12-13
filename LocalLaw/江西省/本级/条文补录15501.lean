import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第五十四条（节选）　县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_6d8b49744c72_54 : Rule :=
  ⟨"县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_6d8b49744c72_54 (e : Evidence) :
    inspectCase check_6d8b49744c72_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d8b49744c72_54.situation = .yes ∧ e.responseScope check_6d8b49744c72_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d8b49744c72_54.branch e = .yes ∧
    e.record check_6d8b49744c72_54.branch check_6d8b49744c72_54.response = .yes :=
  documented_iff check_6d8b49744c72_54 e
example : tests check_6d8b49744c72_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十八条（节选）　产品质量检验机构伪造检验结果或者出具虚假证明的，依照《产品质量法》第五十七条的规定予以处罚。
明示条件分句·处理依据转引核对
-/
def check_4fa737f7272e_38 : Rule :=
  ⟨"产品质量检验机构伪造检验结果或者出具虚假证明的", "依照《产品质量法》第五十七条的规定予以处罚", .refer⟩
theorem rule_4fa737f7272e_38 (e : Evidence) :
    inspectCase check_4fa737f7272e_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fa737f7272e_38.situation = .yes ∧ e.responseScope check_4fa737f7272e_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fa737f7272e_38.branch e = .yes ∧
    e.record check_4fa737f7272e_38.branch check_4fa737f7272e_38.response = .yes :=
  documented_iff check_4fa737f7272e_38 e
example : tests check_4fa737f7272e_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第十五条（节选）　因举报造成举报人及其亲属的名誉、财产受到侵害的，受理举报机关应责令侵权人停止侵害、赔礼道歉、赔偿损失。
明示条件分句·赔偿和致损归属核对
-/
def check_a748fcf009d4_15 : Rule :=
  ⟨"因举报造成举报人及其亲属的名誉、财产受到侵害的", "受理举报机关应责令侵权人停止侵害、赔礼道歉、赔偿损失", .compensate⟩
theorem rule_a748fcf009d4_15 (e : Evidence) :
    inspectCase check_a748fcf009d4_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a748fcf009d4_15.situation = .yes ∧ e.responseScope check_a748fcf009d4_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a748fcf009d4_15.branch e = .yes ∧
    e.record check_a748fcf009d4_15.branch check_a748fcf009d4_15.response = .yes :=
  documented_iff check_a748fcf009d4_15 e
example : tests check_a748fcf009d4_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第三十条（节选）　违反本条例规定，负有军人优待义务的单位不履行优待义务的，由有关部门责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分。
明示条件分句·处分对象及认定核对
-/
def check_e2edd1c806f3_30 : Rule :=
  ⟨"违反本条例规定，负有军人优待义务的单位不履行优待义务的", "由有关部门责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_e2edd1c806f3_30 (e : Evidence) :
    inspectCase check_e2edd1c806f3_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e2edd1c806f3_30.situation = .yes ∧ e.responseScope check_e2edd1c806f3_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e2edd1c806f3_30.branch e = .yes ∧
    e.record check_e2edd1c806f3_30.branch check_e2edd1c806f3_30.response = .yes :=
  documented_iff check_e2edd1c806f3_30 e
example : tests check_e2edd1c806f3_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第四十四条（节选）　农民专业合作社及其管理人员采取弄虚作假、隐瞒真实情况等方式，套取政府扶持项目和资金的，由有关部门依法追回项目资金并追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_b3e0c991adfe_44 : Rule :=
  ⟨"农民专业合作社及其管理人员采取弄虚作假、隐瞒真实情况等方式，套取政府扶持项目和资金的", "由有关部门依法追回项目资金并追究其法律责任", .liability⟩
theorem rule_b3e0c991adfe_44 (e : Evidence) :
    inspectCase check_b3e0c991adfe_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b3e0c991adfe_44.situation = .yes ∧ e.responseScope check_b3e0c991adfe_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b3e0c991adfe_44.branch e = .yes ∧
    e.record check_b3e0c991adfe_44.branch check_b3e0c991adfe_44.response = .yes :=
  documented_iff check_b3e0c991adfe_44 e
example : tests check_b3e0c991adfe_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十九条（节选）　情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_56059db365a8_29 : Rule :=
  ⟨"情节严重的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_56059db365a8_29 (e : Evidence) :
    inspectCase check_56059db365a8_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56059db365a8_29.situation = .yes ∧ e.responseScope check_56059db365a8_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56059db365a8_29.branch e = .yes ∧
    e.record check_56059db365a8_29.branch check_56059db365a8_29.response = .yes :=
  documented_iff check_56059db365a8_29 e
example : tests check_56059db365a8_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十六条（节选）　拒绝或者拖延尸检，超过规定时间，影响死因判定的，由拒绝或者拖延的一方承担责任。
明示条件分句·追责前提及认定核对
-/
def check_6bc161365c4e_26 : Rule :=
  ⟨"拒绝或者拖延尸检，超过规定时间，影响死因判定的", "由拒绝或者拖延的一方承担责任", .liability⟩
theorem rule_6bc161365c4e_26 (e : Evidence) :
    inspectCase check_6bc161365c4e_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bc161365c4e_26.situation = .yes ∧ e.responseScope check_6bc161365c4e_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bc161365c4e_26.branch e = .yes ∧
    e.record check_6bc161365c4e_26.branch check_6bc161365c4e_26.response = .yes :=
  documented_iff check_6bc161365c4e_26 e
example : tests check_6bc161365c4e_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第六十条（节选）　医疗责任保险的承保机构违反本条例第五十五条规定，拖延支付赔偿款项的，由保险监督管理机构依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_6bc161365c4e_60 : Rule :=
  ⟨"医疗责任保险的承保机构违反本条例第五十五条规定，拖延支付赔偿款项的", "由保险监督管理机构依法予以处罚", .impose⟩
theorem rule_6bc161365c4e_60 (e : Evidence) :
    inspectCase check_6bc161365c4e_60 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bc161365c4e_60.situation = .yes ∧ e.responseScope check_6bc161365c4e_60.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bc161365c4e_60.branch e = .yes ∧
    e.record check_6bc161365c4e_60.branch check_6bc161365c4e_60.response = .yes :=
  documented_iff check_6bc161365c4e_60 e
example : tests check_6bc161365c4e_60 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第二十三条（节选）　市场开办者未履行本条例第十一条规定，造成市场交易秩序混乱的，由工商行政管理部门予以警告，责令限期整顿。
明示条件分句·处罚条件及认定核对
-/
def check_7380a93e5b7d_23 : Rule :=
  ⟨"市场开办者未履行本条例第十一条规定，造成市场交易秩序混乱的", "由工商行政管理部门予以警告，责令限期整顿", .impose⟩
theorem rule_7380a93e5b7d_23 (e : Evidence) :
    inspectCase check_7380a93e5b7d_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7380a93e5b7d_23.situation = .yes ∧ e.responseScope check_7380a93e5b7d_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7380a93e5b7d_23.branch e = .yes ∧
    e.record check_7380a93e5b7d_23.branch check_7380a93e5b7d_23.response = .yes :=
  documented_iff check_7380a93e5b7d_23 e
example : tests check_7380a93e5b7d_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十八条（节选）　因学校以外的第三人实施侵害行为造成未成年学生人身伤害的，由第三人承担责任。
明示条件分句·追责前提及认定核对
-/
def check_16bc05201aec_48 : Rule :=
  ⟨"因学校以外的第三人实施侵害行为造成未成年学生人身伤害的", "由第三人承担责任", .liability⟩
theorem rule_16bc05201aec_48 (e : Evidence) :
    inspectCase check_16bc05201aec_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16bc05201aec_48.situation = .yes ∧ e.responseScope check_16bc05201aec_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16bc05201aec_48.branch e = .yes ∧
    e.record check_16bc05201aec_48.branch check_16bc05201aec_48.response = .yes :=
  documented_iff check_16bc05201aec_48 e
example : tests check_16bc05201aec_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第六十二条（节选）　慈善组织违反本办法规定，伪造、变造、出租或者出借公开募捐资格证书的，由县级以上人民政府民政部门给予警告，责令限期改正。
明示条件分句·处罚条件及认定核对
-/
def check_b7594f51f245_62 : Rule :=
  ⟨"慈善组织违反本办法规定，伪造、变造、出租或者出借公开募捐资格证书的", "由县级以上人民政府民政部门给予警告，责令限期改正", .impose⟩
theorem rule_b7594f51f245_62 (e : Evidence) :
    inspectCase check_b7594f51f245_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b7594f51f245_62.situation = .yes ∧ e.responseScope check_b7594f51f245_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b7594f51f245_62.branch e = .yes ∧
    e.record check_b7594f51f245_62.branch check_b7594f51f245_62.response = .yes :=
  documented_iff check_b7594f51f245_62 e
example : tests check_b7594f51f245_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第六十六条（节选）　机动车之间发生交通事故造成人身伤亡、财产损失的，由机动车各方所投保的保险公司在机动车交通事故责任强制保险责任限额范围内予以赔偿；
明示条件分句·赔偿和致损归属核对
-/
def check_618dfc6ecd17_66 : Rule :=
  ⟨"机动车之间发生交通事故造成人身伤亡、财产损失的", "由机动车各方所投保的保险公司在机动车交通事故责任强制保险责任限额范围内予以赔偿", .compensate⟩
theorem rule_618dfc6ecd17_66 (e : Evidence) :
    inspectCase check_618dfc6ecd17_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_66.situation = .yes ∧ e.responseScope check_618dfc6ecd17_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_66.branch e = .yes ∧
    e.record check_618dfc6ecd17_66.branch check_618dfc6ecd17_66.response = .yes :=
  documented_iff check_618dfc6ecd17_66 e
example : tests check_618dfc6ecd17_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第六十八条（节选）　非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的，由有过错的一方承担赔偿责任；
明示条件分句·赔偿和致损归属核对
-/
def check_618dfc6ecd17_68 : Rule :=
  ⟨"非机动车之间、非机动车与行人之间发生交通事故造成人身伤亡、财产损失的", "由有过错的一方承担赔偿责任", .compensate⟩
theorem rule_618dfc6ecd17_68 (e : Evidence) :
    inspectCase check_618dfc6ecd17_68 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_68.situation = .yes ∧ e.responseScope check_618dfc6ecd17_68.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_68.branch e = .yes ∧
    e.record check_618dfc6ecd17_68.branch check_618dfc6ecd17_68.response = .yes :=
  documented_iff check_618dfc6ecd17_68 e
example : tests check_618dfc6ecd17_68 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第九十四条（节选）　机动车载物的长、宽、高违反装载要求或者遗洒、飘散载运物的，处一百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_618dfc6ecd17_94 : Rule :=
  ⟨"机动车载物的长、宽、高违反装载要求或者遗洒、飘散载运物的", "处一百元罚款", .impose⟩
theorem rule_618dfc6ecd17_94 (e : Evidence) :
    inspectCase check_618dfc6ecd17_94 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_94.situation = .yes ∧ e.responseScope check_618dfc6ecd17_94.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_94.branch e = .yes ∧
    e.record check_618dfc6ecd17_94.branch check_618dfc6ecd17_94.response = .yes :=
  documented_iff check_618dfc6ecd17_94 e
example : tests check_618dfc6ecd17_94 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第一百零六条（节选）　公安机关交通管理部门及其交通警察违法采取行政强制措施和实施行政处罚，给当事人造成人身伤害、财产损失的，应当依法承担赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_618dfc6ecd17_106 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察违法采取行政强制措施和实施行政处罚，给当事人造成人身伤害、财产损失的", "应当依法承担赔偿责任", .compensate⟩
theorem rule_618dfc6ecd17_106 (e : Evidence) :
    inspectCase check_618dfc6ecd17_106 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_618dfc6ecd17_106.situation = .yes ∧ e.responseScope check_618dfc6ecd17_106.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_618dfc6ecd17_106.branch e = .yes ∧
    e.record check_618dfc6ecd17_106.branch check_618dfc6ecd17_106.response = .yes :=
  documented_iff check_618dfc6ecd17_106 e
example : tests check_618dfc6ecd17_106 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853e3d21374
原文节选
第二十六条（节选）　举行集会、游行、示威，违反本实施办法应当追究法律责任的，依照《中华人民共和国集会游行示威法》的相应条款处理。
明示条件分句·处理依据转引核对
-/
def check_406dceff1c4c_26 : Rule :=
  ⟨"举行集会、游行、示威，违反本实施办法应当追究法律责任的", "依照《中华人民共和国集会游行示威法》的相应条款处理", .refer⟩
theorem rule_406dceff1c4c_26 (e : Evidence) :
    inspectCase check_406dceff1c4c_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_406dceff1c4c_26.situation = .yes ∧ e.responseScope check_406dceff1c4c_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_406dceff1c4c_26.branch e = .yes ∧
    e.record check_406dceff1c4c_26.branch check_406dceff1c4c_26.response = .yes :=
  documented_iff check_406dceff1c4c_26 e
example : tests check_406dceff1c4c_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二十八条（节选）　因户外广告设施倒塌、脱落等事故，造成他人人身伤害或者财产损失的，由设施的使用者、所有者依法承担连带赔偿责任。
明示条件分句·赔偿和致损归属核对
-/
def check_c1007b3c4dc5_28 : Rule :=
  ⟨"因户外广告设施倒塌、脱落等事故，造成他人人身伤害或者财产损失的", "由设施的使用者、所有者依法承担连带赔偿责任", .compensate⟩
theorem rule_c1007b3c4dc5_28 (e : Evidence) :
    inspectCase check_c1007b3c4dc5_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c1007b3c4dc5_28.situation = .yes ∧ e.responseScope check_c1007b3c4dc5_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c1007b3c4dc5_28.branch e = .yes ∧
    e.record check_c1007b3c4dc5_28.branch check_c1007b3c4dc5_28.response = .yes :=
  documented_iff check_c1007b3c4dc5_28 e
example : tests check_c1007b3c4dc5_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第三十一条（节选）　技术贸易机构截留利润或者偷逃骗税的，由财政、审计或者税务机关根据有关法律、法规进行处罚。
明示条件分句·处罚条件及认定核对
-/
def check_36dcc2842532_31 : Rule :=
  ⟨"技术贸易机构截留利润或者偷逃骗税的", "由财政、审计或者税务机关根据有关法律、法规进行处罚", .impose⟩
theorem rule_36dcc2842532_31 (e : Evidence) :
    inspectCase check_36dcc2842532_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36dcc2842532_31.situation = .yes ∧ e.responseScope check_36dcc2842532_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36dcc2842532_31.branch e = .yes ∧
    e.record check_36dcc2842532_31.branch check_36dcc2842532_31.response = .yes :=
  documented_iff check_36dcc2842532_31 e
example : tests check_36dcc2842532_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第四十八条（节选）　县级以上人民政府及其文化和旅游、市场监督管理、交通运输、卫生健康、应急管理、生态环境、公安、住房和城乡建设、林业等部门的工作人员滥用职权、玩忽职守、徇私舞弊的，依法予以处分。
明示条件分句·处分对象及认定核对
-/
def check_eaf6eb99cbef_48 : Rule :=
  ⟨"县级以上人民政府及其文化和旅游、市场监督管理、交通运输、卫生健康、应急管理、生态环境、公安、住房和城乡建设、林业等部门的工作人员滥用职权、玩忽职守、徇私舞弊的", "依法予以处分", .discipline⟩
theorem rule_eaf6eb99cbef_48 (e : Evidence) :
    inspectCase check_eaf6eb99cbef_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eaf6eb99cbef_48.situation = .yes ∧ e.responseScope check_eaf6eb99cbef_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eaf6eb99cbef_48.branch e = .yes ∧
    e.record check_eaf6eb99cbef_48.branch check_eaf6eb99cbef_48.response = .yes :=
  documented_iff check_eaf6eb99cbef_48 e
example : tests check_eaf6eb99cbef_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1cee34ec10278
原文节选
第四十四条（节选）　违反本条例第十五条规定，违规占用无障碍停车位，经劝阻拒不驶离或者强行停车，扰乱停车场公共秩序的，由公安机关责令改正，依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_5a223fca4f85_44 : Rule :=
  ⟨"违反本条例第十五条规定，违规占用无障碍停车位，经劝阻拒不驶离或者强行停车，扰乱停车场公共秩序的", "由公安机关责令改正，依法予以处罚", .impose⟩
theorem rule_5a223fca4f85_44 (e : Evidence) :
    inspectCase check_5a223fca4f85_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5a223fca4f85_44.situation = .yes ∧ e.responseScope check_5a223fca4f85_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5a223fca4f85_44.branch e = .yes ∧
    e.record check_5a223fca4f85_44.branch check_5a223fca4f85_44.response = .yes :=
  documented_iff check_5a223fca4f85_44 e
example : tests check_5a223fca4f85_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第四十条（节选）　违反本条例规定，机动车在限制行驶区域、时段上路行驶的，由县级以上人民政府公安机关交通管理部门处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3ba297b75882_40 : Rule :=
  ⟨"违反本条例规定，机动车在限制行驶区域、时段上路行驶的", "由县级以上人民政府公安机关交通管理部门处二百元罚款", .impose⟩
theorem rule_3ba297b75882_40 (e : Evidence) :
    inspectCase check_3ba297b75882_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ba297b75882_40.situation = .yes ∧ e.responseScope check_3ba297b75882_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ba297b75882_40.branch e = .yes ∧
    e.record check_3ba297b75882_40.branch check_3ba297b75882_40.response = .yes :=
  documented_iff check_3ba297b75882_40 e
example : tests check_3ba297b75882_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第四十一条（节选）　违反本条例规定，机动车所有人或者驾驶人拒绝、阻挠县级以上生态环境主管部门对在用机动车污染物排放状况进行抽测的，由县级以上生态环境主管部门给予警告，并责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_3ba297b75882_41 : Rule :=
  ⟨"违反本条例规定，机动车所有人或者驾驶人拒绝、阻挠县级以上生态环境主管部门对在用机动车污染物排放状况进行抽测的", "由县级以上生态环境主管部门给予警告，并责令改正", .impose⟩
theorem rule_3ba297b75882_41 (e : Evidence) :
    inspectCase check_3ba297b75882_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3ba297b75882_41.situation = .yes ∧ e.responseScope check_3ba297b75882_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3ba297b75882_41.branch e = .yes ∧
    e.record check_3ba297b75882_41.branch check_3ba297b75882_41.response = .yes :=
  documented_iff check_3ba297b75882_41 e
example : tests check_3ba297b75882_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第四十八条（节选）　民办学校违反本条例规定，在组织学生参加意外伤害保险过程中，收取费用的，由教育行政部门或者劳动和社会保障行政部门责令退还所收费用，并可按其所收费用的一倍以上五倍以下处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_f367c1328ca0_48 : Rule :=
  ⟨"民办学校违反本条例规定，在组织学生参加意外伤害保险过程中，收取费用的", "由教育行政部门或者劳动和社会保障行政部门责令退还所收费用，并可按其所收费用的一倍以上五倍以下处以罚款", .impose⟩
theorem rule_f367c1328ca0_48 (e : Evidence) :
    inspectCase check_f367c1328ca0_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f367c1328ca0_48.situation = .yes ∧ e.responseScope check_f367c1328ca0_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f367c1328ca0_48.branch e = .yes ∧
    e.record check_f367c1328ca0_48.branch check_f367c1328ca0_48.response = .yes :=
  documented_iff check_f367c1328ca0_48 e
example : tests check_f367c1328ca0_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省污染源自动监测数据管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f2a513731ec
原文节选
第二十一条（节选）　违反本条例规定，生态环境监测机构未取得检验检测机构资质认定证书，或者超出检验检测机构资质认定能力范围开展生态环境监测活动，或者在生态环境监测活动中使用不合格计量器具的，由市场监督管理部门依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_323badb83ed1_21 : Rule :=
  ⟨"违反本条例规定，生态环境监测机构未取得检验检测机构资质认定证书，或者超出检验检测机构资质认定能力范围开展生态环境监测活动，或者在生态环境监测活动中使用不合格计量器具的", "由市场监督管理部门依法给予处罚", .impose⟩
theorem rule_323badb83ed1_21 (e : Evidence) :
    inspectCase check_323badb83ed1_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_323badb83ed1_21.situation = .yes ∧ e.responseScope check_323badb83ed1_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_323badb83ed1_21.branch e = .yes ∧
    e.record check_323badb83ed1_21.branch check_323badb83ed1_21.response = .yes :=
  documented_iff check_323badb83ed1_21 e
example : tests check_323badb83ed1_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第八十四条（节选）　违反本条例第四十三条第二款、第四十四条第一款规定的，处警告或者五百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_af7a4912421b_84 : Rule :=
  ⟨"违反本条例第四十三条第二款、第四十四条第一款规定的", "处警告或者五百元以下罚款", .impose⟩
theorem rule_af7a4912421b_84 (e : Evidence) :
    inspectCase check_af7a4912421b_84 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_af7a4912421b_84.situation = .yes ∧ e.responseScope check_af7a4912421b_84.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_af7a4912421b_84.branch e = .yes ∧
    e.record check_af7a4912421b_84.branch check_af7a4912421b_84.response = .yes :=
  documented_iff check_af7a4912421b_84 e
example : tests check_af7a4912421b_84 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四十五条（节选）　违反本条例规定，在湖泊管理范围和保护范围内新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他排放含磷、氮、重金属等严重污染水环境的生产项目的，由所在地市、县人民政府责令关闭。
明示条件分句·责令事项及前提核对
-/
def check_9fd83f97aa05_45 : Rule :=
  ⟨"违反本条例规定，在湖泊管理范围和保护范围内新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他排放含磷、氮、重金属等严重污染水环境的生产项目的", "由所在地市、县人民政府责令关闭", .rectify⟩
theorem rule_9fd83f97aa05_45 (e : Evidence) :
    inspectCase check_9fd83f97aa05_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fd83f97aa05_45.situation = .yes ∧ e.responseScope check_9fd83f97aa05_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fd83f97aa05_45.branch e = .yes ∧
    e.record check_9fd83f97aa05_45.branch check_9fd83f97aa05_45.response = .yes :=
  documented_iff check_9fd83f97aa05_45 e
example : tests check_9fd83f97aa05_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第二十条（节选）　拒绝、阻碍烟草专卖执法人员依法执行公务，或者对烟草专卖执法人员依法执行公务打击报复的，由公安机关依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_e30e448815a4_20 : Rule :=
  ⟨"拒绝、阻碍烟草专卖执法人员依法执行公务，或者对烟草专卖执法人员依法执行公务打击报复的", "由公安机关依法处罚", .impose⟩
theorem rule_e30e448815a4_20 (e : Evidence) :
    inspectCase check_e30e448815a4_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e30e448815a4_20.situation = .yes ∧ e.responseScope check_e30e448815a4_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e30e448815a4_20.branch e = .yes ∧
    e.record check_e30e448815a4_20.branch check_e30e448815a4_20.response = .yes :=
  documented_iff check_e30e448815a4_20 e
example : tests check_e30e448815a4_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第三十八条（节选）　财政部门应当依法对税务机关负责征收的本级预算收入情况实施监督，对违反法律、行政法规规定多征、提前征收、减征、免征、缓征或者退还预算收入的，责令改正。
明示条件分句·责令事项及前提核对
-/
def check_10edd4804f41_38 : Rule :=
  ⟨"财政部门应当依法对税务机关负责征收的本级预算收入情况实施监督，对违反法律、行政法规规定多征、提前征收、减征、免征、缓征或者退还预算收入的", "责令改正", .rectify⟩
theorem rule_10edd4804f41_38 (e : Evidence) :
    inspectCase check_10edd4804f41_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10edd4804f41_38.situation = .yes ∧ e.responseScope check_10edd4804f41_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10edd4804f41_38.branch e = .yes ∧
    e.record check_10edd4804f41_38.branch check_10edd4804f41_38.response = .yes :=
  documented_iff check_10edd4804f41_38 e
example : tests check_10edd4804f41_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第三十二条（节选）　利用统计调查危害国家安全、损害社会公共利益或者进行欺诈活动的，依法追究法律责任。
明示条件分句·追责前提及认定核对
-/
def check_a56f8a6a5c0d_32 : Rule :=
  ⟨"利用统计调查危害国家安全、损害社会公共利益或者进行欺诈活动的", "依法追究法律责任", .liability⟩
theorem rule_a56f8a6a5c0d_32 (e : Evidence) :
    inspectCase check_a56f8a6a5c0d_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a56f8a6a5c0d_32.situation = .yes ∧ e.responseScope check_a56f8a6a5c0d_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a56f8a6a5c0d_32.branch e = .yes ∧
    e.record check_a56f8a6a5c0d_32.branch check_a56f8a6a5c0d_32.response = .yes :=
  documented_iff check_a56f8a6a5c0d_32 e
example : tests check_a56f8a6a5c0d_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2f8ea4bc26ee
原文节选
第三十四条（节选）　利用虚假统计资料骗取荣誉称号、物质利益或者职务职级等晋升的，除对其编造虚假统计资料或者要求他人编造虚假统计资料的行为依法追究法律责任外，由作出决定的单位或者其上级单位、监察机关取消其荣誉称号，追缴获得的物质利益，撤销其晋升的职务职级等。
明示条件分句·追责前提及认定核对
-/
def check_a56f8a6a5c0d_34 : Rule :=
  ⟨"利用虚假统计资料骗取荣誉称号、物质利益或者职务职级等晋升的", "除对其编造虚假统计资料或者要求他人编造虚假统计资料的行为依法追究法律责任外，由作出决定的单位或者其上级单位、监察机关取消其荣誉称号，追缴获得的物质利益，撤销其晋升的职务职级等", .liability⟩
theorem rule_a56f8a6a5c0d_34 (e : Evidence) :
    inspectCase check_a56f8a6a5c0d_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a56f8a6a5c0d_34.situation = .yes ∧ e.responseScope check_a56f8a6a5c0d_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a56f8a6a5c0d_34.branch e = .yes ∧
    e.record check_a56f8a6a5c0d_34.branch check_a56f8a6a5c0d_34.response = .yes :=
  documented_iff check_a56f8a6a5c0d_34 e
example : tests check_a56f8a6a5c0d_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第七十四条（节选）　违反本条例规定，客运经营者、道路危险货物运输经营者未按照规定投保承运人责任险的，由县级以上道路运输管理机构责令限期投保；
明示条件分句·责令事项及前提核对
-/
def check_27675f8628bd_74 : Rule :=
  ⟨"违反本条例规定，客运经营者、道路危险货物运输经营者未按照规定投保承运人责任险的", "由县级以上道路运输管理机构责令限期投保", .rectify⟩
theorem rule_27675f8628bd_74 (e : Evidence) :
    inspectCase check_27675f8628bd_74 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_27675f8628bd_74.situation = .yes ∧ e.responseScope check_27675f8628bd_74.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_27675f8628bd_74.branch e = .yes ∧
    e.record check_27675f8628bd_74.branch check_27675f8628bd_74.response = .yes :=
  documented_iff check_27675f8628bd_74 e
example : tests check_27675f8628bd_74 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第三十四条（节选）　县级以上人民政府卫生主管部门、红十字会、遗体接受单位、有关医疗机构及其工作人员在遗体捐献过程中牟取经济利益，或者有其他玩忽职守、徇私舞弊、滥用职权行为的，对直接负责的主管人员和其他直接责任人员依法给予处分；
明示条件分句·处分对象及认定核对
-/
def check_81daaf1c6ef2_34 : Rule :=
  ⟨"县级以上人民政府卫生主管部门、红十字会、遗体接受单位、有关医疗机构及其工作人员在遗体捐献过程中牟取经济利益，或者有其他玩忽职守、徇私舞弊、滥用职权行为的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_81daaf1c6ef2_34 (e : Evidence) :
    inspectCase check_81daaf1c6ef2_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_81daaf1c6ef2_34.situation = .yes ∧ e.responseScope check_81daaf1c6ef2_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_81daaf1c6ef2_34.branch e = .yes ∧
    e.record check_81daaf1c6ef2_34.branch check_81daaf1c6ef2_34.response = .yes :=
  documented_iff check_81daaf1c6ef2_34 e
example : tests check_81daaf1c6ef2_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十九条（节选）　违反本条例规定，散布有关地震谣言，扰乱公共秩序，构成违反治安管理行为的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ee0c0e3e8790_49 : Rule :=
  ⟨"违反本条例规定，散布有关地震谣言，扰乱公共秩序，构成违反治安管理行为的", "由公安机关依法给予处罚", .impose⟩
theorem rule_ee0c0e3e8790_49 (e : Evidence) :
    inspectCase check_ee0c0e3e8790_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ee0c0e3e8790_49.situation = .yes ∧ e.responseScope check_ee0c0e3e8790_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ee0c0e3e8790_49.branch e = .yes ∧
    e.record check_ee0c0e3e8790_49.branch check_ee0c0e3e8790_49.response = .yes :=
  documented_iff check_ee0c0e3e8790_49 e
example : tests check_ee0c0e3e8790_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第三十五条（节选）　双方都有过错的，各自承担相应的违约责任。
明示条件分句·追责前提及认定核对
-/
def check_a9f5c93d8fb4_35 : Rule :=
  ⟨"双方都有过错的", "各自承担相应的违约责任", .liability⟩
theorem rule_a9f5c93d8fb4_35 (e : Evidence) :
    inspectCase check_a9f5c93d8fb4_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a9f5c93d8fb4_35.situation = .yes ∧ e.responseScope check_a9f5c93d8fb4_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a9f5c93d8fb4_35.branch e = .yes ∧
    e.record check_a9f5c93d8fb4_35.branch check_a9f5c93d8fb4_35.response = .yes :=
  documented_iff check_a9f5c93d8fb4_35 e
example : tests check_a9f5c93d8fb4_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
