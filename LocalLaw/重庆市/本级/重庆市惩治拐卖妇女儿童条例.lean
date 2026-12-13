import Std

/- 《重庆市惩治拐卖妇女儿童条例》
重庆市人民代表大会常务委员会 · 索引公布日 2011-11-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
-/

namespace LocalLaw.«重庆市».«本级».«重庆市惩治拐卖妇女儿童条例»

/- 原文
第十二条　拐卖妇女、儿童的违法所得和为拐卖妇女、儿童违法犯罪活动提供的财物一律没收。
-/

/- 没收范围。拐卖妇女儿童违法所得、为相关违法犯罪活动提供财物均没收。 -/
def traffickingAssetForfeiture (illegalTraffickingProceeds propertyProvidedForTrafficking : Bool) : Bool :=
  illegalTraffickingProceeds || propertyProvidedForTrafficking
theorem traffickingAssetForfeitureIff (illegalTraffickingProceeds propertyProvidedForTrafficking : Bool) :
    traffickingAssetForfeiture illegalTraffickingProceeds propertyProvidedForTrafficking = true ↔
    illegalTraffickingProceeds = true ∨ propertyProvidedForTrafficking = true := by
  simp [traffickingAssetForfeiture, Bool.or_eq_true]
example : traffickingAssetForfeiture false true = true := by decide
example : traffickingAssetForfeiture false false = false := by decide

/- 原文
第二十二条　公安机关依照本条例实施行政处罚和依法采取的行政强制措施按照《中华人民共和国行政处罚法》规定的程序进行。
-/

/- 行政处罚与强制程序。公安机关依条例作行政处罚或依法作行政强制，须依行政处罚法程序。 -/
def antiTraffickingAdministrativeProcedure (publicSecurityAuthority coveredPenaltyOrEnforcementMeasure followsAdministrativePenaltyLawProcedure : Bool) : Bool :=
  !(publicSecurityAuthority && coveredPenaltyOrEnforcementMeasure) || (followsAdministrativePenaltyLawProcedure)
theorem antiTraffickingAdministrativeProcedureRequired (followsAdministrativePenaltyLawProcedure : Bool) :
    antiTraffickingAdministrativeProcedure true true followsAdministrativePenaltyLawProcedure = true ↔ followsAdministrativePenaltyLawProcedure = true := by
  simp [antiTraffickingAdministrativeProcedure]
example : antiTraffickingAdministrativeProcedure true true true = true := by decide
example : antiTraffickingAdministrativeProcedure true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市惩治拐卖妇女儿童条例»
