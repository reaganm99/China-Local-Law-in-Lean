import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第二十二条（节选）　白云山保护区管理人员滥用职权、玩忽职守、徇私舞弊，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_2b25ea31b048_22 : Rule :=
  ⟨"白云山保护区管理人员滥用职权、玩忽职守、徇私舞弊，", none, "依法给予行政处分"⟩
theorem rule_2b25ea31b048_22 (e : Evidence) :
    (review check_2b25ea31b048_22 e = .supervisorBranch ∨ review check_2b25ea31b048_22 e = .otherBranch) ↔
      identified check_2b25ea31b048_22 e :=
  identified_iff check_2b25ea31b048_22 e
example : tests check_2b25ea31b048_22 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
