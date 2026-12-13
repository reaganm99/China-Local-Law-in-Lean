import Std

/- 《银川市文明行为促进条例》
银川市人民代表大会常务委员会 · 索引公布日 2021-08-02，施行日 2021-08-02
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市文明行为促进条例»

/- 原文
第十八条　鼓励和支持公民无偿献血、捐献造血干细胞、遗体、人体器官（组织）。
-/

/- 无偿捐献的倡导。鼓励和支持公民无偿献血以及捐献造血干细胞、遗体、人体器官或组织。 -/
inductive CivicDonation where
  | blood | hematopoieticStemCells | body | organ | tissue | other

def civicDonationEncouraged (citizen unpaid : Bool) (kind : CivicDonation) : Bool :=
  citizen && unpaid && (match kind with
    | .other => false
    | _ => true)

theorem unpaidOrganDonationIsEncouraged :
    civicDonationEncouraged true true .organ = true := by decide

example : civicDonationEncouraged true true .blood = true := by decide
example : civicDonationEncouraged true false .organ = false := by decide
example : civicDonationEncouraged true true .other = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市文明行为促进条例»
