import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第二十九条（节选）　违反本条例第七条第二款规定，改变国有工业遗产保护单位事业性收入用途的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_50efdab57984_29 : Rule :=
  ⟨"违反本条例第七条第二款规定，改变国有工业遗产保护单位事业性收入用途的，", none, "依法给予行政处分"⟩
theorem rule_50efdab57984_29 (e : Evidence) :
    (review check_50efdab57984_29 e = .supervisorBranch ∨ review check_50efdab57984_29 e = .otherBranch) ↔
      identified check_50efdab57984_29 e :=
  identified_iff check_50efdab57984_29 e
example : tests check_50efdab57984_29 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第三十五条（节选）　各级人民政府及其工作人员不履行工业遗产保护职责，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_50efdab57984_35 : Rule :=
  ⟨"各级人民政府及其工作人员不履行工业遗产保护职责，", none, "依法给予行政处分"⟩
theorem rule_50efdab57984_35 (e : Evidence) :
    (review check_50efdab57984_35 e = .supervisorBranch ∨ review check_50efdab57984_35 e = .otherBranch) ↔
      identified check_50efdab57984_35 e :=
  identified_iff check_50efdab57984_35 e
example : tests check_50efdab57984_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
