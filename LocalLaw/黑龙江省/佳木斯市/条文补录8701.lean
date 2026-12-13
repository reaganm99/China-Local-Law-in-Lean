import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第三十四条（节选）　有关部门、单位及其工作人员在文明行为促进工作中不履行职责或者有滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象与直接责任核对
-/
def check_13543cb89a2a_34 : Rule :=
  ⟨"有关部门、单位及其工作人员在文明行为促进工作中不履行职责或者有滥用职权、玩忽职守、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，予以通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_13543cb89a2a_34 (e : Evidence) :
    (review check_13543cb89a2a_34 e = .supervisorBranch ∨ review check_13543cb89a2a_34 e = .otherBranch) ↔
      identified check_13543cb89a2a_34 e :=
  identified_iff check_13543cb89a2a_34 e
example : tests check_13543cb89a2a_34 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
