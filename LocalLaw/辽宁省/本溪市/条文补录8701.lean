import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《本溪市森林采伐更新管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d763892b84d6a
原文节选
第二十二条（节选）　违反本条例规定，国有林业企业事业单位未履行保护培育森林资源义务、未编制森林经营方案或未按照批准的森林经营方案开展森林经营活动的，由县级以上人民政府林业主管部门责令限期改正，对直接负责的主管人员和其他直接负责人员依法给予处分。
处分对象与直接责任核对
-/
def check_fcf47e6b22a1_22 : Rule :=
  ⟨"违反本条例规定，国有林业企业事业单位未履行保护培育森林资源义务、未编制森林经营方案或未按照批准的森林经营方案开展森林经营活动的，由县级以上人民政府林业主管部门责令限期改正，", none, "依法给予处分"⟩
theorem rule_fcf47e6b22a1_22 (e : Evidence) :
    (review check_fcf47e6b22a1_22 e = .supervisorBranch ∨ review check_fcf47e6b22a1_22 e = .otherBranch) ↔
      identified check_fcf47e6b22a1_22 e :=
  identified_iff check_fcf47e6b22a1_22 e
example : tests check_fcf47e6b22a1_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
