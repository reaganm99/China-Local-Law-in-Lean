import Std

/- 《连云港市养犬管理条例》
连云港市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市养犬管理条例»

/- 原文
第三十三条　从事犬只繁殖、销售、诊疗、美容、寄养、训练、展览等经营活动的，应当符合有关法律、法规规定的条件，依法办理市场主体注册登记、防疫、检疫等有关手续。
销售犬只的，应当如实记录犬只的品种、数量、来源和买受人信息，告知买受人本市养犬管理的相关规定。
任何单位和个人不得在住宅楼、办公楼内从事犬只经营活动。
从事犬只经营活动的，不得干扰他人正常生活，不得影响市容环境卫生。
-/

/- 犬只销售的记录和告知义务。销售者应如实记录犬只品种、数量、来源和买受人信息，并告知本市养犬管理相关规定。 -/
def dogSaleRecordsAndNoticeMet (selling truthfulBreed truthfulCount truthfulSource
    truthfulBuyer notified : Bool) : Bool :=
  !selling || (truthfulBreed && truthfulCount && truthfulSource && truthfulBuyer && notified)

theorem dogSaleRequiresSourceRecord :
    dogSaleRecordsAndNoticeMet true true true false true true = false := rfl

example : dogSaleRecordsAndNoticeMet true true true true true true = true := rfl
example : dogSaleRecordsAndNoticeMet true true true true true false = false := rfl

/- 原文
第四十四条　违反本条例规定，养犬人一年内受到三次罚款以上行政处罚的，由公安机关吊销养犬登记证。
-/

/- 一年内受到罚款以上行政处罚达到吊销门槛。在养犬人违反本条例的范围内，统计一年内罚款及更重的行政处罚次数，达到三次即满足公安机关吊销养犬登记证的条件。 -/
def dogRegistrationRevocationRequired (finesWithinYear higherPenaltiesWithinYear : Nat) : Bool :=
  decide (3 ≤ finesWithinYear + higherPenaltiesWithinYear)

theorem twoFinesAndOneHigherPenaltyReachThreshold :
    dogRegistrationRevocationRequired 2 1 = true := by decide

example : dogRegistrationRevocationRequired 3 0 = true := by decide
example : dogRegistrationRevocationRequired 1 1 = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市养犬管理条例»
