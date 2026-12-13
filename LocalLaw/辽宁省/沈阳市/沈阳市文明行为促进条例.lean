import Std

/- 《沈阳市文明行为促进条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c8a134510895
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市文明行为促进条例»

/- 原文
第十九条　倡导和鼓励公民无偿献血和自愿捐献造血干细胞、遗体、人体器官。
无偿献血的公民及其配偶、父母和子女临床需要用血的，按照有关规定可以享受免交或者减交相关费用的待遇。
-/

/- 无偿献血人及其配偶、父母、子女申请相关费用减免的行政待遇。临床用血需要与有关规定允许减免均由外部事实输入，待遇为可依规享受。 -/
inductive FeeReliefRelation where
  | donor | spouse | parent | child | other

def feeReliefAvailable (relation : FeeReliefRelation)
    (unpaidDonation clinicalNeed regulationsAllow : Bool) : Bool :=
  let covered := match relation with
    | .donor | .spouse | .parent | .child => true
    | .other => false
  covered && unpaidDonation && clinicalNeed && regulationsAllow

theorem clinical_need_required_for_fee_relief (relation : FeeReliefRelation) (donation permitted : Bool) :
    feeReliefAvailable relation donation false permitted = false := by
  cases relation <;> simp [feeReliefAvailable]

example : feeReliefAvailable .parent true true true = true := by decide
example : feeReliefAvailable .other true true true = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市文明行为促进条例»
