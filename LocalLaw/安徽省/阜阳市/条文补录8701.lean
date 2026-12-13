import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三十九条（节选）　违反本条例规定，市、县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府或者其他有关主管部门及其工作人员有滥用职权、徇私舞弊、玩忽职守行为的，由有关行政机关责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_abd2098a1b60_39 : Rule :=
  ⟨"违反本条例规定，市、县（市、区）人民政府物业管理主管部门、街道办事处、乡镇人民政府或者其他有关主管部门及其工作人员有滥用职权、徇私舞弊、玩忽职守行为的，由有关行政机关责令改正；", none, "依法给予处分"⟩
theorem rule_abd2098a1b60_39 (e : Evidence) :
    (review check_abd2098a1b60_39 e = .supervisorBranch ∨ review check_abd2098a1b60_39 e = .otherBranch) ↔
      identified check_abd2098a1b60_39 e :=
  identified_iff check_abd2098a1b60_39 e
example : tests check_abd2098a1b60_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
