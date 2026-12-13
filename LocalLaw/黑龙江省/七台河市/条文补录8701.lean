import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第二十六条（节选）　城市管理主管部门或者其他负有建筑垃圾管理职责的部门未依照本条例规定履行职责的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_0404b09ee550_26 : Rule :=
  ⟨"城市管理主管部门或者其他负有建筑垃圾管理职责的部门未依照本条例规定履行职责的，由有权机关", none, "依法给予处分"⟩
theorem rule_0404b09ee550_26 (e : Evidence) :
    (review check_0404b09ee550_26 e = .supervisorBranch ∨ review check_0404b09ee550_26 e = .otherBranch) ↔
      identified check_0404b09ee550_26 e :=
  identified_iff check_0404b09ee550_26 e
example : tests check_0404b09ee550_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
