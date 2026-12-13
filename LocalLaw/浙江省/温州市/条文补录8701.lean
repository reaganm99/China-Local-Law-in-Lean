import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第二十二条（节选）　有关主管部门、相关单位及其工作人员不按本条例规定履行职责的，由其所在单位或者上级机关、监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b8aa228f2dde_22 : Rule :=
  ⟨"有关主管部门、相关单位及其工作人员不按本条例规定履行职责的，由其所在单位或者上级机关、监察机关", none, "依法给予处分"⟩
theorem rule_b8aa228f2dde_22 (e : Evidence) :
    (review check_b8aa228f2dde_22 e = .supervisorBranch ∨ review check_b8aa228f2dde_22 e = .otherBranch) ↔
      identified check_b8aa228f2dde_22 e :=
  identified_iff check_b8aa228f2dde_22 e
example : tests check_b8aa228f2dde_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
