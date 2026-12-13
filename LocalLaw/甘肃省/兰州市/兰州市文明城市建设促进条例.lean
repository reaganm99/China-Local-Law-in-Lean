import Std

/- 《兰州市文明城市建设促进条例》
兰州市人民代表大会常务委员会 · 索引公布日 2025-08-13，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市文明城市建设促进条例»

/- 原文
第三十九条　倡导鼓励个人依法无偿献血，自愿捐献造血干细胞、人体组织和器官。
-/

/- 无偿献血和自愿捐献倡议。倡导鼓励个人依法无偿献血及自愿捐献条列人体材料 -/
def voluntaryDonationsSupported (individual lawful bloodDonation unpaid listedDonation voluntary : Bool) : Bool :=
  individual && lawful && ((bloodDonation && unpaid) || (listedDonation && voluntary))

theorem voluntaryDonationsSupportedBoundary :
    voluntaryDonationsSupported true true true true true true = true ∧ voluntaryDonationsSupported true false true true true true = false := by decide

example : voluntaryDonationsSupported true true true true true true = true := by decide
example : voluntaryDonationsSupported true false true true true true = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市文明城市建设促进条例»
