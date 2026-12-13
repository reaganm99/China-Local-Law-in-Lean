import Std

/- 《淮南市文明行为促进条例》
淮南市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市文明行为促进条例»

/- 原文
第十四条　鼓励无偿献血和自愿捐献造血干细胞、遗体或者遗体器官，对捐献者及其配偶和直系亲属在临床用血、造血干细胞移植等方面，依法给予优先或者优惠待遇。
-/

/- 条文列明的优先或者优惠待遇对象的关系范围。。以存在符合法定范围的捐献者为前提，捐献者本人、配偶和直系亲属属于条文所列对象。具体待遇仍须依法确定。 -/
inductive RelationshipToDonor where
  | donor | spouse | linealRelative | other
def withinListedTreatmentGroup (qualifyingDonor : Bool) : RelationshipToDonor → Bool
  | .other => false
  | _ => qualifyingDonor
theorem donorSpouseWithinListedGroup :
    withinListedTreatmentGroup true .spouse = true := rfl
example : withinListedTreatmentGroup true .linealRelative = true := rfl
example : withinListedTreatmentGroup true .other = false := rfl
example : withinListedTreatmentGroup false .donor = false := rfl

end LocalLaw.«安徽省».«淮南市».«淮南市文明行为促进条例»
