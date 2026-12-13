import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第三十七条（节选）　违反本条例第九条第一款规定，未履行报告义务造成严重后果的，由上级主管部门或者所在单位对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3b7ebb80b7b3_37 : Rule :=
  ⟨"违反本条例第九条第一款规定，未履行报告义务造成严重后果的，由上级主管部门或者所在单位", none, "依法给予处分"⟩
theorem rule_3b7ebb80b7b3_37 (e : Evidence) :
    (review check_3b7ebb80b7b3_37 e = .supervisorBranch ∨ review check_3b7ebb80b7b3_37 e = .otherBranch) ↔
      identified check_3b7ebb80b7b3_37 e :=
  identified_iff check_3b7ebb80b7b3_37 e
example : tests check_3b7ebb80b7b3_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
