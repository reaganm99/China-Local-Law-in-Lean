import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《德州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
原文节选
第十八条（节选）　违反本条例规定，公务活动用餐承办方在公务活动中造成明显餐饮浪费的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7762918f51a3_18 : Rule :=
  ⟨"违反本条例规定，公务活动用餐承办方在公务活动中造成明显餐饮浪费的，", none, "依法给予处分"⟩
theorem rule_7762918f51a3_18 (e : Evidence) :
    (review check_7762918f51a3_18 e = .supervisorBranch ∨ review check_7762918f51a3_18 e = .otherBranch) ↔
      identified check_7762918f51a3_18 e :=
  identified_iff check_7762918f51a3_18 e
example : tests check_7762918f51a3_18 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
