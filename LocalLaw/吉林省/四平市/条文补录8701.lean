import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第二十四条（节选）　市、县（市）区人民政府有关部门、乡（镇）人民政府、街道办事处在乡村人居环境治理工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_89e75b2d1ba3_24 : Rule :=
  ⟨"市、县（市）区人民政府有关部门、乡（镇）人民政府、街道办事处在乡村人居环境治理工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_89e75b2d1ba3_24 (e : Evidence) :
    (review check_89e75b2d1ba3_24 e = .supervisorBranch ∨ review check_89e75b2d1ba3_24 e = .otherBranch) ↔
      identified check_89e75b2d1ba3_24 e :=
  identified_iff check_89e75b2d1ba3_24 e
example : tests check_89e75b2d1ba3_24 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第十六条（节选）　市、县（市）区人民政府有关部门、乡镇人民政府、街道办事处在辽河流域协同保护工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_de4a95e35f95_16 : Rule :=
  ⟨"市、县（市）区人民政府有关部门、乡镇人民政府、街道办事处在辽河流域协同保护工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_de4a95e35f95_16 (e : Evidence) :
    (review check_de4a95e35f95_16 e = .supervisorBranch ∨ review check_de4a95e35f95_16 e = .otherBranch) ↔
      identified check_de4a95e35f95_16 e :=
  identified_iff check_de4a95e35f95_16 e
example : tests check_de4a95e35f95_16 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
