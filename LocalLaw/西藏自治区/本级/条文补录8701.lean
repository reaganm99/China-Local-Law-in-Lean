import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四十九条（节选）　县级以上人民政府有关部门在各自职责范围内，对下列行为依法进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_f0133d5db50e_49 : Rule :=
  ⟨"县级以上人民政府有关部门在各自职责范围内，对下列行为依法进行查处，并", none, "依法给予处分"⟩
theorem rule_f0133d5db50e_49 (e : Evidence) :
    (review check_f0133d5db50e_49 e = .supervisorBranch ∨ review check_f0133d5db50e_49 e = .otherBranch) ↔
      identified check_f0133d5db50e_49 e :=
  identified_iff check_f0133d5db50e_49 e
example : tests check_f0133d5db50e_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第三十五条（节选）　县级以上人民政府农业农村主管部门、有关部门及其工作人员未按照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_9996afb87eda_35 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门、有关部门及其工作人员未按照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_9996afb87eda_35 (e : Evidence) :
    (review check_9996afb87eda_35 e = .supervisorBranch ∨ review check_9996afb87eda_35 e = .otherBranch) ↔
      identified check_9996afb87eda_35 e :=
  identified_iff check_9996afb87eda_35 e
example : tests check_9996afb87eda_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门未安排或者未按照规定安排财政性资金用于科学技术进步活动的，由上级人民政府或者有关部门责令改正；拒不改正的，予以通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_54079843570b_55 : Rule :=
  ⟨"县级以上人民政府及其有关部门未安排或者未按照规定安排财政性资金用于科学技术进步活动的，由上级人民政府或者有关部门责令改正；拒不改正的，予以通报批评，并", none, "依法给予处分"⟩
theorem rule_54079843570b_55 (e : Evidence) :
    (review check_54079843570b_55 e = .supervisorBranch ∨ review check_54079843570b_55 e = .otherBranch) ↔
      identified check_54079843570b_55 e :=
  identified_iff check_54079843570b_55 e
example : tests check_54079843570b_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十八条（节选）　县级以上人民政府负责管理地震工作的部门或者机构，以及其他依照本办法规定行使监督管理权的部门，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_c8a4fd7ea7a5_68 : Rule :=
  ⟨"县级以上人民政府负责管理地震工作的部门或者机构，以及其他依照本办法规定行使监督管理权的部门，有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_c8a4fd7ea7a5_68 (e : Evidence) :
    (review check_c8a4fd7ea7a5_68 e = .supervisorBranch ∨ review check_c8a4fd7ea7a5_68 e = .otherBranch) ↔
      identified check_c8a4fd7ea7a5_68 e :=
  identified_iff check_c8a4fd7ea7a5_68 e
example : tests check_c8a4fd7ea7a5_68 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十八条（节选）　有下列情形之一的，由所在单位或上级主管机关、监察机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_cc96109000b4_38 : Rule :=
  ⟨"有下列情形之一的，由所在单位或上级主管机关、监察机关责令改正；", none, "依法给予处分"⟩
theorem rule_cc96109000b4_38 (e : Evidence) :
    (review check_cc96109000b4_38 e = .supervisorBranch ∨ review check_cc96109000b4_38 e = .otherBranch) ↔
      identified check_cc96109000b4_38 e :=
  identified_iff check_cc96109000b4_38 e
example : tests check_cc96109000b4_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第六十五条（节选）　县级以上人民政府交通运输主管部门和其他有关部门未依法履行道路运输监督管理职责的，由有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_0ee86020247a_65 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门和其他有关部门未依法履行道路运输监督管理职责的，由有权机关责令改正，", none, "依法给予处分"⟩
theorem rule_0ee86020247a_65 (e : Evidence) :
    (review check_0ee86020247a_65 e = .supervisorBranch ∨ review check_0ee86020247a_65 e = .otherBranch) ↔
      identified check_0ee86020247a_65 e :=
  identified_iff check_0ee86020247a_65 e
example : tests check_0ee86020247a_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
