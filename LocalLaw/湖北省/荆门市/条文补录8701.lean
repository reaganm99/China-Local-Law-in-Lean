import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第五十一条（节选）　负有文明行为促进工作职责的单位及其工作人员在文明行为促进工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_9d27e3a0d5f8_51 : Rule :=
  ⟨"负有文明行为促进工作职责的单位及其工作人员在文明行为促进工作中，有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_9d27e3a0d5f8_51 (e : Evidence) :
    (review check_9d27e3a0d5f8_51 e = .supervisorBranch ∨ review check_9d27e3a0d5f8_51 e = .otherBranch) ↔
      identified check_9d27e3a0d5f8_51 e :=
  identified_iff check_9d27e3a0d5f8_51 e
example : tests check_9d27e3a0d5f8_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
