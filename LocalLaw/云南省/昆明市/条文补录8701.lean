import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十九条（节选）　负责审批政府投资项目的机关违反本条例规定，对不符合强制性节能标准的项目予以批准建设的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_961704906fb9_39 : Rule :=
  ⟨"负责审批政府投资项目的机关违反本条例规定，对不符合强制性节能标准的项目予以批准建设的，", none, "依法给予处分"⟩
theorem rule_961704906fb9_39 (e : Evidence) :
    (review check_961704906fb9_39 e = .supervisorBranch ∨ review check_961704906fb9_39 e = .otherBranch) ↔
      identified check_961704906fb9_39 e :=
  identified_iff check_961704906fb9_39 e
example : tests check_961704906fb9_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
