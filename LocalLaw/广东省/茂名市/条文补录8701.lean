import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《茂名市露天矿生态公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb
原文节选
第四十六条（节选）　市、茂南区人民政府，相关主管部门和生态公园管理机构，违反本条例规定，不依法履行职责，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1bec510dfbeb_46 : Rule :=
  ⟨"市、茂南区人民政府，相关主管部门和生态公园管理机构，违反本条例规定，不依法履行职责，", none, "依法给予处分"⟩
theorem rule_1bec510dfbeb_46 (e : Evidence) :
    (review check_1bec510dfbeb_46 e = .supervisorBranch ∨ review check_1bec510dfbeb_46 e = .otherBranch) ↔
      identified check_1bec510dfbeb_46 e :=
  identified_iff check_1bec510dfbeb_46 e
example : tests check_1bec510dfbeb_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
