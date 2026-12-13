import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《新疆维吾尔自治区实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6cfece8c2d25
原文节选
第八条（节选）　献血管理机构对公民交纳的用血互助金无故拖延不退的，由县级以上卫生行政部门责令限期退还；逾期不退还的，对其直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_eca7fd3c7a87_8 : Rule :=
  ⟨"献血管理机构对公民交纳的用血互助金无故拖延不退的，由县级以上卫生行政部门责令限期退还；逾期不退还的，", none, "依法给予行政处分"⟩
theorem rule_eca7fd3c7a87_8 (e : Evidence) :
    (review check_eca7fd3c7a87_8 e = .supervisorBranch ∨ review check_eca7fd3c7a87_8 e = .otherBranch) ↔
      identified check_eca7fd3c7a87_8 e :=
  identified_iff check_eca7fd3c7a87_8 e
example : tests check_eca7fd3c7a87_8 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
