import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第三十六条（节选）　公园管理单位违反本条例规定，不履行管理职责和相关管理规定的，由城市管理主管部门责令限期整改；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_946653ca0774_36 : Rule :=
  ⟨"公园管理单位违反本条例规定，不履行管理职责和相关管理规定的，由城市管理主管部门责令限期整改；情节严重的，", none, "依法给予处分"⟩
theorem rule_946653ca0774_36 (e : Evidence) :
    (review check_946653ca0774_36 e = .supervisorBranch ∨ review check_946653ca0774_36 e = .otherBranch) ↔
      identified check_946653ca0774_36 e :=
  identified_iff check_946653ca0774_36 e
example : tests check_946653ca0774_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《怀化市平安建设源头治理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570
原文节选
第七条（节选）　有关单位及工作人员不履行平安建设源头治理职责的，或者在平安建设源头治理工作中玩忽职守、滥用职权、徇私舞弊的，由相关机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a5249065f86b_7 : Rule :=
  ⟨"有关单位及工作人员不履行平安建设源头治理职责的，或者在平安建设源头治理工作中玩忽职守、滥用职权、徇私舞弊的，由相关机关", none, "依法给予处分"⟩
theorem rule_a5249065f86b_7 (e : Evidence) :
    (review check_a5249065f86b_7 e = .supervisorBranch ∨ review check_a5249065f86b_7 e = .otherBranch) ↔
      identified check_a5249065f86b_7 e :=
  identified_iff check_a5249065f86b_7 e
example : tests check_a5249065f86b_7 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
