import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《东莞市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ed17ef46fb4
原文节选
第三十七条（节选）　城市管理综合执法部门及其执法人员有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_ddb2befdfc25_37 : Rule :=
  ⟨"城市管理综合执法部门及其执法人员有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_ddb2befdfc25_37 (e : Evidence) :
    (review check_ddb2befdfc25_37 e = .supervisorBranch ∨ review check_ddb2befdfc25_37 e = .otherBranch) ↔
      identified check_ddb2befdfc25_37 e :=
  identified_iff check_ddb2befdfc25_37 e
example : tests check_ddb2befdfc25_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
