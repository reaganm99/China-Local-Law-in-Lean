import Std

/- 《山西省慈善事业促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
-/

namespace LocalLaw.«山西省».«本级».«山西省慈善事业促进条例»

/- 原文
第十七条　慈善组织自设立登记或者认定时起，可以凭标注慈善组织属性的登记证书向财政部门申领公益事业捐赠票据。
-/

/- 慈善组织申领公益事业捐赠票据。自设立登记或认定时起，凭标注慈善组织属性的登记证书向财政部门申领 -/
def mayApplyForDonationReceipts
    (registered recognized certificateMarked : Bool) : Bool :=
  (registered || recognized) && certificateMarked

theorem recognized_may_apply (registered : Bool) :
    mayApplyForDonationReceipts registered true true = true := by
  cases registered <;> rfl

example : mayApplyForDonationReceipts true false true = true := rfl
example : mayApplyForDonationReceipts false true false = false := rfl
example : mayApplyForDonationReceipts false false true = false := rfl

/- 原文
第二十条　省人民政府设立"山西慈善奖"，每两年表彰一次。
设区的市、县（市、区）人民政府根据国家和省有关规定，对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织给予表彰。
受到县级以上人民政府慈善事业相关表彰奖励的个人，因本人或者家庭生活遇到困难的，民政部门或者慈善组织应当优先给予救助。
-/

/- 个人优先救助。个人获县级以上人民政府慈善事业相关表彰奖励，且本人或家庭生活困难，民政部门或慈善组织应当优先给予救助 -/
def hasPriorityForRelief
    (individual awardedByCountyOrAbove ownHardship familyHardship : Bool) : Bool :=
  individual && awardedByCountyOrAbove && (ownHardship || familyHardship)

theorem recognized_person_with_family_hardship_has_priority (ownHardship : Bool) :
    hasPriorityForRelief true true ownHardship true = true := by
  cases ownHardship <;> rfl

example : hasPriorityForRelief true true true false = true := rfl
example : hasPriorityForRelief true false false true = false := rfl
example : hasPriorityForRelief true true false false = false := rfl

end LocalLaw.«山西省».«本级».«山西省慈善事业促进条例»
