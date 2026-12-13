import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第四十条（节选）　市、县两级人民政府有关主管部门及其工作人员，在客家文化保护工作中未按照有关法律、法规和本条例规定履行相关职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_c731c0733e39_40 : Rule :=
  ⟨"市、县两级人民政府有关主管部门及其工作人员，在客家文化保护工作中未按照有关法律、法规和本条例规定履行相关职责，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_c731c0733e39_40 (e : Evidence) :
    (review check_c731c0733e39_40 e = .supervisorBranch ∨ review check_c731c0733e39_40 e = .otherBranch) ↔
      identified check_c731c0733e39_40 e :=
  identified_iff check_c731c0733e39_40 e
example : tests check_c731c0733e39_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第四十六条（节选）　违反本条例规定，县人民政府和有关主管部门及其工作人员不履行监督管理职责，发现违法行为不查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_2a2e8e301f15_46 : Rule :=
  ⟨"违反本条例规定，县人民政府和有关主管部门及其工作人员不履行监督管理职责，发现违法行为不查处，或者有其他玩忽职守、滥用职权、徇私舞弊行为的，由其所在单位或者上级主管部门、监察机关责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_2a2e8e301f15_46 (e : Evidence) :
    (review check_2a2e8e301f15_46 e = .supervisorBranch ∨ review check_2a2e8e301f15_46 e = .otherBranch) ↔
      identified check_2a2e8e301f15_46 e :=
  identified_iff check_2a2e8e301f15_46 e
example : tests check_2a2e8e301f15_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
