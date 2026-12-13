import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第四十七条（节选）　学校、教育科学研究机构、劳动教育实践基地等单位违反本条例规定，不履行或者不正确履行劳动教育相关职责的，由教育行政部门或者其他有关部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7164a3c0e01f_47 : Rule :=
  ⟨"学校、教育科学研究机构、劳动教育实践基地等单位违反本条例规定，不履行或者不正确履行劳动教育相关职责的，由教育行政部门或者其他有关部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_7164a3c0e01f_47 (e : Evidence) :
    (review check_7164a3c0e01f_47 e = .supervisorBranch ∨ review check_7164a3c0e01f_47 e = .otherBranch) ↔
      identified check_7164a3c0e01f_47 e :=
  identified_iff check_7164a3c0e01f_47 e
example : tests check_7164a3c0e01f_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第六十一条（节选）　镇人民政府、街道办事处及其有关工作人员未按照本条例第二十九条规定开展日常巡查或者保护的，由辖市（区）人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b939f66f4944_61 : Rule :=
  ⟨"镇人民政府、街道办事处及其有关工作人员未按照本条例第二十九条规定开展日常巡查或者保护的，由辖市（区）人民政府责令改正，", none, "依法给予处分"⟩
theorem rule_b939f66f4944_61 (e : Evidence) :
    (review check_b939f66f4944_61 e = .supervisorBranch ∨ review check_b939f66f4944_61 e = .otherBranch) ↔
      identified check_b939f66f4944_61 e :=
  identified_iff check_b939f66f4944_61 e
example : tests check_b939f66f4944_61 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
