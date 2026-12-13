import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第四十条（节选）　各级人民政府和有关部门及个人违反本条例规定，有下列行为之一的，由上级机关或者监察机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_0d34c929c5ad_40 : Rule :=
  ⟨"各级人民政府和有关部门及个人违反本条例规定，有下列行为之一的，由上级机关或者监察机关责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_0d34c929c5ad_40 (e : Evidence) :
    (review check_0d34c929c5ad_40 e = .supervisorBranch ∨ review check_0d34c929c5ad_40 e = .otherBranch) ↔
      identified check_0d34c929c5ad_40 e :=
  identified_iff check_0d34c929c5ad_40 e
example : tests check_0d34c929c5ad_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第四十一条（节选）　公共文化设施管理单位违反本条例，有下列行为之一的，其主管部门责令限期改正；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_0d34c929c5ad_41 : Rule :=
  ⟨"公共文化设施管理单位违反本条例，有下列行为之一的，其主管部门责令限期改正；造成严重后果的，", none, "依法给予处分"⟩
theorem rule_0d34c929c5ad_41 (e : Evidence) :
    (review check_0d34c929c5ad_41 e = .supervisorBranch ∨ review check_0d34c929c5ad_41 e = .otherBranch) ↔
      identified check_0d34c929c5ad_41 e :=
  identified_iff check_0d34c929c5ad_41 e
example : tests check_0d34c929c5ad_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
