import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
原文节选
第三十六条（节选）　依据相关法律、法规及本条例规定，负有饮用水水源地保护职责的单位未依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_52659eff2075_36 : Rule :=
  ⟨"依据相关法律、法规及本条例规定，负有饮用水水源地保护职责的单位未依法履行职责的，", none, "依法给予处分"⟩
theorem rule_52659eff2075_36 (e : Evidence) :
    (review check_52659eff2075_36 e = .supervisorBranch ∨ review check_52659eff2075_36 e = .otherBranch) ↔
      identified check_52659eff2075_36 e :=
  identified_iff check_52659eff2075_36 e
example : tests check_52659eff2075_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
