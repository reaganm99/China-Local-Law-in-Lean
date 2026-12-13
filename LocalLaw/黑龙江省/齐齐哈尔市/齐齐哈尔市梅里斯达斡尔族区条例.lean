import Std

/- 《齐齐哈尔市梅里斯达斡尔族区条例》
齐齐哈尔市人民代表大会常务委员会 · 施行日 1998-08-18
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市梅里斯达斡尔族区条例»

/- 原文
第九条　梅里斯达斡尔族区人民代表大会代表中，各民族都应当有适当的名额，其中达斡尔族代表应占百分之二十以上。
-/

/- 区人大代表民族名额。代表总数须为正，达斡尔族代表占比至少为五分之一，且各民族名额适当。各民族名额是否适当作为输入。 -/
def congressComposition (total daur : Nat) (appropriateSeats : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧ appropriateSeats = true

theorem congressDaurMinimum {total daur : Nat} {seats : Bool}
    (h : congressComposition total daur seats) : total ≤ 5 * daur :=
  h.2.2.1

example : congressComposition 20 4 true := by
  unfold congressComposition
  decide

example : ¬ congressComposition 21 4 true := by
  unfold congressComposition
  decide

/- 原文
第十条　梅里斯达斡尔族区人民代表大会常务委员会组成人员中，达斡尔族公民应当占百分之二十以上，其他少数民族也应有适当名额。区人大常务委员会中应当有达斡尔族公民担任主任或副主任。
-/

/- 区人大常委会组成人员及领导职务。达斡尔族组成人员须占至少五分之一，其他少数民族名额须适当，且主任与副主任至少有一个职务由达斡尔族公民担任。副主任输入表示是否至少有一位达斡尔族公民。 -/
def standingCommitteeComposition (total daur : Nat)
    (otherSeatsAppropriate chairDaur anyDeputyDaur : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧
    otherSeatsAppropriate = true ∧ (chairDaur = true ∨ anyDeputyDaur = true)

theorem deputyRequiredIfChairNonDaur {total daur : Nat}
    {seats deputy : Bool} (h : standingCommitteeComposition total daur seats false deputy) :
    deputy = true := by
  rcases h.2.2.2.2 with hChair | hDeputy
  · cases hChair
  · exact hDeputy

example : standingCommitteeComposition 15 3 true false true := by
  unfold standingCommitteeComposition
  decide

example : ¬ standingCommitteeComposition 15 3 true false false := by
  unfold standingCommitteeComposition
  decide

/- 原文
第十一条　梅里斯达斡尔族区人民政府区长由达斡尔族公民担任，副区长中至少有一名达斡尔族公民。政府组成人员应配备一定比例的达斡尔族和其他少数民族干部。
-/

/- 区人民政府领导职务及组成人员。区长须为达斡尔族，且至少有一名达斡尔族副区长。达斡尔族干部及其他少数民族干部所占比例是否符合规定分别作为输入。 -/
def governmentComposition (headDaur : Bool) (daurDeputyCount : Nat)
    (daurRatioMet otherMinorityRatioMet : Bool) : Prop :=
  headDaur = true ∧ 1 ≤ daurDeputyCount ∧
    daurRatioMet = true ∧ otherMinorityRatioMet = true

theorem noDaurDistrictDeputyFails : ¬ governmentComposition true 0 true true := by
  unfold governmentComposition
  decide

example : governmentComposition true 1 true true := by
  unfold governmentComposition
  decide

example : ¬ governmentComposition true 1 true false := by
  unfold governmentComposition
  decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市梅里斯达斡尔族区条例»


/- 《齐齐哈尔市梅里斯达斡尔族区条例》
齐齐哈尔市人民代表大会常务委员会 · 施行日 1998-08-18
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市梅里斯达斡尔族区条例».Extra1

/- 原文
第一条　根据《中华人民共和国宪法》和《黑龙江省城市民族工作条例》，结合梅里斯达斡尔族区政治、经济、文化等情况和特点，制定本条例。
-/

/- 制定依据及地方情况。同时体现宪法、省条例依据及本区政治、经济、文化等情况和特点。 -/
def enactmentFactors (constitution provincialRule districtCharacteristics : Bool) : Bool :=
  constitution && provincialRule && districtCharacteristics

theorem enactmentFactorsTogether (constitution provincialRule districtCharacteristics : Bool) :
    enactmentFactors constitution provincialRule districtCharacteristics = true ↔ constitution = true ∧ provincialRule = true ∧ districtCharacteristics = true := by
  simp [enactmentFactors, Bool.and_eq_true, and_assoc]

example : enactmentFactors true true true = true := by decide
example : enactmentFactors true true false = false := by decide

/- 原文
第二条　梅里斯达斡尔族区是经国务院批准恢复的民族区，是由齐齐哈尔市管辖的市辖区。
-/

/- 梅里斯达斡尔族区的法定地位。经国务院批准恢复的民族区，由齐齐哈尔市管辖。 -/
def districtStatus (restoredAsEthnicDistrict : Bool) (approver municipality : String) : Bool :=
  restoredAsEthnicDistrict && approver == "国务院" && municipality == "齐齐哈尔市"

theorem districtStatusEstablished : districtStatus true "国务院" "齐齐哈尔市" = true := by decide

example : districtStatus true "国务院" "齐齐哈尔市" = true := by decide
example : districtStatus true "省人民政府" "齐齐哈尔市" = false := by decide
example : districtStatus true "国务院" "哈尔滨市" = false := by decide

/- 原文
第四条　梅里斯达斡尔族区国家机关保证宪法和法律在本地执行，积极完成市人民政府交给的各项任务。
-/

/- 梅里斯达斡尔族区国家机关。保证宪法和法律在当地执行，积极完成市人民政府交给的各项任务。 -/
def districtDuties (enforceConstitution enforceLaws activelyCompleteCityTasks : Bool) : Bool :=
  enforceConstitution && enforceLaws && activelyCompleteCityTasks

theorem districtDutiesTogether (enforceConstitution enforceLaws activelyCompleteCityTasks : Bool) :
    districtDuties enforceConstitution enforceLaws activelyCompleteCityTasks = true ↔ enforceConstitution = true ∧ enforceLaws = true ∧ activelyCompleteCityTasks = true := by
  simp [districtDuties, Bool.and_eq_true, and_assoc]

example : districtDuties true true true = true := by decide
example : districtDuties true true false = false := by decide

/- 原文
第六条　梅里斯达斡尔族区各民族都有使用和发展本民族语言文字的自由，都有保持或者改革自己风俗习惯的自由。
-/

/- 本区各民族。保障各民族使用和发展自己语言文字、保持或改革自己风俗习惯的自由。 -/
inductive CulturalAction where
  | useLanguage | developLanguage | retainCustom | reformCustom | other
  deriving DecidableEq

def culturalFreedom (action : CulturalAction) (actorGroup subjectGroup : Nat) : Bool :=
  (actorGroup == subjectGroup) && decide (action ≠ .other)

theorem ownLanguageDevelopmentProtected (group : Nat) :
    culturalFreedom .developLanguage group group = true := by
  simp [culturalFreedom]

example : culturalFreedom .reformCustom 2 2 = true := by decide
example : culturalFreedom .retainCustom 2 3 = false := by decide

/- 原文
第十八条　梅里斯达斡尔族区的农业、牧业、渔业及其他重要产业所需生产资料的供应应列入计划，并给予优先安排，适当照顾。
-/

/- 本区农业、牧业、渔业及其他重要产业所需生产资料。该类生产资料的供应须列入计划，并优先安排和适当照顾。 -/
inductive DistrictIndustry where
  | agriculture | animalHusbandry | fisheries | otherImportant | other

def supplyRuleApplies (industry : DistrictIndustry) (needed : Bool) : Bool :=
  match industry with
  | .other => false
  | _ => needed

def supplyArrangements (planned prioritized accommodated : Bool) : Bool :=
  planned && prioritized && accommodated

theorem importantIndustrySuppliesCovered :
    supplyRuleApplies .otherImportant true = true ∧
      supplyArrangements true true false = false := by decide

example : supplyRuleApplies .fisheries true = true ∧
    supplyArrangements true true true = true := by decide
example : supplyRuleApplies .other true = false := by decide
example : supplyRuleApplies .agriculture false = false := by decide

/- 原文
第二十三条　梅里斯达斡尔族区国家机关和事业单位的人员经费标准应高于其他市辖区。
-/

/- 本区国家机关和事业单位人员经费标准。标准须严格高于其他市辖区的标准。 -/
def fundingStandardHigher (districtStandard otherDistrictStandard : Nat) : Bool :=
  decide (otherDistrictStandard < districtStandard)

theorem equalFundingFails (standard : Nat) :
    fundingStandardHigher standard standard = false := by
  simp [fundingStandardHigher]

example : fundingStandardHigher 101 100 = true := by decide
example : fundingStandardHigher 100 100 = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市梅里斯达斡尔族区条例».Extra1
