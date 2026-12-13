import Std

/- 《芜湖市建筑垃圾管理条例》
芜湖市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
-/

namespace LocalLaw.«安徽省».«芜湖市».«芜湖市建筑垃圾管理条例»

/- 原文
第三十一条　建筑垃圾中危险废物的管理，有关法律、法规另有规定的，从其规定。
-/

/- 建筑垃圾中危险废物管理的规范选择。有关法律、法规另有规定时，适用该规定。 -/
def separateProvisionGoverns
    (hazardousWasteInConstructionWaste hasSeparateProvision : Bool) : Bool :=
  hazardousWasteInConstructionWaste && hasSeparateProvision

theorem separate_provision_governs_hazardous_waste :
    separateProvisionGoverns true true = true := rfl

example : separateProvisionGoverns true true = true := by decide
example : separateProvisionGoverns true false = false := by decide
example : separateProvisionGoverns false true = false := by decide

end LocalLaw.«安徽省».«芜湖市».«芜湖市建筑垃圾管理条例»
