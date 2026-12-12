import Std

/- 《苏州市湿地保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2026-02-02
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市湿地保护条例»

/- 原文
第十六条　除重要湿地外，符合下列条件之一的湿地，应当列入市级一般湿地名录：
（一）面积五十公顷以上的湿地；
（二）生物多样性丰富、野生动植物资源集中的湿地；
（三）饮用水水源地、水源涵养区、水土流失重点预防区等区域的湿地；
（四）具有代表性、稀有性或者独特性的湿地。
除重要湿地和市级一般湿地外，面积超过八公顷且具有显著生态功能的湿地应当列入县级一般湿地名录。
-/

/- 第十六条市级、县级一般湿地名录。非重要湿地满足四类市级条件之一应列入市级名录；排除重要湿地和市级一般湿地后，面积超过八公顷且具有显著生态功能的应列入县级名录。 -/
def mustListMunicipalWetland (important : Bool) (areaSquareMetres : Nat)
    (richBiodiversity concentratedWildlife inProtectedArea representativeRareOrDistinctive : Bool) :
    Bool :=
  !important &&
    (decide (500000 ≤ areaSquareMetres) || (richBiodiversity && concentratedWildlife) ||
      inProtectedArea || representativeRareOrDistinctive)

def mustListCountyWetland (important municipalGeneral : Bool) (areaSquareMetres : Nat)
    (significantEcologicalFunction : Bool) : Bool :=
  !important && !municipalGeneral && decide (80000 < areaSquareMetres) &&
    significantEcologicalFunction

theorem importantWetlandExcludedFromGeneralLists
    (area : Nat) (rich concentrated protectedArea distinctive municipal significant : Bool) :
    mustListMunicipalWetland true area rich concentrated protectedArea distinctive = false ∧
      mustListCountyWetland true municipal area significant = false := by
  constructor <;> rfl

example : mustListMunicipalWetland false 500000 false false false false = true := by decide
example : mustListMunicipalWetland false 499999 true false false false = false := by decide
example : mustListCountyWetland false false 80001 true = true := by decide
example : mustListCountyWetland false false 80000 true = false := by decide
example : mustListCountyWetland false true 80001 true = false := by decide

/- 原文
第十九条　除因防洪、航道、港口或者其他水工程占用河道管理范围内的湿地外，经依法批准占用市级一般湿地、县级一般湿地的单位应当根据当地自然条件编制湿地保护方案，按照先补后占、占补平衡的原则，恢复或者重建与所占用湿地面积和质量相当的湿地。
-/

/- 第十九条占用一般湿地的保护与占补义务。经依法批准占用市级或县级一般湿地的单位承担编制湿地保护方案和占补义务，但因防洪、航道、港口或其他水工程占用河道管理范围内湿地的除外。 -/
def wetlandProtectionAndCompensationRequired
    (approved cityOrCountyGeneral riverManagementArea specifiedWaterProject : Bool) : Bool :=
  approved && cityOrCountyGeneral && !(riverManagementArea && specifiedWaterProject)

theorem approvedGeneralWetlandOutsideRiverAreaRequiresCompensation (waterProject : Bool) :
    wetlandProtectionAndCompensationRequired true true false waterProject = true := by
  rfl

example : wetlandProtectionAndCompensationRequired true true true false = true := by decide
example : wetlandProtectionAndCompensationRequired true true true true = false := by decide
example : wetlandProtectionAndCompensationRequired false true false false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市湿地保护条例»
