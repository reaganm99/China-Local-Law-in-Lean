import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第五十条（节选）　州、县（市）人民政府工作部门、国家机关及其工作人员违反本条例规定，在城乡社区治理工作中有下列行为之一的，由同级人民政府通报批评，予以纠正；情节较重的，由监察机关依法对直接负责的主管人员和其他直接责任人员给予处分：
处分对象与直接责任核对
-/
def check_d296dc6e4d52_50 : Rule :=
  ⟨"州、县（市）人民政府工作部门、国家机关及其工作人员违反本条例规定，在城乡社区治理工作中有下列行为之一的，由同级人民政府通报批评，予以纠正；情节较重的，由监察机关依法", none, "给予处分"⟩
theorem rule_d296dc6e4d52_50 (e : Evidence) :
    (review check_d296dc6e4d52_50 e = .supervisorBranch ∨ review check_d296dc6e4d52_50 e = .otherBranch) ↔
      identified check_d296dc6e4d52_50 e :=
  identified_iff check_d296dc6e4d52_50 e
example : tests check_d296dc6e4d52_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
