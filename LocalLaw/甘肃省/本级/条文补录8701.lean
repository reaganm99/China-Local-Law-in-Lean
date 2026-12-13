import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第五十一条（节选）　县级以上人民政府未依法履行学校安全管理职责的，由上级人民政府责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a5c6ea98f137_51 : Rule :=
  ⟨"县级以上人民政府未依法履行学校安全管理职责的，由上级人民政府责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_a5c6ea98f137_51 (e : Evidence) :
    (review check_a5c6ea98f137_51 e = .supervisorBranch ∨ review check_a5c6ea98f137_51 e = .otherBranch) ↔
      identified check_a5c6ea98f137_51 e :=
  identified_iff check_a5c6ea98f137_51 e
example : tests check_a5c6ea98f137_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第五十二条（节选）　县级以上人民政府有关部门未依法履行学校安全管理职责的，由本级人民政府或者上级主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a5c6ea98f137_52 : Rule :=
  ⟨"县级以上人民政府有关部门未依法履行学校安全管理职责的，由本级人民政府或者上级主管部门责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_a5c6ea98f137_52 (e : Evidence) :
    (review check_a5c6ea98f137_52 e = .supervisorBranch ∨ review check_a5c6ea98f137_52 e = .otherBranch) ↔
      identified check_a5c6ea98f137_52 e :=
  identified_iff check_a5c6ea98f137_52 e
example : tests check_a5c6ea98f137_52 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第三十四条（节选）　交通运输主管部门或者其他有关部门违反本条例规定，不履行执法协作职责的，由本级人民政府责令改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_62c94517d1d2_34 : Rule :=
  ⟨"交通运输主管部门或者其他有关部门违反本条例规定，不履行执法协作职责的，由本级人民政府责令改正；造成严重后果的，", none, "依法给予处分"⟩
theorem rule_62c94517d1d2_34 (e : Evidence) :
    (review check_62c94517d1d2_34 e = .supervisorBranch ∨ review check_62c94517d1d2_34 e = .otherBranch) ↔
      identified check_62c94517d1d2_34 e :=
  identified_iff check_62c94517d1d2_34 e
example : tests check_62c94517d1d2_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第四十六条（节选）　违反本条例规定，各级人民政府和县级以上人民政府有关部门未履行公共文化服务保障职责的，由其上级机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_099eb5788a1e_46 : Rule :=
  ⟨"违反本条例规定，各级人民政府和县级以上人民政府有关部门未履行公共文化服务保障职责的，由其上级机关或者监察机关责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_099eb5788a1e_46 (e : Evidence) :
    (review check_099eb5788a1e_46 e = .supervisorBranch ∨ review check_099eb5788a1e_46 e = .otherBranch) ↔
      identified check_099eb5788a1e_46 e :=
  identified_iff check_099eb5788a1e_46 e
example : tests check_099eb5788a1e_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第三十一条（节选）　违反本条例规定，承担政府教育培训任务的农民教育培训机构向农民收取培训费用的，县级以上人民政府有关部门应当责令其退还所收费用；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_5eb2087f7e16_31 : Rule :=
  ⟨"违反本条例规定，承担政府教育培训任务的农民教育培训机构向农民收取培训费用的，县级以上人民政府有关部门应当责令其退还所收费用；", none, "依法给予处分"⟩
theorem rule_5eb2087f7e16_31 (e : Evidence) :
    (review check_5eb2087f7e16_31 e = .supervisorBranch ∨ review check_5eb2087f7e16_31 e = .otherBranch) ↔
      identified check_5eb2087f7e16_31 e :=
  identified_iff check_5eb2087f7e16_31 e
example : tests check_5eb2087f7e16_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第八十一条（节选）　国家机关及其工作人员不依法履行保护未成年人合法权益的责任，侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复的，由其所在单位或者上级机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_48f5db816f89_81 : Rule :=
  ⟨"国家机关及其工作人员不依法履行保护未成年人合法权益的责任，侵害未成年人合法权益，或者对提出申诉、控告、检举的人进行打击报复的，由其所在单位或者上级机关责令改正，", none, "依法给予处分"⟩
theorem rule_48f5db816f89_81 (e : Evidence) :
    (review check_48f5db816f89_81 e = .supervisorBranch ∨ review check_48f5db816f89_81 e = .otherBranch) ↔
      identified check_48f5db816f89_81 e :=
  identified_iff check_48f5db816f89_81 e
example : tests check_48f5db816f89_81 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第六十四条（节选）　县级以上人民政府林业主管部门或者其他有关国家机关未依照本办法规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f705b04fed9c_64 : Rule :=
  ⟨"县级以上人民政府林业主管部门或者其他有关国家机关未依照本办法规定履行职责的，", none, "依法给予处分"⟩
theorem rule_f705b04fed9c_64 (e : Evidence) :
    (review check_f705b04fed9c_64 e = .supervisorBranch ∨ review check_f705b04fed9c_64 e = .otherBranch) ↔
      identified check_f705b04fed9c_64 e :=
  identified_iff check_f705b04fed9c_64 e
example : tests check_f705b04fed9c_64 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第三十九条（节选）　县级以上人民政府统计机构或者有关部门违反国家有关规定公布统计数据的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分。
处分对象及实施权限核对
-/
def check_2072d20e77dd_39 : Rule :=
  ⟨"县级以上人民政府统计机构或者有关部门违反国家有关规定公布统计数据的，由本级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；", some "由任免机关或者监察机关", "依法给予处分"⟩
theorem rule_2072d20e77dd_39 (e : Evidence) :
    (review check_2072d20e77dd_39 e = .supervisorBranch ∨ review check_2072d20e77dd_39 e = .otherBranch) ↔
      identified check_2072d20e77dd_39 e :=
  identified_iff check_2072d20e77dd_39 e
example : tests check_2072d20e77dd_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第四十二条（节选）　各级人民政府、县级以上人民政府有关部门拒绝、阻碍统计监督检查或者转移、隐匿、篡改、毁弃原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的，由上级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；对直接负责的主管人员和其他直接责任人员，由任免机关或者监察机关依法给予处分。
处分对象及实施权限核对
-/
def check_2072d20e77dd_42 : Rule :=
  ⟨"各级人民政府、县级以上人民政府有关部门拒绝、阻碍统计监督检查或者转移、隐匿、篡改、毁弃原始记录和凭证、统计台账、统计调查表及其他相关证明和资料的，由上级人民政府、上级人民政府统计机构或者本级人民政府统计机构责令改正，予以通报；", some "由任免机关或者监察机关", "依法给予处分"⟩
theorem rule_2072d20e77dd_42 (e : Evidence) :
    (review check_2072d20e77dd_42 e = .supervisorBranch ∨ review check_2072d20e77dd_42 e = .otherBranch) ↔
      identified check_2072d20e77dd_42 e :=
  identified_iff check_2072d20e77dd_42 e
example : tests check_2072d20e77dd_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第六十二条（节选）　县级以上人民政府地震工作主管部门，以及其他依照本条例规定行使监督管理权的部门，未依照本条例规定履行防震减灾职责的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_6f8d478bc6cb_62 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门，以及其他依照本条例规定行使监督管理权的部门，未依照本条例规定履行防震减灾职责的，", none, "依法给予处分"⟩
theorem rule_6f8d478bc6cb_62 (e : Evidence) :
    (review check_6f8d478bc6cb_62 e = .supervisorBranch ∨ review check_6f8d478bc6cb_62 e = .otherBranch) ↔
      identified check_6f8d478bc6cb_62 e :=
  identified_iff check_6f8d478bc6cb_62 e
example : tests check_6f8d478bc6cb_62 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
