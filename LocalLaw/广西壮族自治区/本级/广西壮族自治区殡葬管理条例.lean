import Std

/- 《广西壮族自治区殡葬管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-05-26，施行日 2021-05-26
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区殡葬管理条例»

/- 原文
第十条　死亡者的遗体在殡仪馆的存放期不得超过7日。遗体需要延期存放的，应当在存放之日起7日内向殡仪馆办理申请延期存放手续，延期存放期不得超过30日；因特殊情况延期存放期需超过30日的，须经殡仪馆所在地民政部门批准。遗体延期存放费用由延期存放申请人支付。
凡不按前款规定办理延期存放批准手续的，殡仪馆应当将遗体在准予存放期限期满后火化。
-/

/- 遗体延期存放手续。需要延长存放时，申请须在存放之日起七日内提出；延期超过三十日还须有特殊情况并获所在地民政部门批准。 -/
def storageExtensionMeetsConditions (applicationDay extensionDays : Nat)
    (specialCircumstances localCivilAffairsApproved : Prop) : Prop :=
  applicationDay ≤ 7 ∧
    (extensionDays ≤ 30 ∨ (specialCircumstances ∧ localCivilAffairsApproved))

theorem longStorageRequiresApproval
    {applicationDay extensionDays : Nat} {specialCircumstances localCivilAffairsApproved : Prop}
    (long : 30 < extensionDays)
    (valid : storageExtensionMeetsConditions applicationDay extensionDays
      specialCircumstances localCivilAffairsApproved) : localCivilAffairsApproved := by
  rcases valid.2 with ordinary | exceptional
  · exact False.elim (Nat.not_lt_of_ge ordinary long)
  · exact exceptional.2

example : storageExtensionMeetsConditions 7 30 False False := by
  unfold storageExtensionMeetsConditions
  decide

example : ¬ storageExtensionMeetsConditions 7 31 True False := by
  unfold storageExtensionMeetsConditions
  decide

example : ¬ storageExtensionMeetsConditions 8 31 True True := by
  unfold storageExtensionMeetsConditions
  decide

/- 原文
第二十二条　严格限制公墓墓穴占地面积和使用年限。公墓内埋葬骨灰的墓穴用地面积不得超过1平方米，埋葬遗体的墓穴用地面积不得超过3平方米。公墓墓穴使用期限以20年为一个周期，逾期需保留的，应当重新办理使用手续。
-/

/- 公墓墓穴面积和续用。以平方厘米表示面积。骨灰墓穴上限为一平方米，遗体墓穴上限为三平方米；超过二十年周期仍需保留时应重新办理使用手续。 -/
def cemeteryPlotMeetsConditions (ashes : Bool) (squareCentimeters years : Nat)
    (renewed : Prop) : Prop :=
  squareCentimeters ≤ (if ashes then 10000 else 30000) ∧
    (years ≤ 20 ∨ renewed)

theorem retentionAfterCycleRequiresRenewal
    {ashes : Bool} {squareCentimeters years : Nat} {renewed : Prop}
    (expired : 20 < years)
    (valid : cemeteryPlotMeetsConditions ashes squareCentimeters years renewed) :
    renewed := by
  rcases valid.2 with withinCycle | renewal
  · exact False.elim (Nat.not_lt_of_ge withinCycle expired)
  · exact renewal

example : cemeteryPlotMeetsConditions true 10000 20 False := by
  unfold cemeteryPlotMeetsConditions
  decide

example : ¬ cemeteryPlotMeetsConditions true 10001 20 False := by
  unfold cemeteryPlotMeetsConditions
  decide

example : ¬ cemeteryPlotMeetsConditions false 30000 21 False := by
  unfold cemeteryPlotMeetsConditions
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区殡葬管理条例»
