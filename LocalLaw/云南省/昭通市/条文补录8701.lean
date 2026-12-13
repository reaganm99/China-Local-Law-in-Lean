import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《昭通市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0
原文节选
第二十四条（节选）　各级人民政府、有关部门及其工作人员在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的，依照法律、法规追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_27e85ef42534_24 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员在乡村清洁工作中不履行或者不正确履行乡村清洁管理职责的，依照法律、法规追究责任，", none, "依法给予处分"⟩
theorem rule_27e85ef42534_24 (e : Evidence) :
    (review check_27e85ef42534_24 e = .supervisorBranch ∨ review check_27e85ef42534_24 e = .otherBranch) ↔
      identified check_27e85ef42534_24 e :=
  identified_iff check_27e85ef42534_24 e
example : tests check_27e85ef42534_24 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
