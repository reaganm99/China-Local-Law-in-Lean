import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十六条（节选）　国家机关及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_73fb3fb68f61_36 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中玩忽职守、滥用职权、徇私舞弊，由有权机关", none, "依法给予处分"⟩
theorem rule_73fb3fb68f61_36 (e : Evidence) :
    (review check_73fb3fb68f61_36 e = .supervisorBranch ∨ review check_73fb3fb68f61_36 e = .otherBranch) ↔
      identified check_73fb3fb68f61_36 e :=
  identified_iff check_73fb3fb68f61_36 e
example : tests check_73fb3fb68f61_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
