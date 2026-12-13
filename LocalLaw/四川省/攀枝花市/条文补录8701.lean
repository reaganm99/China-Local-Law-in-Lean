import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《四川攀枝花苏铁国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a
原文节选
第二十六条（节选）　国家机关及其工作人员未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的，由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b63c04058019_26 : Rule :=
  ⟨"国家机关及其工作人员未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的，由有关部门责令改正，", none, "依法给予处分"⟩
theorem rule_b63c04058019_26 (e : Evidence) :
    (review check_b63c04058019_26 e = .supervisorBranch ∨ review check_b63c04058019_26 e = .otherBranch) ↔
      identified check_b63c04058019_26 e :=
  identified_iff check_b63c04058019_26 e
example : tests check_b63c04058019_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第六十八条（节选）　国家机关及其工作人员未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的，由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_bfeb50896226_68 : Rule :=
  ⟨"国家机关及其工作人员未履行本条例规定职责，有玩忽职守、滥用职权、徇私舞弊行为的，由有关部门责令改正，", none, "依法给予处分"⟩
theorem rule_bfeb50896226_68 (e : Evidence) :
    (review check_bfeb50896226_68 e = .supervisorBranch ∨ review check_bfeb50896226_68 e = .otherBranch) ↔
      identified check_bfeb50896226_68 e :=
  identified_iff check_bfeb50896226_68 e
example : tests check_bfeb50896226_68 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
