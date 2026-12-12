import Std

/- 《伊犁哈萨克自治州民宿管理与促进条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州民宿管理与促进条例»

/- 原文
第三条　本条例所称民宿，是指民宿经营者利用当地民居等相关闲置资源开办，经营用客房最高四层且建筑面积不超过800平方米，为消费者提供体验当地自然景观、特色文化与生产生活方式的小型住宿场所。
-/

/- 民宿定义及其经营用客房规模。民宿利用当地民居等相关闲置资源开办，提供体验当地景观、文化与生产生活方式的小型住宿，经营用客房最高四层、建筑面积不超过800平方米。面积以有理数表示。 -/
def article3Homestay (localIdleResources smallLodging localExperience : Prop)
    (highestGuestRoomFloor : Nat) (buildingAreaSquareMetres : Rat) : Prop :=
  localIdleResources ∧ smallLodging ∧ localExperience ∧
    highestGuestRoomFloor ≤ 4 ∧ buildingAreaSquareMetres ≤ 800

theorem guestRoomFloorLimitIsMandatory
    (resources small experience : Prop) (floor : Nat) (area : Rat)
    (aboveLimit : 4 < floor) : ¬ article3Homestay resources small experience floor area :=
  fun qualifies => Nat.not_le_of_lt aboveLimit qualifies.2.2.2.1

example : article3Homestay True True True 4 800 := by
  unfold article3Homestay
  decide
example : ¬ article3Homestay True True True 4 (801 : Rat) := by
  unfold article3Homestay
  decide

/- 原文
第十八条　县级以上人民政府可以对农户和村集体经济组织的乡村民宿产业贷款提供贴息补助。
鼓励金融机构通过创新金融产品、简化贷款审批手续，加大对民宿产业发展的信贷支持。
-/

/- 第一款，乡村民宿产业贷款贴息。县级以上人民政府可以对农户或村集体经济组织的乡村民宿产业贷款提供贴息补助。 -/
def article18InterestSubsidyApplies
    (countyLevelOrAbove farmHousehold villageCollective ruralHomestayIndustryLoan : Bool) : Bool :=
  countyLevelOrAbove && (farmHousehold || villageCollective) && ruralHomestayIndustryLoan

theorem farmHouseholdRuralLoanQualifies (villageCollective : Bool) :
    article18InterestSubsidyApplies true true villageCollective true = true := by
  simp [article18InterestSubsidyApplies]

example : article18InterestSubsidyApplies true false true true = true := by decide
example : article18InterestSubsidyApplies false true false true = false := by decide
example : article18InterestSubsidyApplies true true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州民宿管理与促进条例»
