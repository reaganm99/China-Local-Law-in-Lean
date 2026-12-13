import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《深圳市建筑市场严重违法行为特别处理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ab299ba5235
原文节选
第十一条（节选）　市住房建设部门违反规定暂扣资质、资格证书的，由有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_74ddd4c36ca9_11 : Rule :=
  ⟨"市住房建设部门违反规定暂扣资质、资格证书的，由有关部门", none, "依法给予处分"⟩
theorem rule_74ddd4c36ca9_11 (e : Evidence) :
    (review check_74ddd4c36ca9_11 e = .supervisorBranch ∨ review check_74ddd4c36ca9_11 e = .otherBranch) ↔
      identified check_74ddd4c36ca9_11 e :=
  identified_iff check_74ddd4c36ca9_11 e
example : tests check_74ddd4c36ca9_11 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
