import Std

/- 《山西省律师执业条例》
山西省人民代表大会常务委员会 · 索引公布日 2000-09-27
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
-/

namespace LocalLaw.«山西省».«本级».«山西省律师执业条例»

/- 原文
第十一条　律师承办业务，由律师事务所统一接受委托，签订书面委托合同。当事人指明律师的，律师事务所一般应当予以满足。
律师承办业务，由律师事务所依照国家规定的收费项目统一收费，收费标准除政府定价和政府指导价外，其余由双方协商确定。律师事务所不得收取国家规定项目之外的费用。
律师承办业务，应当出示律师执业证书、律师事务所专用介绍信、当事人委托书等相关证件。
-/

/- 第二款收费规则。收费须属于国家规定项目并由律师事务所统一收取，政府定价和政府指导价之外须双方协商 -/
def lawyerFeeComplies (listed collectedByFirm governmentPrice guidedPrice negotiated : Bool) : Bool :=
  listed && collectedByFirm && (governmentPrice || guidedPrice || negotiated)

theorem unlistedFeeFails (firm government guided negotiated : Bool) :
    lawyerFeeComplies false firm government guided negotiated = false := by
  rfl

example : lawyerFeeComplies true true false false true = true := by decide
example : lawyerFeeComplies true true false false false = false := by decide

/- 原文
第二十八条　任何单位和公民都有权向律师事务所、律师协会或者司法行政部门检举律师在执业中的违法违纪行为，受理机关和组织应当依法查处并在三个月内予以答复。
-/

/- 检举答复。受理机关或组织应依法查处并在三个月内答复 -/
def complaintHandlingComplies (lawfullyHandled : Bool) (replyMonths : Nat) : Prop :=
  lawfullyHandled = true ∧ replyMonths ≤ 3

theorem lawfulHandlingRequired {months : Nat}
    (h : complaintHandlingComplies false months) : False := by
  cases h.1

example : complaintHandlingComplies true 3 := by
  unfold complaintHandlingComplies
  decide
example : ¬ complaintHandlingComplies true 4 := by
  unfold complaintHandlingComplies
  decide

end LocalLaw.«山西省».«本级».«山西省律师执业条例»
