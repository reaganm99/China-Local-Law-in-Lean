import Std

/- 《无锡市地名管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2023-12-12
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市地名管理条例»

/- 原文
第八条　城市道路和桥梁等市政设施的通名按照省有关规定和下列规范命名：
（一）长度、宽度符合规定标准的主干道路可以称为大道，长度、宽度符合规定标准的兼具商业功能的道路可以称为大街，其他道路称为路、街、巷、弄；
（二）长度或者跨径符合规定标准的桥梁可以称为大桥，其他桥梁称为桥。
-/

/- 城市桥梁的通名。按省有关规定，桥长或跨径达到规定标准时可称为大桥。 -/
def satisfiesLargeBridgeDimensions (lengthMeetsStandard spanMeetsStandard : Bool) : Bool :=
  lengthMeetsStandard || spanMeetsStandard

theorem largeBridgeDimensionsIff (lengthMeetsStandard spanMeetsStandard : Bool) :
    satisfiesLargeBridgeDimensions lengthMeetsStandard spanMeetsStandard = true ↔
      lengthMeetsStandard = true ∨ spanMeetsStandard = true := by
  cases lengthMeetsStandard <;> cases spanMeetsStandard <;> decide

example : satisfiesLargeBridgeDimensions true false = true := by decide
example : satisfiesLargeBridgeDimensions false true = true := by decide
example : satisfiesLargeBridgeDimensions false false = false := by decide

/- 原文
第二十六条　地名更名应当符合地名命名的规定和规范要求。
地名更名应当从严控制，可更名可不更名、当地群众又难以接受的，不得更名。
-/

/- 地名更名。须符合命名规定及规范要求，且可更可不更而当地群众难以接受时不得更名。 -/
def passesRenamingChecks (conforms optional hardForLocalsToAccept : Bool) : Bool :=
  conforms && !(optional && hardForLocalsToAccept)

theorem renamingPassesChecksIff (conforms optional hardForLocalsToAccept : Bool) :
    passesRenamingChecks conforms optional hardForLocalsToAccept = true ↔
      conforms = true ∧ (optional = false ∨ hardForLocalsToAccept = false) := by
  cases conforms <;> cases optional <;> cases hardForLocalsToAccept <;> decide

example : passesRenamingChecks true true false = true := by decide
example : passesRenamingChecks true true true = false := by decide
example : passesRenamingChecks false false false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市地名管理条例»


/- 《无锡市地名管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2023-12-12
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市地名管理条例».Extra31

/- 原文
第三十一条　按照规定程序批准的地名，以及本条例实施前经市、县级市地名主管部门普查、补查认定，编入地名工具书并仍在使用的地名为标准地名。
-/

/- 标准地名认定。规定程序批准地名为标准；施行前经市级县级市地名主管部门普查补查认定并编入工具书、仍使用者亦属标准。 -/
def standardPlaceName (approvedUnderProcedure recognizedBeforeEffective includedInReference stillUsed : Bool) : Bool :=
  approvedUnderProcedure || (recognizedBeforeEffective && includedInReference && stillUsed)
theorem legacyPlaceNameConditions (recognizedBeforeEffective includedInReference stillUsed : Bool) :
    standardPlaceName false recognizedBeforeEffective includedInReference stillUsed = true ↔
    recognizedBeforeEffective = true ∧ includedInReference = true ∧ stillUsed = true := by
  simp [standardPlaceName, Bool.and_eq_true, and_assoc]
example : standardPlaceName false true true true = true := by decide
example : standardPlaceName false true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市地名管理条例».Extra31
