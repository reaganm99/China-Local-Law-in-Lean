import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十一条（节选）　产品质量监督部门超过规定数量抽取样品的，由上级产品质量监督部门或者监察机关责令退还；给生产者、销售者造成损失的，应当承担赔偿责任；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_d5e72f3df432_41 : Rule :=
  ⟨"产品质量监督部门超过规定数量抽取样品的，由上级产品质量监督部门或者监察机关责令退还；给生产者、销售者造成损失的，应当承担赔偿责任；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_d5e72f3df432_41 (e : Evidence) :
    (review check_d5e72f3df432_41 e = .supervisorBranch ∨ review check_d5e72f3df432_41 e = .otherBranch) ↔
      identified check_d5e72f3df432_41 e :=
  identified_iff check_d5e72f3df432_41 e
example : tests check_d5e72f3df432_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
