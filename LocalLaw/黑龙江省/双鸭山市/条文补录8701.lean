import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第三十三条（节选）　国家机关及其工作人员在文明行为促进工作中不依法履行职责的，由有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_bfd708fa97c9_33 : Rule :=
  ⟨"国家机关及其工作人员在文明行为促进工作中不依法履行职责的，由有关机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_bfd708fa97c9_33 (e : Evidence) :
    (review check_bfd708fa97c9_33 e = .supervisorBranch ∨ review check_bfd708fa97c9_33 e = .otherBranch) ↔
      identified check_bfd708fa97c9_33 e :=
  identified_iff check_bfd708fa97c9_33 e
example : tests check_bfd708fa97c9_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第二十七条（节选）　有关行政主管部门工作人员违反本条例规定，未依法履行监管职责，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b9de4df9ca9e_27 : Rule :=
  ⟨"有关行政主管部门工作人员违反本条例规定，未依法履行监管职责，由有关机关", none, "依法给予处分"⟩
theorem rule_b9de4df9ca9e_27 (e : Evidence) :
    (review check_b9de4df9ca9e_27 e = .supervisorBranch ∨ review check_b9de4df9ca9e_27 e = .otherBranch) ↔
      identified check_b9de4df9ca9e_27 e :=
  identified_iff check_b9de4df9ca9e_27 e
example : tests check_b9de4df9ca9e_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
