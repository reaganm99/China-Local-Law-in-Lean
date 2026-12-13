import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第五十三条（节选）　各级人民政府和市、县（区）人民政府有关部门工作人员在和美乡村工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_93011bd100b7_53 : Rule :=
  ⟨"各级人民政府和市、县（区）人民政府有关部门工作人员在和美乡村工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_93011bd100b7_53 (e : Evidence) :
    (review check_93011bd100b7_53 e = .supervisorBranch ∨ review check_93011bd100b7_53 e = .otherBranch) ↔
      identified check_93011bd100b7_53 e :=
  identified_iff check_93011bd100b7_53 e
example : tests check_93011bd100b7_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
