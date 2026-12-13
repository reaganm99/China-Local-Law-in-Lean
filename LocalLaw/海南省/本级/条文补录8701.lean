import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第三十三条（节选）　县级以上人民政府及其有关主管部门或者人员有违反本条例的行为的，由其上级机关，主管部门，任免机关、单位或者监察机关责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_3becb9c2f46d_33 : Rule :=
  ⟨"县级以上人民政府及其有关主管部门或者人员有违反本条例的行为的，由其上级机关，主管部门，任免机关、单位或者监察机关责令限期改正；逾期不改正的，", none, "依法给予处分"⟩
theorem rule_3becb9c2f46d_33 (e : Evidence) :
    (review check_3becb9c2f46d_33 e = .supervisorBranch ∨ review check_3becb9c2f46d_33 e = .otherBranch) ↔
      identified check_3becb9c2f46d_33 e :=
  identified_iff check_3becb9c2f46d_33 e
example : tests check_3becb9c2f46d_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十条（节选）　学校违反规定收取择校费或者与入学挂钩的其他费用，或者组织有偿补课和收费办班的，由县级人民政府教育行政部门责令退还所收费用，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ad1ec645f7f7_50 : Rule :=
  ⟨"学校违反规定收取择校费或者与入学挂钩的其他费用，或者组织有偿补课和收费办班的，由县级人民政府教育行政部门责令退还所收费用，", none, "依法给予处分"⟩
theorem rule_ad1ec645f7f7_50 (e : Evidence) :
    (review check_ad1ec645f7f7_50 e = .supervisorBranch ∨ review check_ad1ec645f7f7_50 e = .otherBranch) ↔
      identified check_ad1ec645f7f7_50 e :=
  identified_iff check_ad1ec645f7f7_50 e
example : tests check_ad1ec645f7f7_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第五十一条（节选）　违反本办法规定，组织学生统一订购教辅资料或者专项教育读本的，由县级人民政府教育行政部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_ad1ec645f7f7_51 : Rule :=
  ⟨"违反本办法规定，组织学生统一订购教辅资料或者专项教育读本的，由县级人民政府教育行政部门责令改正，", none, "依法给予处分"⟩
theorem rule_ad1ec645f7f7_51 (e : Evidence) :
    (review check_ad1ec645f7f7_51 e = .supervisorBranch ∨ review check_ad1ec645f7f7_51 e = .otherBranch) ↔
      identified check_ad1ec645f7f7_51 e :=
  identified_iff check_ad1ec645f7f7_51 e
example : tests check_ad1ec645f7f7_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十九条（节选）　财政部门或者其他有关行政部门违反本办法规定，为采购人指定或者变相指定采购代理机构的，由监察机关或者任免机关对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_fcd4a79e07d1_39 : Rule :=
  ⟨"财政部门或者其他有关行政部门违反本办法规定，为采购人指定或者变相指定采购代理机构的，由监察机关或者任免机关", none, "给予处分"⟩
theorem rule_fcd4a79e07d1_39 (e : Evidence) :
    (review check_fcd4a79e07d1_39 e = .supervisorBranch ∨ review check_fcd4a79e07d1_39 e = .otherBranch) ↔
      identified check_fcd4a79e07d1_39 e :=
  identified_iff check_fcd4a79e07d1_39 e
example : tests check_fcd4a79e07d1_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四十一条（节选）　采购人未按规定编制和报送政府采购预算以及没有政府采购预算而擅自采购的，由财政部门暂停或者停止拨付采购资金、责令限期改正，对直接负责的主管人员和其他直接责任人，由监察机关或者任免机关依法给予处分。
处分对象及实施权限核对
-/
def check_fcd4a79e07d1_41 : Rule :=
  ⟨"采购人未按规定编制和报送政府采购预算以及没有政府采购预算而擅自采购的，由财政部门暂停或者停止拨付采购资金、责令限期改正，", some "由监察机关或者任免机关", "依法给予处分"⟩
theorem rule_fcd4a79e07d1_41 (e : Evidence) :
    (review check_fcd4a79e07d1_41 e = .supervisorBranch ∨ review check_fcd4a79e07d1_41 e = .otherBranch) ↔
      identified check_fcd4a79e07d1_41 e :=
  identified_iff check_fcd4a79e07d1_41 e
example : tests check_fcd4a79e07d1_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第五十五条（节选）　违反本条例规定，各级人民政府、森林防火指挥机构、林业主管部门或者其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_e9152350f818_55 : Rule :=
  ⟨"违反本条例规定，各级人民政府、森林防火指挥机构、林业主管部门或者其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_e9152350f818_55 (e : Evidence) :
    (review check_e9152350f818_55 e = .supervisorBranch ∨ review check_e9152350f818_55 e = .otherBranch) ↔
      identified check_e9152350f818_55 e :=
  identified_iff check_e9152350f818_55 e
example : tests check_e9152350f818_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第三十一条（节选）　违反本规定第十四条，市、县、自治县人民政府不补划数量和质量相当的永久基本农田的，由省人民政府责令限期改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_64607af8c7d6_31 : Rule :=
  ⟨"违反本规定第十四条，市、县、自治县人民政府不补划数量和质量相当的永久基本农田的，由省人民政府责令限期改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_64607af8c7d6_31 (e : Evidence) :
    (review check_64607af8c7d6_31 e = .supervisorBranch ∨ review check_64607af8c7d6_31 e = .otherBranch) ↔
      identified check_64607af8c7d6_31 e :=
  identified_iff check_64607af8c7d6_31 e
example : tests check_64607af8c7d6_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第二十三条（节选）　县级以上人民政府有关部门未与同级人民政府统计机构协商一致公布本系统统计资料的，由本级人民政府或者上级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e80af3bbafce_23 : Rule :=
  ⟨"县级以上人民政府有关部门未与同级人民政府统计机构协商一致公布本系统统计资料的，由本级人民政府或者上级人民政府统计机构责令改正，予以通报；", none, "依法给予处分"⟩
theorem rule_e80af3bbafce_23 (e : Evidence) :
    (review check_e80af3bbafce_23 e = .supervisorBranch ∨ review check_e80af3bbafce_23 e = .otherBranch) ↔
      identified check_e80af3bbafce_23 e :=
  identified_iff check_e80af3bbafce_23 e
example : tests check_e80af3bbafce_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第三十七条（节选）　节能主管部门和有关部门及其工作人员在节能监督管理工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_2eb23fab9946_37 : Rule :=
  ⟨"节能主管部门和有关部门及其工作人员在节能监督管理工作中有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_2eb23fab9946_37 (e : Evidence) :
    (review check_2eb23fab9946_37 e = .supervisorBranch ∨ review check_2eb23fab9946_37 e = .otherBranch) ↔
      identified check_2eb23fab9946_37 e :=
  identified_iff check_2eb23fab9946_37 e
example : tests check_2eb23fab9946_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
