import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第四十五条（节选）　因管理不善、违规审批、违规建设等造成淮阳龙湖自然资源、生态环境或者历史文化资源受到破坏的，由市、淮阳区人民政府责令责任单位限期整改，对直接负责的主管人员和其他直接责任人员，依法给予处分；
处分对象与直接责任核对
-/
def check_9205a9b4e796_45 : Rule :=
  ⟨"因管理不善、违规审批、违规建设等造成淮阳龙湖自然资源、生态环境或者历史文化资源受到破坏的，由市、淮阳区人民政府责令责任单位限期整改，", none, "依法给予处分"⟩
theorem rule_9205a9b4e796_45 (e : Evidence) :
    (review check_9205a9b4e796_45 e = .supervisorBranch ∨ review check_9205a9b4e796_45 e = .otherBranch) ↔
      identified check_9205a9b4e796_45 e :=
  identified_iff check_9205a9b4e796_45 e
example : tests check_9205a9b4e796_45 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
