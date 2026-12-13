import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第二十七条（节选）　国家机关及其工作人员在海绵城市建设管理工作中不履行或者不正确履行职责的，由有权机关责令改正，情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_d9e259300634_27 : Rule :=
  ⟨"国家机关及其工作人员在海绵城市建设管理工作中不履行或者不正确履行职责的，由有权机关责令改正，情节严重的，", none, "依法给予处分"⟩
theorem rule_d9e259300634_27 (e : Evidence) :
    (review check_d9e259300634_27 e = .supervisorBranch ∨ review check_d9e259300634_27 e = .otherBranch) ↔
      identified check_d9e259300634_27 e :=
  identified_iff check_d9e259300634_27 e
example : tests check_d9e259300634_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
