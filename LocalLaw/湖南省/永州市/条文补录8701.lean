import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第二十六条（节选）　城市管理和综合执法、农业农村、生态环境、商务等部门违反本条例规定，未履行生活垃圾管理相应职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_e5618af11904_26 : Rule :=
  ⟨"城市管理和综合执法、农业农村、生态环境、商务等部门违反本条例规定，未履行生活垃圾管理相应职责的，", none, "依法给予处分"⟩
theorem rule_e5618af11904_26 (e : Evidence) :
    (review check_e5618af11904_26 e = .supervisorBranch ∨ review check_e5618af11904_26 e = .otherBranch) ↔
      identified check_e5618af11904_26 e :=
  identified_iff check_e5618af11904_26 e
example : tests check_e5618af11904_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
