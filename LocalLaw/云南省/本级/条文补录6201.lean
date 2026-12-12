import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第十四条（节选）　列入省人大常委会会议议程的任免案，在表决前，提名人要求撤回的，应当书面说明理由，
履行方式限定核对
-/
def check_07c036b9f43e_14 : Rule :=
  ⟨"列入省人大常委会会议议程的任免案，在表决前，提名人要求撤回的，应当", "说明理由", .written, none⟩
theorem rule_07c036b9f43e_14 (e : Evidence) :
    review check_07c036b9f43e_14 e = .met ↔ fulfilled check_07c036b9f43e_14 e :=
  met_iff check_07c036b9f43e_14 e
example : tests check_07c036b9f43e_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三十条（节选）　职工有权对企业工会及其工作人员提出批评和建议，有权要求上级工会对企业工会不履行职责的行为予以查处，上级工会应当及时派员查处，
履行时间限定核对
-/
def check_7f8c9d6542a0_30 : Rule :=
  ⟨"职工有权对企业工会及其工作人员提出批评和建议，有权要求上级工会对企业工会不履行职责的行为予以查处，上级工会应当", "派员查处", .timely, none⟩
theorem rule_7f8c9d6542a0_30 (e : Evidence) :
    review check_7f8c9d6542a0_30 e = .met ↔ fulfilled check_7f8c9d6542a0_30 e :=
  met_iff check_7f8c9d6542a0_30 e
example : tests check_7f8c9d6542a0_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十七条（节选）　从业人员或者退休人员死亡的，其亲属应当及时向用人单位和当地社会保险机构提供死亡证明，
履行时间限定核对
-/
def check_b22d08aeb300_17 : Rule :=
  ⟨"从业人员或者退休人员死亡的，其亲属应当", "向用人单位和当地社会保险机构提供死亡证明", .timely, none⟩
theorem rule_b22d08aeb300_17 (e : Evidence) :
    review check_b22d08aeb300_17 e = .met ↔ fulfilled check_b22d08aeb300_17 e :=
  met_iff check_b22d08aeb300_17 e
example : tests check_b22d08aeb300_17 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第十八条（节选）　公路路政管理机构发现公路用地范围外的绿化物、树木影响公路安全和畅通的，应当及时通知所有权人或者管理者进行处置。
履行时间限定核对
-/
def check_cf49fd4f3a54_18 : Rule :=
  ⟨"公路路政管理机构发现公路用地范围外的绿化物、树木影响公路安全和畅通的，应当", "通知所有权人或者管理者进行处置", .timely, none⟩
theorem rule_cf49fd4f3a54_18 (e : Evidence) :
    review check_cf49fd4f3a54_18 e = .met ↔ fulfilled check_cf49fd4f3a54_18 e :=
  met_iff check_cf49fd4f3a54_18 e
example : tests check_cf49fd4f3a54_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十九条（节选）　选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，应当及时调查，
履行时间限定核对
-/
def check_dbd3652ddcc7_69 : Rule :=
  ⟨"选举委员会发现有破坏选举的行为或者收到对破坏选举行为的举报，应当", "调查", .timely, none⟩
theorem rule_dbd3652ddcc7_69 (e : Evidence) :
    review check_dbd3652ddcc7_69 e = .met ↔ fulfilled check_dbd3652ddcc7_69 e :=
  met_iff check_dbd3652ddcc7_69 e
example : tests check_dbd3652ddcc7_69 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第九条（节选）　编制国土空间规划应当公开征求社会公众意见。
履行方式限定核对
-/
def check_05f6355fd45e_9 : Rule :=
  ⟨"编制国土空间规划应当", "征求社会公众意见", .publicly, none⟩
theorem rule_05f6355fd45e_9 (e : Evidence) :
    review check_05f6355fd45e_9 e = .met ↔ fulfilled check_05f6355fd45e_9 e :=
  met_iff check_05f6355fd45e_9 e
example : tests check_05f6355fd45e_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十条（节选）　国家机关录用、招用工作人员，企业、事业单位招用职工，在同等条件下，应当优先招收少数民族公民。
履行方式限定核对
-/
def check_68a1d5296313_10 : Rule :=
  ⟨"国家机关录用、招用工作人员，企业、事业单位招用职工，在同等条件下，应当", "招收少数民族公民", .priority, none⟩
theorem rule_68a1d5296313_10 (e : Evidence) :
    review check_68a1d5296313_10 e = .met ↔ fulfilled check_68a1d5296313_10 e :=
  met_iff check_68a1d5296313_10 e
example : tests check_68a1d5296313_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十九条（节选）　县级以上的各级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当及时向本级人民代表大会代表通报工作情况，
履行时间限定核对
-/
def check_45c62a798ac7_39 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会，乡、民族乡、镇的人民代表大会主席团，各级人民政府及其所属各部门、监察委员会、人民法院、人民检察院，应当", "向本级人民代表大会代表通报工作情况", .timely, none⟩
theorem rule_45c62a798ac7_39 (e : Evidence) :
    review check_45c62a798ac7_39 e = .met ↔ fulfilled check_45c62a798ac7_39 e :=
  met_iff check_45c62a798ac7_39 e
example : tests check_45c62a798ac7_39 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十二条（节选）　归侨、侨眷有权继承或者接受境外亲友的遗产、遗赠、赠与，有权处分其在境外的财产，有关部门应当及时为其办理手续。
履行时间限定核对
-/
def check_e50a3e8d0d6a_22 : Rule :=
  ⟨"归侨、侨眷有权继承或者接受境外亲友的遗产、遗赠、赠与，有权处分其在境外的财产，有关部门应当", "为其办理手续", .timely, none⟩
theorem rule_e50a3e8d0d6a_22 (e : Evidence) :
    review check_e50a3e8d0d6a_22 e = .met ↔ fulfilled check_e50a3e8d0d6a_22 e :=
  met_iff check_e50a3e8d0d6a_22 e
example : tests check_e50a3e8d0d6a_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第三十一条（节选）　村民有权向乡级人民政府或者县级人民政府及其主管部门反映村务公开的问题，人民政府或者主管部门应当及时调查核实，
履行时间限定核对
-/
def check_338b9f9fd12f_31 : Rule :=
  ⟨"村民有权向乡级人民政府或者县级人民政府及其主管部门反映村务公开的问题，人民政府或者主管部门应当", "调查核实", .timely, none⟩
theorem rule_338b9f9fd12f_31 (e : Evidence) :
    review check_338b9f9fd12f_31 e = .met ↔ fulfilled check_338b9f9fd12f_31 e :=
  met_iff check_338b9f9fd12f_31 e
example : tests check_338b9f9fd12f_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第十三条（节选）　上级人民政府及其有关行政部门和金融机构安排的专项贷款和扶贫贷款应当优先扶持民族自治地方；
履行方式限定核对
-/
def check_f6470282491c_13 : Rule :=
  ⟨"上级人民政府及其有关行政部门和金融机构安排的专项贷款和扶贫贷款应当", "扶持民族自治地方", .priority, none⟩
theorem rule_f6470282491c_13 (e : Evidence) :
    review check_f6470282491c_13 e = .met ↔ fulfilled check_f6470282491c_13 e :=
  met_iff check_f6470282491c_13 e
example : tests check_f6470282491c_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十三条（节选）　村（居）民委员会协助乡（镇）人民政府、街道办事处全面排查，定期走访，掌握辖区内留守未成年人和困境未成年人的家庭、监护和就学情况等基本信息，发现情况发生变化的，应当及时向乡（镇）人民政府、街道办事处报告。
履行时间限定核对
-/
def check_d0a85bb772f3_33 : Rule :=
  ⟨"村（居）民委员会协助乡（镇）人民政府、街道办事处全面排查，定期走访，掌握辖区内留守未成年人和困境未成年人的家庭、监护和就学情况等基本信息，发现情况发生变化的，应当", "向乡（镇）人民政府、街道办事处报告", .timely, none⟩
theorem rule_d0a85bb772f3_33 (e : Evidence) :
    review check_d0a85bb772f3_33 e = .met ↔ fulfilled check_d0a85bb772f3_33 e :=
  met_iff check_d0a85bb772f3_33 e
example : tests check_d0a85bb772f3_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十二条（节选）　公民、法人和其他组织在保护区内依法开展经营活动，应当优先聘用当地居民。
履行方式限定核对
-/
def check_073a43434952_12 : Rule :=
  ⟨"公民、法人和其他组织在保护区内依法开展经营活动，应当", "聘用当地居民", .priority, none⟩
theorem rule_073a43434952_12 (e : Evidence) :
    review check_073a43434952_12 e = .met ↔ fulfilled check_073a43434952_12 e :=
  met_iff check_073a43434952_12 e
example : tests check_073a43434952_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五十四条（节选）　任何单位和个人对档案违法行为，有权向档案主管部门和有关机关举报，档案主管部门或者有关机关应当及时依法处理，
履行时间限定核对
-/
def check_771023c484ae_54 : Rule :=
  ⟨"任何单位和个人对档案违法行为，有权向档案主管部门和有关机关举报，档案主管部门或者有关机关应当", "依法处理", .timely, none⟩
theorem rule_771023c484ae_54 (e : Evidence) :
    review check_771023c484ae_54 e = .met ↔ fulfilled check_771023c484ae_54 e :=
  met_iff check_771023c484ae_54 e
example : tests check_771023c484ae_54 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第三十二条（节选）　对进入机场围界内的牲畜，机场管理机构应当及时驱逐、猎捕，
履行时间限定核对
-/
def check_bbc689f75d0d_32 : Rule :=
  ⟨"对进入机场围界内的牲畜，机场管理机构应当", "驱逐、猎捕", .timely, none⟩
theorem rule_bbc689f75d0d_32 (e : Evidence) :
    review check_bbc689f75d0d_32 e = .met ↔ fulfilled check_bbc689f75d0d_32 e :=
  met_iff check_bbc689f75d0d_32 e
example : tests check_bbc689f75d0d_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第九条（节选）　小型水利工程的所有权、使用权变更登记后，水利工程管理单位应当及时报有管辖权的水行政主管部门备案。
履行时间限定核对
-/
def check_9b95c1a0a03f_9 : Rule :=
  ⟨"小型水利工程的所有权、使用权变更登记后，水利工程管理单位应当", "报有管辖权的水行政主管部门备案", .timely, none⟩
theorem rule_9b95c1a0a03f_9 (e : Evidence) :
    review check_9b95c1a0a03f_9 e = .met ↔ fulfilled check_9b95c1a0a03f_9 e :=
  met_iff check_9b95c1a0a03f_9 e
example : tests check_9b95c1a0a03f_9 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十一条（节选）　县级以上人民政府在核发国家所有水域、滩涂的养殖证时，应当优先安排当地的渔业生产者，
履行方式限定核对
-/
def check_2d2efe5c1d31_11 : Rule :=
  ⟨"县级以上人民政府在核发国家所有水域、滩涂的养殖证时，应当", "安排当地的渔业生产者", .priority, none⟩
theorem rule_2d2efe5c1d31_11 (e : Evidence) :
    review check_2d2efe5c1d31_11 e = .met ↔ fulfilled check_2d2efe5c1d31_11 e :=
  met_iff check_2d2efe5c1d31_11 e
example : tests check_2d2efe5c1d31_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第三十条（节选）　对已退化或者遭到破坏的具有代表性和重要经济、社会价值以及本省特有的生态系统，县级以上人民政府应当优先制定修复方案，
履行方式限定核对
-/
def check_79a220f59bf1_30 : Rule :=
  ⟨"对已退化或者遭到破坏的具有代表性和重要经济、社会价值以及本省特有的生态系统，县级以上人民政府应当", "制定修复方案", .priority, none⟩
theorem rule_79a220f59bf1_30 (e : Evidence) :
    review check_79a220f59bf1_30 e = .met ↔ fulfilled check_79a220f59bf1_30 e :=
  met_iff check_79a220f59bf1_30 e
example : tests check_79a220f59bf1_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第三条（节选）　赤水河流域经济社会发展，应当主动服务和融入长江经济带发展战略，
履行方式限定核对
-/
def check_b8ffb56a6d1d_3 : Rule :=
  ⟨"赤水河流域经济社会发展，应当", "服务和融入长江经济带发展战略", .proactive, none⟩
theorem rule_b8ffb56a6d1d_3 (e : Evidence) :
    review check_b8ffb56a6d1d_3 e = .met ↔ fulfilled check_b8ffb56a6d1d_3 e :=
  met_iff check_b8ffb56a6d1d_3 e
example : tests check_b8ffb56a6d1d_3 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第十五条（节选）　城镇街道、农村自然村标准地名和门牌号码发生变更的，有关部门应当及时公布，
履行时间限定核对
-/
def check_5332dcce0624_15 : Rule :=
  ⟨"城镇街道、农村自然村标准地名和门牌号码发生变更的，有关部门应当", "公布", .timely, none⟩
theorem rule_5332dcce0624_15 (e : Evidence) :
    review check_5332dcce0624_15 e = .met ↔ fulfilled check_5332dcce0624_15 e :=
  met_iff check_5332dcce0624_15 e
example : tests check_5332dcce0624_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
