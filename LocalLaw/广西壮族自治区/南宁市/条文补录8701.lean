import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《南宁市五象岭保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017baf022ca14fc0
原文节选
第二十四条（节选）　违反本条例规定，越权审批建设项目、擅自修改五象岭总体规划或者详细规划的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ae646ead47a4_24 : Rule :=
  ⟨"违反本条例规定，越权审批建设项目、擅自修改五象岭总体规划或者详细规划的，", none, "依法给予处分"⟩
theorem rule_ae646ead47a4_24 (e : Evidence) :
    (review check_ae646ead47a4_24 e = .supervisorBranch ∨ review check_ae646ead47a4_24 e = .otherBranch) ↔
      identified check_ae646ead47a4_24 e :=
  identified_iff check_ae646ead47a4_24 e
example : tests check_ae646ead47a4_24 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《南宁市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d632ae152f
原文节选
第二十五条（节选）　查处机关和其他承担协助查处义务的单位违反本条例规定，有下列情形之一的，责令改正，通报批评，并对直接负责的主管人员和其他直接责任人员给予行政处分：
处分对象与直接责任核对
-/
def check_c3eb31063bae_25 : Rule :=
  ⟨"查处机关和其他承担协助查处义务的单位违反本条例规定，有下列情形之一的，责令改正，通报批评，并", none, "给予行政处分"⟩
theorem rule_c3eb31063bae_25 (e : Evidence) :
    (review check_c3eb31063bae_25 e = .supervisorBranch ∨ review check_c3eb31063bae_25 e = .otherBranch) ↔
      identified check_c3eb31063bae_25 e :=
  identified_iff check_c3eb31063bae_25 e
example : tests check_c3eb31063bae_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
