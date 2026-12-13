import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第九十七条（节选）　各级人民政府和有关部门及其工作人员违反本条例规定，不履行优化营商环境职责或者损害营商环境的，有权机关应当依法进行查处，及时予以纠正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f3f86511181f_97 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员违反本条例规定，不履行优化营商环境职责或者损害营商环境的，有权机关应当依法进行查处，及时予以纠正，", none, "依法给予处分"⟩
theorem rule_f3f86511181f_97 (e : Evidence) :
    (review check_f3f86511181f_97 e = .supervisorBranch ∨ review check_f3f86511181f_97 e = .otherBranch) ↔
      identified check_f3f86511181f_97 e :=
  identified_iff check_f3f86511181f_97 e
example : tests check_f3f86511181f_97 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第五十七条（节选）　县级以上人民政府有关部门在各自职责范围内，对下列行为进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_29f2b5dcb97a_57 : Rule :=
  ⟨"县级以上人民政府有关部门在各自职责范围内，对下列行为进行查处，并", none, "依法给予处分"⟩
theorem rule_29f2b5dcb97a_57 (e : Evidence) :
    (review check_29f2b5dcb97a_57 e = .supervisorBranch ∨ review check_29f2b5dcb97a_57 e = .otherBranch) ↔
      identified check_29f2b5dcb97a_57 e :=
  identified_iff check_29f2b5dcb97a_57 e
example : tests check_29f2b5dcb97a_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a215543401142
原文节选
第五十三条（节选）　违反本条例规定，各级人民政府及有关部门及其相关工作人员未履行公共文化服务保障职责的，由其上级机关或者监察机关责令限期改正；逾期未改正的，予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_46c110c3a547_53 : Rule :=
  ⟨"违反本条例规定，各级人民政府及有关部门及其相关工作人员未履行公共文化服务保障职责的，由其上级机关或者监察机关责令限期改正；逾期未改正的，予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_46c110c3a547_53 (e : Evidence) :
    (review check_46c110c3a547_53 e = .supervisorBranch ∨ review check_46c110c3a547_53 e = .otherBranch) ↔
      identified check_46c110c3a547_53 e :=
  identified_iff check_46c110c3a547_53 e
example : tests check_46c110c3a547_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第五十九条（节选）　农业机械行政主管部门或者其所属的农业机械安全监理机构违反本条例第三十四条第一款规定，制作拖拉机、联合收割机号牌、行驶证、驾驶证、登记证书的，由有关部门责令停止违法行为，并对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象与直接责任核对
-/
def check_5659c0141131_59 : Rule :=
  ⟨"农业机械行政主管部门或者其所属的农业机械安全监理机构违反本条例第三十四条第一款规定，制作拖拉机、联合收割机号牌、行驶证、驾驶证、登记证书的，由有关部门责令停止违法行为，并", none, "依法给予处分"⟩
theorem rule_5659c0141131_59 (e : Evidence) :
    (review check_5659c0141131_59 e = .supervisorBranch ∨ review check_5659c0141131_59 e = .otherBranch) ↔
      identified check_5659c0141131_59 e :=
  identified_iff check_5659c0141131_59 e
example : tests check_5659c0141131_59 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第五十四条（节选）　违反本条例规定，各级人民政府、气象主管机构和其他有关部门及其工作人员未按照规定采取气象灾害预防措施的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_fa80754e2ce7_54 : Rule :=
  ⟨"违反本条例规定，各级人民政府、气象主管机构和其他有关部门及其工作人员未按照规定采取气象灾害预防措施的，由其上级机关或者监察机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_fa80754e2ce7_54 (e : Evidence) :
    (review check_fa80754e2ce7_54 e = .supervisorBranch ∨ review check_fa80754e2ce7_54 e = .otherBranch) ↔
      identified check_fa80754e2ce7_54 e :=
  identified_iff check_fa80754e2ce7_54 e
example : tests check_fa80754e2ce7_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第五十六条（节选）　违反本条例规定，各级人民政府、气象主管机构和其他有关部门及其工作人员隐瞒、谎报或者由于玩忽职守导致重大漏报、错报气象灾害预警信息的，由其上级机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_fa80754e2ce7_56 : Rule :=
  ⟨"违反本条例规定，各级人民政府、气象主管机构和其他有关部门及其工作人员隐瞒、谎报或者由于玩忽职守导致重大漏报、错报气象灾害预警信息的，由其上级机关或者监察机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_fa80754e2ce7_56 (e : Evidence) :
    (review check_fa80754e2ce7_56 e = .supervisorBranch ∨ review check_fa80754e2ce7_56 e = .otherBranch) ↔
      identified check_fa80754e2ce7_56 e :=
  identified_iff check_fa80754e2ce7_56 e
example : tests check_fa80754e2ce7_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738ca97bf58d3
原文节选
第八十一条（节选）　违反本条例第四十九条规定，规划编制机关未组织环境影响评价，或者组织环境影响评价时弄虚作假或者有失职行为，造成环境影响评价严重失实的，对直接负责的主管人员和其他直接责任人员，由上级机关或者监察机关依法给予处分。
处分对象及实施权限核对
-/
def check_e8d0998cc9fc_81 : Rule :=
  ⟨"违反本条例第四十九条规定，规划编制机关未组织环境影响评价，或者组织环境影响评价时弄虚作假或者有失职行为，造成环境影响评价严重失实的，", some "由上级机关或者监察机关", "依法给予处分"⟩
theorem rule_e8d0998cc9fc_81 (e : Evidence) :
    (review check_e8d0998cc9fc_81 e = .supervisorBranch ∨ review check_e8d0998cc9fc_81 e = .otherBranch) ↔
      identified check_e8d0998cc9fc_81 e :=
  identified_iff check_e8d0998cc9fc_81 e
example : tests check_e8d0998cc9fc_81 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第四十一条（节选）　各级人民政府和有关部门不履行或者不按照规定履行禁毒工作职责的，由上级机关、主管部门责令限期改正；逾期不改正的，予以通报批评；情节严重的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d544f69c1a05_41 : Rule :=
  ⟨"各级人民政府和有关部门不履行或者不按照规定履行禁毒工作职责的，由上级机关、主管部门责令限期改正；逾期不改正的，予以通报批评；情节严重的，由有权机关", none, "依法给予处分"⟩
theorem rule_d544f69c1a05_41 (e : Evidence) :
    (review check_d544f69c1a05_41 e = .supervisorBranch ∨ review check_d544f69c1a05_41 e = .otherBranch) ↔
      identified check_d544f69c1a05_41 e :=
  identified_iff check_d544f69c1a05_41 e
example : tests check_d544f69c1a05_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第四十条（节选）　各级人民政府、县级以上人民政府统计机构或者有关部门及其负责人有本条例第八条第一款所列违法行为之一的，由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分。
处分对象及实施权限核对
-/
def check_b0296096f321_40 : Rule :=
  ⟨"各级人民政府、县级以上人民政府统计机构或者有关部门及其负责人有本条例第八条第一款所列违法行为之一的，由上级人民政府、本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；", some "由任免机关或者监察机关", "依法给予处分"⟩
theorem rule_b0296096f321_40 (e : Evidence) :
    (review check_b0296096f321_40 e = .supervisorBranch ∨ review check_b0296096f321_40 e = .otherBranch) ↔
      identified check_b0296096f321_40 e :=
  identified_iff check_b0296096f321_40 e
example : tests check_b0296096f321_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第三十五条（节选）　单位和个人违反本条例相关规定的，由有权机关责令限期改正、通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_0cf2fb8e93ea_35 : Rule :=
  ⟨"单位和个人违反本条例相关规定的，由有权机关责令限期改正、通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_0cf2fb8e93ea_35 (e : Evidence) :
    (review check_0cf2fb8e93ea_35 e = .supervisorBranch ∨ review check_0cf2fb8e93ea_35 e = .otherBranch) ↔
      identified check_0cf2fb8e93ea_35 e :=
  identified_iff check_0cf2fb8e93ea_35 e
example : tests check_0cf2fb8e93ea_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第五十条（节选）　违反本条例第十二条规定，对不符合强制性节能标准的项目予以批准建设的，由有关部门依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_208942c30fe6_50 : Rule :=
  ⟨"违反本条例第十二条规定，对不符合强制性节能标准的项目予以批准建设的，由有关部门依法", none, "给予处分"⟩
theorem rule_208942c30fe6_50 (e : Evidence) :
    (review check_208942c30fe6_50 e = .supervisorBranch ∨ review check_208942c30fe6_50 e = .otherBranch) ↔
      identified check_208942c30fe6_50 e :=
  identified_iff check_208942c30fe6_50 e
example : tests check_208942c30fe6_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第四十七条（节选）　行政复议机关责令被申请人重新作出具体行政行为，被申请人以同一事实和理由作出与原具体行政行为相同或者基本相同的具体行政行为的，依法对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象与直接责任核对
-/
def check_f7e7571aa064_47 : Rule :=
  ⟨"行政复议机关责令被申请人重新作出具体行政行为，被申请人以同一事实和理由作出与原具体行政行为相同或者基本相同的具体行政行为的，依法", none, "给予行政处分"⟩
theorem rule_f7e7571aa064_47 (e : Evidence) :
    (review check_f7e7571aa064_47 e = .supervisorBranch ∨ review check_f7e7571aa064_47 e = .otherBranch) ↔
      identified check_f7e7571aa064_47 e :=
  identified_iff check_f7e7571aa064_47 e
example : tests check_f7e7571aa064_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十八条（节选）　铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的，由铁路监督管理机构责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_72b5d14dd88c_48 : Rule :=
  ⟨"铁路运输企业未依法履行安全管理职责和企业安全生产主体责任的，由铁路监督管理机构责令改正；", none, "依法给予处分"⟩
theorem rule_72b5d14dd88c_48 (e : Evidence) :
    (review check_72b5d14dd88c_48 e = .supervisorBranch ∨ review check_72b5d14dd88c_48 e = .otherBranch) ↔
      identified check_72b5d14dd88c_48 e :=
  identified_iff check_72b5d14dd88c_48 e
example : tests check_72b5d14dd88c_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《吉林省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6a7bf830d3d
原文节选
第四十九条（节选）　铁路沿线各级人民政府、有关部门及其工作人员未按照本条例规定履行铁路安全管理职责，或者在铁路安全管理工作中玩忽职守、滥用职权、徇私舞弊的，由有关主管机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_72b5d14dd88c_49 : Rule :=
  ⟨"铁路沿线各级人民政府、有关部门及其工作人员未按照本条例规定履行铁路安全管理职责，或者在铁路安全管理工作中玩忽职守、滥用职权、徇私舞弊的，由有关主管机关责令改正；", none, "依法给予处分"⟩
theorem rule_72b5d14dd88c_49 (e : Evidence) :
    (review check_72b5d14dd88c_49 e = .supervisorBranch ∨ review check_72b5d14dd88c_49 e = .otherBranch) ↔
      identified check_72b5d14dd88c_49 e :=
  identified_iff check_72b5d14dd88c_49 e
example : tests check_72b5d14dd88c_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
