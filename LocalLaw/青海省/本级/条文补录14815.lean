import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第五十五条（节选）　县级以上人民政府违反本办法规定减少应当承担的义务教育经费投入比例的，由上级人民政府责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_824ff4829c3a_55 : Rule :=
  ⟨"县级以上人民政府违反本办法规定减少应当承担的义务教育经费投入比例的，由上级人民政府责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_824ff4829c3a_55 (e : Evidence) :
    (review check_824ff4829c3a_55 e = .supervisorBranch ∨ review check_824ff4829c3a_55 e = .otherBranch) ↔
      identified check_824ff4829c3a_55 e :=
  identified_iff check_824ff4829c3a_55 e
example : tests check_824ff4829c3a_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
