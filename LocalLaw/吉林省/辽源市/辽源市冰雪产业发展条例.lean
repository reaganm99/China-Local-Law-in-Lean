import Std

/- 《辽源市冰雪产业发展条例》
辽源市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市冰雪产业发展条例»

/- 原文
第九条　市、县（区）体育主管部门和具备条件的学校，可以利用现有体育场馆、场地浇建符合标准的滑冰场，冰场面积、冰层厚度、防护设施、照明设备等应当达到规定标准。
-/

/- 利用现有体育场馆和场地浇建滑冰场。相关体育主管部门或具备条件的学校可以利用现有场地浇建符合规定标准的滑冰场。 -/
def existingRinkConstruction (sportsAuthority eligibleSchool existingVenue
    meetsStandards : Bool) : Prop :=
  (sportsAuthority = true ∨ eligibleSchool = true) ∧
    existingVenue = true ∧ meetsStandards = true
theorem existingRinkConstructionIff (sportsAuthority eligibleSchool meetsStandards : Bool) :
    existingRinkConstruction sportsAuthority eligibleSchool true meetsStandards ↔
      (sportsAuthority = true ∨ eligibleSchool = true) ∧ meetsStandards = true := by
  simp [existingRinkConstruction]
example : existingRinkConstruction false true true true := by
  unfold existingRinkConstruction
  decide
example : ¬ existingRinkConstruction true false true false := by
  unfold existingRinkConstruction
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市冰雪产业发展条例»


/- 《辽源市冰雪产业发展条例》
辽源市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c51fd5291ae5
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市冰雪产业发展条例».Extra25

/- 原文
第二十五条　围绕全省冰雪产业发展的指导方针、战略定位和发展目标，建设集研发、生产、销售、服务于一体的冰雪装备制造产业基地。
-/

/- 产业基地建设内容。围绕省产业指导方针、战略定位与发展目标，建设集研发、生产、销售、服务于一体的基地。 -/
def winterEquipmentIndustrialBase (followsProvincialGuidelines matchesProvincialStrategy advancesProvincialGoals integratesResearch integratesProduction integratesSales integratesServices : Bool) : Bool :=
  followsProvincialGuidelines && matchesProvincialStrategy && advancesProvincialGoals && integratesResearch && integratesProduction && integratesSales && integratesServices

theorem winterEquipmentIndustrialBaseIff (followsProvincialGuidelines matchesProvincialStrategy advancesProvincialGoals integratesResearch integratesProduction integratesSales integratesServices : Bool) :
    winterEquipmentIndustrialBase followsProvincialGuidelines matchesProvincialStrategy advancesProvincialGoals integratesResearch integratesProduction integratesSales integratesServices = true ↔ followsProvincialGuidelines = true ∧ matchesProvincialStrategy = true ∧ advancesProvincialGoals = true ∧ integratesResearch = true ∧ integratesProduction = true ∧ integratesSales = true ∧ integratesServices = true := by
  simp [winterEquipmentIndustrialBase, Bool.and_eq_true, and_assoc]

example : winterEquipmentIndustrialBase true true true true true true true = true := by decide
example : winterEquipmentIndustrialBase false true true true true true true = false := by decide
example : winterEquipmentIndustrialBase true false true true true true true = false := by decide
example : winterEquipmentIndustrialBase true true false true true true true = false := by decide
example : winterEquipmentIndustrialBase true true true false true true true = false := by decide
example : winterEquipmentIndustrialBase true true true true false true true = false := by decide
example : winterEquipmentIndustrialBase true true true true true false true = false := by decide
example : winterEquipmentIndustrialBase true true true true true true false = false := by decide

/- 原文
第三十三条　发展多业态旅游住宿服务，开设关东民俗、生态休闲、冰雪运动等主题酒店，提高酒店现代化管理和服务水平。
-/

/- 住宿服务发展。发展多业态旅游住宿、开设关东民俗等主题酒店，提高现代化管理和服务水平。 -/
def winterTourismAccommodation (developsMultipleLodgingFormats opensThemedHotels improvesModernHotelManagement improvesServiceStandards : Bool) : Bool :=
  developsMultipleLodgingFormats && opensThemedHotels && improvesModernHotelManagement && improvesServiceStandards

theorem winterTourismAccommodationIff (developsMultipleLodgingFormats opensThemedHotels improvesModernHotelManagement improvesServiceStandards : Bool) :
    winterTourismAccommodation developsMultipleLodgingFormats opensThemedHotels improvesModernHotelManagement improvesServiceStandards = true ↔ developsMultipleLodgingFormats = true ∧ opensThemedHotels = true ∧ improvesModernHotelManagement = true ∧ improvesServiceStandards = true := by
  simp [winterTourismAccommodation, Bool.and_eq_true, and_assoc]

example : winterTourismAccommodation true true true true = true := by decide
example : winterTourismAccommodation false true true true = false := by decide
example : winterTourismAccommodation true false true true = false := by decide
example : winterTourismAccommodation true true false true = false := by decide
example : winterTourismAccommodation true true true false = false := by decide

end LocalLaw.«吉林省».«辽源市».«辽源市冰雪产业发展条例».Extra25
