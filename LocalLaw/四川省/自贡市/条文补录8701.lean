import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《自贡市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603
原文节选
第二十一条（节选）　违反本条例规定，生态环境、农业农村等有关部门及其工作人员未履行职责或者徇私舞弊、玩忽职守、滥用职权的，由其所在单位或者上级机关、监察机关责令改正，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_a80637c54d00_21 : Rule :=
  ⟨"违反本条例规定，生态环境、农业农村等有关部门及其工作人员未履行职责或者徇私舞弊、玩忽职守、滥用职权的，由其所在单位或者上级机关、监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_a80637c54d00_21 (e : Evidence) :
    (review check_a80637c54d00_21 e = .supervisorBranch ∨ review check_a80637c54d00_21 e = .otherBranch) ↔
      identified check_a80637c54d00_21 e :=
  identified_iff check_a80637c54d00_21 e
example : tests check_a80637c54d00_21 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
