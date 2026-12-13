import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第三十九条（节选）　国家机关及其工作人员在文明行为促进工作中不依法履行职责的，由有关主管部门或者监察机关依法责令改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2c428dda46f2_39 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不依法履行职责的，由有关主管部门或者监察机关依法责令改正；逾期未改正的，", none, "依法给予处分"⟩
theorem rule_2c428dda46f2_39 (e : Evidence) :
    (review check_2c428dda46f2_39 e = .supervisorBranch ∨ review check_2c428dda46f2_39 e = .otherBranch) ↔
      identified check_2c428dda46f2_39 e :=
  identified_iff check_2c428dda46f2_39 e
example : tests check_2c428dda46f2_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
