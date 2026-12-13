import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《楚雄彝族自治州河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857adae88e672f
原文节选
第三十一条（节选）　国家机关及其工作人员违反本条例规定，有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_bb2e60a752e5_31 : Rule :=
  ⟨"国家机关及其工作人员违反本条例规定，有下列情形之一的，由法律、法规规定的相关主管部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_bb2e60a752e5_31 (e : Evidence) :
    (review check_bb2e60a752e5_31 e = .supervisorBranch ∨ review check_bb2e60a752e5_31 e = .otherBranch) ↔
      identified check_bb2e60a752e5_31 e :=
  identified_iff check_bb2e60a752e5_31 e
example : tests check_bb2e60a752e5_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
