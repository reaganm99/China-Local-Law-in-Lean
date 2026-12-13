import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第三十三条（节选）　市容环境卫生主管部门、有关部门及其工作人员有下列行为的，由其所在单位、上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_8af785fc3947_33 : Rule :=
  ⟨"市容环境卫生主管部门、有关部门及其工作人员有下列行为的，由其所在单位、上级主管机关或者监察机关", none, "依法给予处分"⟩
theorem rule_8af785fc3947_33 (e : Evidence) :
    (review check_8af785fc3947_33 e = .supervisorBranch ∨ review check_8af785fc3947_33 e = .otherBranch) ↔
      identified check_8af785fc3947_33 e :=
  identified_iff check_8af785fc3947_33 e
example : tests check_8af785fc3947_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
