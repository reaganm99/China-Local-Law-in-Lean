import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第二十六条（节选）　逾期不办理的，处一万元至五万元的罚款；（二）违反第十一条、第十三条第二款规定，单位不办理住房公积金变更登记、住房公积金年度缴存调整手续的，责令限期办理；（三）违反第二十四条、第二十五条规定，单位或职工利用虚假证明材料，采取欺骗手段，提取住房公积金及骗取住房公积金贷款的，追回提取款项及所贷款项本息。
处罚条件及认定核对
-/
def check_47b0e6591889_26 : Rule :=
  ⟨"逾期不办理的", "处一万元至五万元的罚款", .impose⟩
theorem rule_47b0e6591889_26 (e : Evidence) :
    inspectCase check_47b0e6591889_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_47b0e6591889_26.situation = .yes ∧ e.responseScope check_47b0e6591889_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_47b0e6591889_26.branch e = .yes ∧
    e.record check_47b0e6591889_26.branch check_47b0e6591889_26.response = .yes :=
  documented_iff check_47b0e6591889_26 e
example : tests check_47b0e6591889_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6
原文节选
第二十一条（节选）　城市园林绿化管理人员滥用职权、徇私舞弊、玩忽职守的，由其所在单位或者上级主管部门给予行政处分。
处分对象及认定核对
-/
def check_64316005f936_21 : Rule :=
  ⟨"城市园林绿化管理人员滥用职权、徇私舞弊、玩忽职守的", "由其所在单位或者上级主管部门给予行政处分", .discipline⟩
theorem rule_64316005f936_21 (e : Evidence) :
    inspectCase check_64316005f936_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64316005f936_21.situation = .yes ∧ e.responseScope check_64316005f936_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64316005f936_21.branch e = .yes ∧
    e.record check_64316005f936_21.branch check_64316005f936_21.response = .yes :=
  documented_iff check_64316005f936_21 e
example : tests check_64316005f936_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第四十三条（节选）　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处以单位罚款数额5%至10%的罚款。
处罚条件及认定核对
-/
def check_2b4bde82e44b_43 : Rule :=
  ⟨"依照本条例规定，给予单位罚款处罚的", "对单位直接负责的主管人员和其他直接责任人员处以单位罚款数额5%至10%的罚款", .impose⟩
theorem rule_2b4bde82e44b_43 (e : Evidence) :
    inspectCase check_2b4bde82e44b_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2b4bde82e44b_43.situation = .yes ∧ e.responseScope check_2b4bde82e44b_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2b4bde82e44b_43.branch e = .yes ∧
    e.record check_2b4bde82e44b_43.branch check_2b4bde82e44b_43.response = .yes :=
  documented_iff check_2b4bde82e44b_43 e
example : tests check_2b4bde82e44b_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五十五条（节选）　违反本条例规定，拒不办理土地登记或者变更登记手续的，由县级以上府自然资源主管部门责令限期办理。
责令事项及前提核对
-/
def check_a7efacf4f037_55 : Rule :=
  ⟨"违反本条例规定，拒不办理土地登记或者变更登记手续的", "由县级以上府自然资源主管部门责令限期办理", .rectify⟩
theorem rule_a7efacf4f037_55 (e : Evidence) :
    inspectCase check_a7efacf4f037_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a7efacf4f037_55.situation = .yes ∧ e.responseScope check_a7efacf4f037_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a7efacf4f037_55.branch e = .yes ∧
    e.record check_a7efacf4f037_55.branch check_a7efacf4f037_55.response = .yes :=
  documented_iff check_a7efacf4f037_55 e
example : tests check_a7efacf4f037_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第六十二条（节选）　市政公用设施管理人员，滥用职权、玩忽职守、徇私舞弊的，依法给予行政处分；涉嫌犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_0ecadfda04d0_62 : Rule :=
  ⟨"市政公用设施管理人员，滥用职权、玩忽职守、徇私舞弊的", "依法给予行政处分", .discipline⟩
theorem rule_0ecadfda04d0_62 (e : Evidence) :
    inspectCase check_0ecadfda04d0_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ecadfda04d0_62.situation = .yes ∧ e.responseScope check_0ecadfda04d0_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ecadfda04d0_62.branch e = .yes ∧
    e.record check_0ecadfda04d0_62.branch check_0ecadfda04d0_62.response = .yes :=
  documented_iff check_0ecadfda04d0_62 e
example : tests check_0ecadfda04d0_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五十条（节选）　涂改房屋权属证书、以非法手段取得房屋权属登记的，由登记机关注销其房屋权属证书，并可处以1000元至3000元的罚款；造成他人损失的，依法承担赔偿责任。
处罚条件及认定核对
-/
def check_eb81c31c59b4_50 : Rule :=
  ⟨"涂改房屋权属证书、以非法手段取得房屋权属登记的", "由登记机关注销其房屋权属证书，并可处以1000元至3000元的罚款", .impose⟩
theorem rule_eb81c31c59b4_50 (e : Evidence) :
    inspectCase check_eb81c31c59b4_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb81c31c59b4_50.situation = .yes ∧ e.responseScope check_eb81c31c59b4_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb81c31c59b4_50.branch e = .yes ∧
    e.record check_eb81c31c59b4_50.branch check_eb81c31c59b4_50.response = .yes :=
  documented_iff check_eb81c31c59b4_50 e
example : tests check_eb81c31c59b4_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第五十一条（节选）　登记机关以外的其他机构，擅自受理房屋权属登记或者擅自制作、颁发房屋权属证书的，其登记和证书无效，由登记机关没收其房屋权属证书和违法所得，并可处以5000元至10000元的罚款；由有关部门对直接责任人和单位负责人给予行政处分；造成他人损失的，依法承担赔偿责任。
处罚条件及认定核对
-/
def check_eb81c31c59b4_51 : Rule :=
  ⟨"登记机关以外的其他机构，擅自受理房屋权属登记或者擅自制作、颁发房屋权属证书的", "其登记和证书无效，由登记机关没收其房屋权属证书和违法所得，并可处以5000元至10000元的罚款", .impose⟩
theorem rule_eb81c31c59b4_51 (e : Evidence) :
    inspectCase check_eb81c31c59b4_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb81c31c59b4_51.situation = .yes ∧ e.responseScope check_eb81c31c59b4_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb81c31c59b4_51.branch e = .yes ∧
    e.record check_eb81c31c59b4_51.branch check_eb81c31c59b4_51.response = .yes :=
  documented_iff check_eb81c31c59b4_51 e
example : tests check_eb81c31c59b4_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第十条（节选）　祭祀活动违反其他法律法规规定的，由有关执法部门按照相关规定处罚；涉嫌犯罪的，移交司法机关依法处理。
处罚条件及认定核对
-/
def check_2c90b9e5672d_10 : Rule :=
  ⟨"祭祀活动违反其他法律法规规定的", "由有关执法部门按照相关规定处罚", .impose⟩
theorem rule_2c90b9e5672d_10 (e : Evidence) :
    inspectCase check_2c90b9e5672d_10 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2c90b9e5672d_10.situation = .yes ∧ e.responseScope check_2c90b9e5672d_10.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2c90b9e5672d_10.branch e = .yes ∧
    e.record check_2c90b9e5672d_10.branch check_2c90b9e5672d_10.response = .yes :=
  documented_iff check_2c90b9e5672d_10 e
example : tests check_2c90b9e5672d_10 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第十八条（节选）　违反本条例规定的不文明行为，由相关执法部门依照有关法律、法规的规定予以处罚。
处罚条件及认定核对
-/
def check_043e2d3e4340_18 : Rule :=
  ⟨"违反本条例规定的不文明行为", "由相关执法部门依照有关法律、法规的规定予以处罚", .impose⟩
theorem rule_043e2d3e4340_18 (e : Evidence) :
    inspectCase check_043e2d3e4340_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_043e2d3e4340_18.situation = .yes ∧ e.responseScope check_043e2d3e4340_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_043e2d3e4340_18.branch e = .yes ∧
    e.record check_043e2d3e4340_18.branch check_043e2d3e4340_18.response = .yes :=
  documented_iff check_043e2d3e4340_18 e
example : tests check_043e2d3e4340_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第五十九条（节选）　（二）违反第三十五条规定，旅行社强迫或者变相强迫旅游者参加额外付费项目的，责令限期改正；有违法所得的，没收违法所得；逾期不改正的，责令停业整顿15天至30天，可以并处5000元以上20000元以下的罚款；情节严重的，建议有关管理部门吊销其《旅行社业务经营许可证》。
责令事项及前提核对
-/
def check_ef06595ad1cd_59 : Rule :=
  ⟨"（二）违反第三十五条规定，旅行社强迫或者变相强迫旅游者参加额外付费项目的", "责令限期改正", .rectify⟩
theorem rule_ef06595ad1cd_59 (e : Evidence) :
    inspectCase check_ef06595ad1cd_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef06595ad1cd_59.situation = .yes ∧ e.responseScope check_ef06595ad1cd_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef06595ad1cd_59.branch e = .yes ∧
    e.record check_ef06595ad1cd_59.branch check_ef06595ad1cd_59.response = .yes :=
  documented_iff check_ef06595ad1cd_59 e
example : tests check_ef06595ad1cd_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第三十条（节选）　违反第二十二条第一款第六项、第七项规定，未按照规定的时间移交档案的，由城乡建设等行政主管部门按照有关法律、法规规定予以处罚。
处罚条件及认定核对
-/
def check_b19f1ba95a1e_30 : Rule :=
  ⟨"违反第二十二条第一款第六项、第七项规定，未按照规定的时间移交档案的", "由城乡建设等行政主管部门按照有关法律、法规规定予以处罚", .impose⟩
theorem rule_b19f1ba95a1e_30 (e : Evidence) :
    inspectCase check_b19f1ba95a1e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b19f1ba95a1e_30.situation = .yes ∧ e.responseScope check_b19f1ba95a1e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b19f1ba95a1e_30.branch e = .yes ∧
    e.record check_b19f1ba95a1e_30.branch check_b19f1ba95a1e_30.response = .yes :=
  documented_iff check_b19f1ba95a1e_30 e
example : tests check_b19f1ba95a1e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第三十七条（节选）　爱国卫生工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予行政处分；给行政管理相对人造成经济损失的，依法承担赔偿责任；涉嫌犯罪的，移送司法机关依法处理。
处分对象及认定核对
-/
def check_331f7a43daa4_37 : Rule :=
  ⟨"爱国卫生工作人员滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "依法给予行政处分", .discipline⟩
theorem rule_331f7a43daa4_37 (e : Evidence) :
    inspectCase check_331f7a43daa4_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_331f7a43daa4_37.situation = .yes ∧ e.responseScope check_331f7a43daa4_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_331f7a43daa4_37.branch e = .yes ∧
    e.record check_331f7a43daa4_37.branch check_331f7a43daa4_37.response = .yes :=
  documented_iff check_331f7a43daa4_37 e
example : tests check_331f7a43daa4_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第十八条（节选）　业主大会会议作出的决定违反法律、法规规定的，县（市）区物业行政主管部门或者街道办事处、乡镇人民政府有权责令其限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_eb7a7c354e0f_18 : Rule :=
  ⟨"业主大会会议作出的决定违反法律、法规规定的", "县（市）区物业行政主管部门或者街道办事处、乡镇人民政府有权责令其限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_eb7a7c354e0f_18 (e : Evidence) :
    inspectCase check_eb7a7c354e0f_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb7a7c354e0f_18.situation = .yes ∧ e.responseScope check_eb7a7c354e0f_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb7a7c354e0f_18.branch e = .yes ∧
    e.record check_eb7a7c354e0f_18.branch check_eb7a7c354e0f_18.response = .yes :=
  documented_iff check_eb7a7c354e0f_18 e
example : tests check_eb7a7c354e0f_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第三十三条（节选）　林业和草原、城市绿化主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或上级主管机关依照有关规定给予行政处分；涉嫌犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_97a3e3e7b107_33 : Rule :=
  ⟨"林业和草原、城市绿化主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", "由所在单位或上级主管机关依照有关规定给予行政处分", .discipline⟩
theorem rule_97a3e3e7b107_33 (e : Evidence) :
    inspectCase check_97a3e3e7b107_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97a3e3e7b107_33.situation = .yes ∧ e.responseScope check_97a3e3e7b107_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97a3e3e7b107_33.branch e = .yes ∧
    e.record check_97a3e3e7b107_33.branch check_97a3e3e7b107_33.response = .yes :=
  documented_iff check_97a3e3e7b107_33 e
example : tests check_97a3e3e7b107_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
