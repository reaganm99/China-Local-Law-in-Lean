import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第二十六条（节选）　国家机关、人民团体、事业单位、国有企业在限期拆除违法建筑决定载明的期限内未自行拆除或者申请拆除违法建筑，以及阻碍拆除违法建筑的，自然资源主管部门或者乡镇人民政府除依法强制拆除违法建筑外，应当提请有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_da4b94333363_26 : Rule :=
  ⟨"国家机关、人民团体、事业单位、国有企业在限期拆除违法建筑决定载明的期限内未自行拆除或者申请拆除违法建筑，以及阻碍拆除违法建筑的，自然资源主管部门或者乡镇人民政府除依法强制拆除违法建筑外，应当提请有权机关", none, "依法给予处分"⟩
theorem rule_da4b94333363_26 (e : Evidence) :
    (review check_da4b94333363_26 e = .supervisorBranch ∨ review check_da4b94333363_26 e = .otherBranch) ↔
      identified check_da4b94333363_26 e :=
  identified_iff check_da4b94333363_26 e
example : tests check_da4b94333363_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
