import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第五十五条（节选）　滥用职权阻挠、限制、压制科学技术研究开发活动，或者利用职权打压、排挤、刁难科学技术人员的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_84f95c50e780_55 : Rule :=
  ⟨"滥用职权阻挠、限制、压制科学技术研究开发活动，或者利用职权打压、排挤、刁难科学技术人员的，", none, "依法给予处分"⟩
theorem rule_84f95c50e780_55 (e : Evidence) :
    (review check_84f95c50e780_55 e = .supervisorBranch ∨ review check_84f95c50e780_55 e = .otherBranch) ↔
      identified check_84f95c50e780_55 e :=
  identified_iff check_84f95c50e780_55 e
example : tests check_84f95c50e780_55 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
