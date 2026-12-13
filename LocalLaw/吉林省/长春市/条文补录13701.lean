import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第二十三条（节选）　违反本条例规定，未经市水行政主管部门审查同意，在伊通河城区段管理范围内新建、改建、扩建各类工程和建筑物、构筑物及设施的，责令其停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令其限期拆除违法建筑物、构筑物及设施；逾期不拆除的，强行拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
责令事项及前提核对
-/
def check_e9fe6c53d35b_23 : Rule :=
  ⟨"违反本条例规定，未经市水行政主管部门审查同意，在伊通河城区段管理范围内新建、改建、扩建各类工程和建筑物、构筑物及设施的", "责令其停止违法行为，限期补办有关手续", .rectify⟩
theorem rule_e9fe6c53d35b_23 (e : Evidence) :
    inspectCase check_e9fe6c53d35b_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9fe6c53d35b_23.situation = .yes ∧ e.responseScope check_e9fe6c53d35b_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9fe6c53d35b_23.branch e = .yes ∧
    e.record check_e9fe6c53d35b_23.branch check_e9fe6c53d35b_23.response = .yes :=
  documented_iff check_e9fe6c53d35b_23 e
example : tests check_e9fe6c53d35b_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第二十七条（节选）　违反本条例规定，侵占或者毁坏水利、市政、园林、公用、环保、安全等公共设施的，依据有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_e9fe6c53d35b_27 : Rule :=
  ⟨"违反本条例规定，侵占或者毁坏水利、市政、园林、公用、环保、安全等公共设施的", "依据有关法律、法规的规定予以处罚", .refer⟩
theorem rule_e9fe6c53d35b_27 (e : Evidence) :
    inspectCase check_e9fe6c53d35b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e9fe6c53d35b_27.situation = .yes ∧ e.responseScope check_e9fe6c53d35b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e9fe6c53d35b_27.branch e = .yes ∧
    e.record check_e9fe6c53d35b_27.branch check_e9fe6c53d35b_27.response = .yes :=
  documented_iff check_e9fe6c53d35b_27 e
example : tests check_e9fe6c53d35b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长春市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814b7a25557
原文节选
第三十二条（节选）　利用职权干预农业技术推广工作，造成经济损失的，由责任者赔偿经济损失，并由其上级主管部门给予行政处分。
赔偿和致损归属核对
-/
def check_f2cfa542b52f_32 : Rule :=
  ⟨"利用职权干预农业技术推广工作，造成经济损失的", "由责任者赔偿经济损失，并由其上级主管部门给予行政处分", .compensate⟩
theorem rule_f2cfa542b52f_32 (e : Evidence) :
    inspectCase check_f2cfa542b52f_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f2cfa542b52f_32.situation = .yes ∧ e.responseScope check_f2cfa542b52f_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f2cfa542b52f_32.branch e = .yes ∧
    e.record check_f2cfa542b52f_32.branch check_f2cfa542b52f_32.response = .yes :=
  documented_iff check_f2cfa542b52f_32 e
example : tests check_f2cfa542b52f_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第四十六条（节选）　街道办事处查处违反本条例规定的行为，可以依照国家、省和市有关规定，开展综合执法工作，按照有关法律规定相对集中行使行政处罚权。
处罚条件及认定核对
-/
def check_b66879de6dcf_46 : Rule :=
  ⟨"街道办事处查处违反本条例规定的行为", "可以依照国家、省和市有关规定，开展综合执法工作，按照有关法律规定相对集中行使行政处罚权", .impose⟩
theorem rule_b66879de6dcf_46 (e : Evidence) :
    inspectCase check_b66879de6dcf_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b66879de6dcf_46.situation = .yes ∧ e.responseScope check_b66879de6dcf_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b66879de6dcf_46.branch e = .yes ∧
    e.record check_b66879de6dcf_46.branch check_b66879de6dcf_46.response = .yes :=
  documented_iff check_b66879de6dcf_46 e
example : tests check_b66879de6dcf_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第二十一条（节选）　违反本条例规定，国家机关、事业单位、国有企业、人民团体及其工作人员违反公务活动用餐管理规定，在公务接待、会议、培训、出差活动中造成餐饮浪费的，依法追究单位及相关责任人员责任。
追责前提及认定核对
-/
def check_30883d445a01_21 : Rule :=
  ⟨"违反本条例规定，国家机关、事业单位、国有企业、人民团体及其工作人员违反公务活动用餐管理规定，在公务接待、会议、培训、出差活动中造成餐饮浪费的", "依法追究单位及相关责任人员责任", .liability⟩
theorem rule_30883d445a01_21 (e : Evidence) :
    inspectCase check_30883d445a01_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_30883d445a01_21.situation = .yes ∧ e.responseScope check_30883d445a01_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_30883d445a01_21.branch e = .yes ∧
    e.record check_30883d445a01_21.branch check_30883d445a01_21.response = .yes :=
  documented_iff check_30883d445a01_21 e
example : tests check_30883d445a01_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第三十条（节选）　逾期不恢复的，依法承担相应的赔偿责任。
追责前提及认定核对
-/
def check_9a81fb0719e0_30 : Rule :=
  ⟨"逾期不恢复的", "依法承担相应的赔偿责任", .liability⟩
theorem rule_9a81fb0719e0_30 (e : Evidence) :
    inspectCase check_9a81fb0719e0_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a81fb0719e0_30.situation = .yes ∧ e.responseScope check_9a81fb0719e0_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a81fb0719e0_30.branch e = .yes ∧
    e.record check_9a81fb0719e0_30.branch check_9a81fb0719e0_30.response = .yes :=
  documented_iff check_9a81fb0719e0_30 e
example : tests check_9a81fb0719e0_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b6059f7e3c
原文节选
第三十三条（节选）　市住房保障和房屋管理主管部门工作人员在房地产开发经营监督管理工作中玩忽职守、徇私舞弊、滥用职权，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予处分。
追责前提及认定核对
-/
def check_f1305c0c50b3_33 : Rule :=
  ⟨"市住房保障和房屋管理主管部门工作人员在房地产开发经营监督管理工作中玩忽职守、徇私舞弊、滥用职权，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_f1305c0c50b3_33 (e : Evidence) :
    inspectCase check_f1305c0c50b3_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f1305c0c50b3_33.situation = .yes ∧ e.responseScope check_f1305c0c50b3_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f1305c0c50b3_33.branch e = .yes ∧
    e.record check_f1305c0c50b3_33.branch check_f1305c0c50b3_33.response = .yes :=
  documented_iff check_f1305c0c50b3_33 e
example : tests check_f1305c0c50b3_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第四十八条（节选）　对违反本条例关于市政设施、市容环境卫生、园林绿化、道路交通等方面规定的违法行为，由城市管理有关部门依据《长春市市政设施管理条例》《长春市市容和环境卫生管理条例》《长春市公园条例》《长春市城市绿化条例》《长春市道路交通安全管理条例》等法规予以处罚。
处罚条件及认定核对
-/
def check_0b4d06f02c98_48 : Rule :=
  ⟨"对违反本条例关于市政设施、市容环境卫生、园林绿化、道路交通等方面规定的违法行为", "由城市管理有关部门依据《长春市市政设施管理条例》《长春市市容和环境卫生管理条例》《长春市公园条例》《长春市城市绿化条例》《长春市道路交通安全管理条例》等法规予以处罚", .impose⟩
theorem rule_0b4d06f02c98_48 (e : Evidence) :
    inspectCase check_0b4d06f02c98_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0b4d06f02c98_48.situation = .yes ∧ e.responseScope check_0b4d06f02c98_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0b4d06f02c98_48.branch e = .yes ∧
    e.record check_0b4d06f02c98_48.branch check_0b4d06f02c98_48.response = .yes :=
  documented_iff check_0b4d06f02c98_48 e
example : tests check_0b4d06f02c98_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第三十九条（节选）　违反本条例第二十六条第一款规定，未经批准擅自占用绿地的，由市园林绿化主管部门责令限期退还，恢复原状；情节严重的，由城市管理行政执法部门处造成损失金额三至五倍的罚款。
责令事项及前提核对
-/
def check_6bf7c35e6774_39 : Rule :=
  ⟨"违反本条例第二十六条第一款规定，未经批准擅自占用绿地的", "由市园林绿化主管部门责令限期退还，恢复原状", .rectify⟩
theorem rule_6bf7c35e6774_39 (e : Evidence) :
    inspectCase check_6bf7c35e6774_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bf7c35e6774_39.situation = .yes ∧ e.responseScope check_6bf7c35e6774_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bf7c35e6774_39.branch e = .yes ∧
    e.record check_6bf7c35e6774_39.branch check_6bf7c35e6774_39.response = .yes :=
  documented_iff check_6bf7c35e6774_39 e
example : tests check_6bf7c35e6774_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b4f575503d1
原文节选
第四十三条（节选）　违反本条例第三十一条第一款、第三十二条第一款规定的，由市园林绿化主管部门对符合条件的责令补办手续，并由城市管理行政执法部门按砍伐或者移植树木总价格的二倍处以罚款；对不符合条件的，按砍伐或者移植树木总价格的十倍处以罚款。
责令事项及前提核对
-/
def check_6bf7c35e6774_43 : Rule :=
  ⟨"违反本条例第三十一条第一款、第三十二条第一款规定的", "由市园林绿化主管部门对符合条件的责令补办手续，并由城市管理行政执法部门按砍伐或者移植树木总价格的二倍处以罚款", .rectify⟩
theorem rule_6bf7c35e6774_43 (e : Evidence) :
    inspectCase check_6bf7c35e6774_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6bf7c35e6774_43.situation = .yes ∧ e.responseScope check_6bf7c35e6774_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6bf7c35e6774_43.branch e = .yes ∧
    e.record check_6bf7c35e6774_43.branch check_6bf7c35e6774_43.response = .yes :=
  documented_iff check_6bf7c35e6774_43 e
example : tests check_6bf7c35e6774_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第六十三条（节选）　违反本条例规定，出租汽车从事道路旅客班线运输经营，或者网约车平台公司为从事道路旅客班线运输经营的车辆提供信息服务的，由交通运输主管部门按照有关法律、法规予以处罚。
处罚条件及认定核对
-/
def check_b03e8c085231_63 : Rule :=
  ⟨"违反本条例规定，出租汽车从事道路旅客班线运输经营，或者网约车平台公司为从事道路旅客班线运输经营的车辆提供信息服务的", "由交通运输主管部门按照有关法律、法规予以处罚", .impose⟩
theorem rule_b03e8c085231_63 (e : Evidence) :
    inspectCase check_b03e8c085231_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b03e8c085231_63.situation = .yes ∧ e.responseScope check_b03e8c085231_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b03e8c085231_63.branch e = .yes ∧
    e.record check_b03e8c085231_63.branch check_b03e8c085231_63.response = .yes :=
  documented_iff check_b03e8c085231_63 e
example : tests check_b03e8c085231_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第三十六条（节选）　向永久基本农田提供不符合国家有关标准的肥料或者城市垃圾、污泥、污水，造成永久基本农田污染和环境污染的，由县级以上人民政府农业、蔬菜、环境保护等行政主管部门责令其限期治理，赔偿经济损失，按有关法律法规的规定给予罚款。
责令事项及前提核对
-/
def check_ed6aa9107147_36 : Rule :=
  ⟨"向永久基本农田提供不符合国家有关标准的肥料或者城市垃圾、污泥、污水，造成永久基本农田污染和环境污染的", "由县级以上人民政府农业、蔬菜、环境保护等行政主管部门责令其限期治理，赔偿经济损失，按有关法律法规的规定给予罚款", .rectify⟩
theorem rule_ed6aa9107147_36 (e : Evidence) :
    inspectCase check_ed6aa9107147_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ed6aa9107147_36.situation = .yes ∧ e.responseScope check_ed6aa9107147_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ed6aa9107147_36.branch e = .yes ∧
    e.record check_ed6aa9107147_36.branch check_ed6aa9107147_36.response = .yes :=
  documented_iff check_ed6aa9107147_36 e
example : tests check_ed6aa9107147_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第三十条（节选）　国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的，依照法律、法规和国家有关规定追究责任。
处理依据转引核对
-/
def check_8538a111b5d9_30 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，不履行法定职责或者滥用职权、玩忽职守、徇私舞弊的", "依照法律、法规和国家有关规定追究责任", .refer⟩
theorem rule_8538a111b5d9_30 (e : Evidence) :
    inspectCase check_8538a111b5d9_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8538a111b5d9_30.situation = .yes ∧ e.responseScope check_8538a111b5d9_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8538a111b5d9_30.branch e = .yes ∧
    e.record check_8538a111b5d9_30.branch check_8538a111b5d9_30.response = .yes :=
  documented_iff check_8538a111b5d9_30 e
example : tests check_8538a111b5d9_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第三十七条（节选）　市邮政管理部门工作人员滥用职权、玩忽职守、徇私舞弊的，依法追究责任。
追责前提及认定核对
-/
def check_ecc38452e79c_37 : Rule :=
  ⟨"市邮政管理部门工作人员滥用职权、玩忽职守、徇私舞弊的", "依法追究责任", .liability⟩
theorem rule_ecc38452e79c_37 (e : Evidence) :
    inspectCase check_ecc38452e79c_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ecc38452e79c_37.situation = .yes ∧ e.responseScope check_ecc38452e79c_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ecc38452e79c_37.branch e = .yes ∧
    e.record check_ecc38452e79c_37.branch check_ecc38452e79c_37.response = .yes :=
  documented_iff check_ecc38452e79c_37 e
example : tests check_ecc38452e79c_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第五十二条（节选）　高新区内企业及其他市场主体违反本条例第十八条第一款规定的，依照《中华人民共和国反不正当竞争法》等法律、法规给予处罚。
处理依据转引核对
-/
def check_4604e8b75234_52 : Rule :=
  ⟨"高新区内企业及其他市场主体违反本条例第十八条第一款规定的", "依照《中华人民共和国反不正当竞争法》等法律、法规给予处罚", .refer⟩
theorem rule_4604e8b75234_52 (e : Evidence) :
    inspectCase check_4604e8b75234_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4604e8b75234_52.situation = .yes ∧ e.responseScope check_4604e8b75234_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4604e8b75234_52.branch e = .yes ∧
    e.record check_4604e8b75234_52.branch check_4604e8b75234_52.response = .yes :=
  documented_iff check_4604e8b75234_52 e
example : tests check_4604e8b75234_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
