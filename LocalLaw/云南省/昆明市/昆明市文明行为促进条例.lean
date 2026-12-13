import Std

/- 《昆明市文明行为促进条例》
昆明市人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市文明行为促进条例»

/- 原文
第十一条　鼓励无偿献血和依法自愿捐献造血干细胞、遗体及人体组织器官。
-/

/- 行政倡导。鼓励无偿献血及依法自愿捐献造血干细胞、遗体和器官组织。 -/
def voluntaryCivicDonation11 (unpaidBlood stemCells bodyOrTissues lawful voluntary : Bool) : Bool := (unpaidBlood || stemCells || bodyOrTissues) && lawful && voluntary
theorem voluntaryCivicDonation11Positive : voluntaryCivicDonation11 false false true true true = true := rfl
example : voluntaryCivicDonation11 false false true true true = true := rfl
example : voluntaryCivicDonation11 false false true true false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市文明行为促进条例»
