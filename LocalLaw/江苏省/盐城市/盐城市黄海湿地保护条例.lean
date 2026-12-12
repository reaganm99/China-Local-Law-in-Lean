import Std

/- 《盐城市黄海湿地保护条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市黄海湿地保护条例»

/- 原文
第三十条　市、县（市、区）人民政府应当建立生态保护补偿机制，对因黄海湿地保护致使合法权益受到损害的相关权利人，市或者县（市、区）人民政府应当依法给予补偿。
-/

/- 黄海湿地生态保护补偿。市、县（市、区）人民政府应当建立生态保护补偿机制。市或者县（市、区）人民政府依法给予补偿的情形包括保护黄海湿地致使有关权利人的合法权益受损。 -/
def wetlandCompensationDue (lawfulInterestHarmed causedByWetlandProtection : Bool) : Bool :=
  lawfulInterestHarmed && causedByWetlandProtection

theorem wetlandCompensationDue_iff (harmed caused : Bool) :
    wetlandCompensationDue harmed caused = true ↔ harmed = true ∧ caused = true := by
  cases harmed <;> cases caused <;> decide

example : wetlandCompensationDue true true = true := rfl
example : wetlandCompensationDue true false = false := rfl
example : wetlandCompensationDue false true = false := rfl

/- 原文
第三十六条　市、县（市、区）人民政府不动产登记机构登记含有黄海湿地的不动产，应当在不动产权证书上注明湿地面积、界址、保护级别等。
-/

/- 黄海湿地不动产权证书记载。市、县（市、区）人民政府不动产登记机构登记含有黄海湿地的不动产时，证书应当注明湿地面积、界址、保护级别等。定义检验条文列明的三项。 -/
def wetlandCertificateRequiredFields
    (containsWetland areaRecorded boundaryRecorded protectionLevelRecorded : Bool) : Bool :=
  !containsWetland || (areaRecorded && boundaryRecorded && protectionLevelRecorded)

theorem wetlandCertificateRequiredFields_iff (area boundary level : Bool) :
    wetlandCertificateRequiredFields true area boundary level = true ↔
      area = true ∧ boundary = true ∧ level = true := by
  cases area <;> cases boundary <;> cases level <;> decide

example : wetlandCertificateRequiredFields true true true true = true := rfl
example : wetlandCertificateRequiredFields true true false true = false := rfl
example : wetlandCertificateRequiredFields false false false false = true := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市黄海湿地保护条例»
