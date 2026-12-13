import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第四十条（节选）　负责特种设备安全监督管理职责的部门及其工作人员存在滥用职权、玩忽职守、徇私舞弊行为的，由上级机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_729e86370a9c_40 : Rule :=
  ⟨"负责特种设备安全监督管理职责的部门及其工作人员存在滥用职权、玩忽职守、徇私舞弊行为的，由上级机关责令改正；", none, "依法给予处分"⟩
theorem rule_729e86370a9c_40 (e : Evidence) :
    (review check_729e86370a9c_40 e = .supervisorBranch ∨ review check_729e86370a9c_40 e = .otherBranch) ↔
      identified check_729e86370a9c_40 e :=
  identified_iff check_729e86370a9c_40 e
example : tests check_729e86370a9c_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
