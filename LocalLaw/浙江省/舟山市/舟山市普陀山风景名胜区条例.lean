import Std

/- 《舟山市普陀山风景名胜区条例》
舟山市人民代表大会常务委员会 · 索引公布日 2022-10-14，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市普陀山风景名胜区条例»

/- 原文
第九条　除禁止的建设项目外,风景区内各项建设项目应当经风景区管理机构审核后,依照有关法律、法规的规定办理风景区内建设活动审批手续。
-/

/- 风景区建设项目审批。风景区内非禁止项目应先经管理机构审核，再依法办理建设活动审批手续。 -/
def constructionReviewBeforeApproval (insideScenicArea prohibited : Bool) : Bool :=
  insideScenicArea && !prohibited

theorem prohibitedProjectOutsideReviewProcedure (insideScenicArea : Bool) :
    constructionReviewBeforeApproval insideScenicArea true = false := by
  simp [constructionReviewBeforeApproval]

example : constructionReviewBeforeApproval true false = true := by decide
example : constructionReviewBeforeApproval true true = false := by decide
example : constructionReviewBeforeApproval false false = false := by decide

/- 原文
第十三条　风景区内任何单位和个人未经许可不得擅自进行临时建设。
临时建筑不得改变许可证确定的用途,在许可规定的有效期届满前应当自行拆除,恢复原状。
-/

/- 风景区临时建设。风景区内临时建设须经许可。临时建筑须保持许可用途，并在有效期届满前自行拆除、恢复原状。 -/
def temporaryConstructionComplies (insideScenicArea licensed sameUse restored : Bool)
    (demolitionTime expirationTime : Nat) : Bool :=
  !insideScenicArea ||
    (licensed && sameUse && restored && decide (demolitionTime < expirationTime))

theorem temporaryDemolitionAtExpiryIsLate (licensed sameUse restored : Bool) (expiry : Nat) :
    temporaryConstructionComplies true licensed sameUse restored expiry expiry = false := by
  simp [temporaryConstructionComplies]

example : temporaryConstructionComplies true true true true 4 5 = true := by decide
example : temporaryConstructionComplies true false true true 4 5 = false := by decide
example : temporaryConstructionComplies true true true false 4 5 = false := by decide
example : temporaryConstructionComplies true true true true 5 5 = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市普陀山风景名胜区条例»


/- 《舟山市普陀山风景名胜区条例》
舟山市人民代表大会常务委员会 · 索引公布日 2022-10-14，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市普陀山风景名胜区条例».Extra37

/- 原文
第三十七条　违反本条例规定的行为,法律、行政法规和省的地方性法规已有规定的,从其规定。
-/

/- 参照适用既有上位规定。违反本条例规定的行为已有法律、行政法规或者省地方性法规规定时，从其规定。 -/
def usesExistingHigherScenicAreaRules (localViolation nationalStatute administrativeRegulation provincialRegulation : Bool) : Bool :=
  localViolation && (nationalStatute || administrativeRegulation || provincialRegulation)

theorem usesExistingHigherScenicAreaRulesIff (localViolation nationalStatute administrativeRegulation provincialRegulation : Bool) :
    usesExistingHigherScenicAreaRules localViolation nationalStatute administrativeRegulation provincialRegulation = true ↔
    localViolation = true ∧
      (nationalStatute = true ∨ administrativeRegulation = true ∨ provincialRegulation = true) := by
  simp [usesExistingHigherScenicAreaRules, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : usesExistingHigherScenicAreaRules true false false true = true := by decide
example : usesExistingHigherScenicAreaRules true false false false = false := by decide
example : usesExistingHigherScenicAreaRules false true false false = false := by decide

/- 原文
第四十二条　风景区内军事设施的建设和保护,依照《中华人民共和国军事设施保护法》和有关法律、法规的规定执行。
-/

/- 法律适用范围。风景区内军事设施的建设和保护适用军事设施保护法和有关法律法规。 -/
inductive ScenicMilitaryFacilityMatter where
  | construction | protection | other
  deriving DecidableEq

def scenicMilitaryFacilityProtectionLawApplies (insideArea concernsMilitaryFacility : Bool)
    (matter : ScenicMilitaryFacilityMatter) : Bool :=
  insideArea && concernsMilitaryFacility && (matter != .other)

theorem scenicMilitaryFacilityCrossReference (insideArea concernsMilitaryFacility : Bool) :
    (scenicMilitaryFacilityProtectionLawApplies insideArea concernsMilitaryFacility .construction = true ∧
     scenicMilitaryFacilityProtectionLawApplies insideArea concernsMilitaryFacility .protection = true) ↔
    insideArea = true ∧ concernsMilitaryFacility = true := by
  simp [scenicMilitaryFacilityProtectionLawApplies, Bool.and_eq_true]

example : scenicMilitaryFacilityProtectionLawApplies true true .protection = true := by decide
example : scenicMilitaryFacilityProtectionLawApplies false true .construction = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市普陀山风景名胜区条例».Extra37
