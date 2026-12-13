import Std

/- 《贵阳市人民防空工程建设管理办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市人民防空工程建设管理办法»

/- 原文
第一条　为加强人民防空工程（以下简称人防工程）的建设、维护和管理，保证平时和战时的有效使用，充分发挥战备、社会、经济效益，根据国家有关法律、法规的规定，结合本市实际，制定本办法。
-/

/- 立法目的。加强工程建设维护和管理，保证有效使用并发挥所列效益 -/
def civilDefencePurpose (constructionMaintenanceManagement effectiveUse benefits : Bool) : Bool :=
  constructionMaintenanceManagement && effectiveUse && benefits
theorem civilDefencePurposeComplete : civilDefencePurpose true true true = true := by decide
example : civilDefencePurpose true true true = true := by decide
example : civilDefencePurpose false true true = false := by decide

/- 原文
第四条　本市人防工程的建设、维护、管理和使用，在县级以上人民政府领导下，由有管理权限的人民防空主管部门负责。
-/

/- 主管体制。县级以上政府领导，由有管理权限的主管部门负责 -/
def competentDepartment (countyLevelOrAboveLeadership civilDefenceDepartmentHasJurisdiction : Bool) : Bool :=
  countyLevelOrAboveLeadership && civilDefenceDepartmentHasJurisdiction
theorem competentDepartmentTrue (countyLevelOrAboveLeadership civilDefenceDepartmentHasJurisdiction : Bool) :
    competentDepartment countyLevelOrAboveLeadership civilDefenceDepartmentHasJurisdiction = true ↔ countyLevelOrAboveLeadership = true ∧ civilDefenceDepartmentHasJurisdiction = true := by
  simp [competentDepartment]
example : competentDepartment true true = true := by decide
example : competentDepartment true false = false := by decide

/- 原文
第五条　公安、发展改革、住房城乡建设、自然资源和规划、城市管理、市场监管、税务、卫生健康、电力、邮政、电信、金融等主管部门，应当按照有关规定积极配合人民防空主管部门做好人防工程的建设、维护、管理和使用工作。
-/

/- 主管部门配合。列举部门按有关规定配合主管部门工作 -/
def departmentCooperation (listedDepartment accordingToRules : Bool) : Bool :=
  listedDepartment && accordingToRules
theorem departmentCooperationTrue (listedDepartment accordingToRules : Bool) :
    departmentCooperation listedDepartment accordingToRules = true ↔ listedDepartment = true ∧ accordingToRules = true := by
  simp [departmentCooperation]
example : departmentCooperation true true = true := by decide
example : departmentCooperation false true = false := by decide

/- 原文
第六条　在人防工程建设、维护、管理和使用中做出显著成绩的单位和个人，县级以上人民政府及其人民防空主管部门应当给予表彰和奖励。
-/

/- 表彰奖励。县级以上政府及其主管部门应奖励取得显著成绩的单位个人 -/
def civilDefenceAward (organizationOrIndividual significantAchievement : Bool) : Bool :=
  organizationOrIndividual && significantAchievement
theorem civilDefenceAwardTrue (organizationOrIndividual significantAchievement : Bool) :
    civilDefenceAward organizationOrIndividual significantAchievement = true ↔ organizationOrIndividual = true ∧ significantAchievement = true := by
  simp [civilDefenceAward]
example : civilDefenceAward true true = true := by decide
example : civilDefenceAward true false = false := by decide

/- 原文
第三十三条　违反本办法的单位和个人，由人民防空主管部门向其送达"违章通知书"，限期改正，逾期不改者，依法给予行政处罚。
-/

/- 违章通知及处罚。由主管部门送达通知限期改正，逾期不改依法予以行政处罚 -/
def lateCorrectionPenalty (noticeServed correctionOverdue : Bool) : Bool :=
  noticeServed && correctionOverdue
theorem lateCorrectionPenaltyTrue (noticeServed correctionOverdue : Bool) :
    lateCorrectionPenalty noticeServed correctionOverdue = true ↔ noticeServed = true ∧ correctionOverdue = true := by
  simp [lateCorrectionPenalty]
example : lateCorrectionPenalty true true = true := by decide
example : lateCorrectionPenalty true false = false := by decide

/- 原文
第三十四条　人防工程管理人员玩忽职守，滥用职权，徇私舞弊，泄露秘密，贪污受贿，挪用易地建设费和使用费，情节轻微的，由其所在单位或者有关机关批评教育、依法给予处分。
-/

/- 轻微情节处分。管理人员有列举行为，情节轻微时由所在单位或有关机关批评教育并依法处分 -/
def minorMisconductDiscipline (managementStaff listedMisconduct minorCircumstances : Bool) : Bool :=
  managementStaff && listedMisconduct && minorCircumstances
theorem minorMisconductDisciplineTrue (managementStaff listedMisconduct minorCircumstances : Bool) :
    minorMisconductDiscipline managementStaff listedMisconduct minorCircumstances = true ↔ managementStaff = true ∧ listedMisconduct = true ∧ minorCircumstances = true := by
  simp [minorMisconductDiscipline, and_assoc]
example : minorMisconductDiscipline true true true = true := by decide
example : minorMisconductDiscipline true true false = false := by decide

/- 原文
第三十五条　本办法规定的易地建设费，由人民防空主管部门按照财政、物价部门核定的标准收取，专款专用。人民防空主管部门依照本办法规定实施的罚款上缴财政。
-/

/- 费用收取和用途。主管部门按核定标准收取易地建设费，专款专用 -/
def dedicatedFees (competentDepartment approvedRates dedicatedUse : Bool) : Bool :=
  competentDepartment && approvedRates && dedicatedUse
theorem dedicatedFeesTrue (competentDepartment approvedRates dedicatedUse : Bool) :
    dedicatedFees competentDepartment approvedRates dedicatedUse = true ↔ competentDepartment = true ∧ approvedRates = true ∧ dedicatedUse = true := by
  simp [dedicatedFees, and_assoc]
example : dedicatedFees true true true = true := by decide
example : dedicatedFees true false true = false := by decide

/- 原文
第三十七条　本办法自公布之日起施行。本市原发布的有关规定，凡与本办法不一致的，一律以本办法为准。
-/

/- 施行日期。条文以公布日为施行日，按档案公布日2021年6月7日 -/
def civilDefenceStarts (day : Nat) : Bool := decide (20210607 ≤ day)
theorem civilDefenceStartsBoundary (day : Nat) : civilDefenceStarts day = true ↔ 20210607 ≤ day := by
  simp [civilDefenceStarts]
example : civilDefenceStarts 20210607 = true := by decide
example : civilDefenceStarts 20210606 = false := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市人民防空工程建设管理办法»


/- 《贵阳市人民防空工程建设管理办法》
贵阳市人民代表大会常务委员会 · 索引公布日 2021-06-07，施行日 2021-06-07
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市人民防空工程建设管理办法».Extra11

/- 原文
第十一条　城镇私有住宅按照原房原面积维修改造和农村修建私有住宅，可以不修建防空地下室，免缴易地建设费。
-/

/- 私宅建设配建和费用例外。城镇旧私宅按原房原面积维修改造或农村新建私宅，可免建免缴。 -/
def privateHomeCivilDefenseWaiver (urbanPrivateRepairOriginalHouseAndArea ruralPrivateConstruction : Bool) : Bool :=
  urbanPrivateRepairOriginalHouseAndArea || ruralPrivateConstruction
theorem privateHomeCivilDefenseExemption (urbanPrivateRepairOriginalHouseAndArea : Bool) :
    privateHomeCivilDefenseWaiver urbanPrivateRepairOriginalHouseAndArea true = true := by simp [privateHomeCivilDefenseWaiver]
example : privateHomeCivilDefenseWaiver true false = true := by decide
example : privateHomeCivilDefenseWaiver false false = false := by decide

/- 原文
第十八条　不得在人防工程内生产、储存易燃、易爆、剧毒、腐蚀性、放射性物品。
-/

/- 危险品禁止的适用条件。人防工程内不得生产或储存条文所列危险品。 -/
def dangerousMaterialCivilDefenseBan (insideCivilDefenseWorks listedHazardousMaterial productionOrStorage : Bool) : Bool :=
  insideCivilDefenseWorks && listedHazardousMaterial && productionOrStorage

theorem dangerousMaterialCivilDefenseBanIff (insideCivilDefenseWorks listedHazardousMaterial productionOrStorage : Bool) :
    dangerousMaterialCivilDefenseBan insideCivilDefenseWorks listedHazardousMaterial productionOrStorage = true ↔ insideCivilDefenseWorks = true ∧ listedHazardousMaterial = true ∧ productionOrStorage = true := by
  simp [dangerousMaterialCivilDefenseBan, Bool.and_eq_true, and_assoc]

example : dangerousMaterialCivilDefenseBan true true true = true := by decide
example : dangerousMaterialCivilDefenseBan false true true = false := by decide
example : dangerousMaterialCivilDefenseBan true false true = false := by decide
example : dangerousMaterialCivilDefenseBan true true false = false := by decide

/- 原文
第十九条　不得在人防工程安全防护范围内进行爆破、钻探、开渠等危及人防工程的作业，不得占用、堵塞和破坏人防工程出入口，禁止向人防工程内部及其孔口附近排泄废气、废水和倾倒废弃物。
-/

/- 禁止事项的行政范围。安全防护范围内禁止危害工程的作业，禁止占堵毁损出入口，内部和孔口附近禁止排放、倾倒。 -/
def facilityProtectionProhibition (insideProtectionArea hazardousWork obstructsOrDamagesEntrance
    insideFacilityOrNearOpening dischargeOrDump : Bool) : Bool :=
  (insideProtectionArea && hazardousWork) || obstructsOrDamagesEntrance ||
    (insideFacilityOrNearOpening && dischargeOrDump)
theorem civilDefenseDumpingBanScope (insideFacilityOrNearOpening dischargeOrDump : Bool) :
    facilityProtectionProhibition false false false insideFacilityOrNearOpening dischargeOrDump = true ↔
    insideFacilityOrNearOpening = true ∧ dischargeOrDump = true := by
  simp [facilityProtectionProhibition, Bool.and_eq_true]
example : facilityProtectionProhibition false false true false false = true := by decide
example : facilityProtectionProhibition false false false false true = false := by decide

/- 原文
第二十四条　人防工程除重要指挥和通信枢纽工程外，平时应当尽量利用，为经济建设和人民生活服务。
-/

/- 平时使用范围。非重要指挥及通信枢纽工程平时尽量用于经济建设和民生。 -/
def peacetimeUseEncouraged (importantCommand importantCommunications : Bool) : Bool :=
  !(importantCommand || importantCommunications)
theorem peacetimeCivilDefenseUseScopeIff (importantCommand importantCommunications : Bool) :
    peacetimeUseEncouraged importantCommand importantCommunications = true ↔
    importantCommand = false ∧ importantCommunications = false := by
  cases importantCommand <;> cases importantCommunications <;> decide
example : peacetimeUseEncouraged false false = true := by decide
example : peacetimeUseEncouraged true false = false := by decide

/- 原文
第二十五条　人防公用工程的开发利用由人民防空主管部门负责。单位人防工程优先由建设单位使用，单位不使用的，人民防空主管部门可以与单位协商调整使用。
-/

/- 公用及单位工程开发利用。公用工程由主管部门负责，单位工程建设单位优先用，未使用时主管部门可以协商调整。 -/
inductive FacilityUseAllocation where
  | publicAuthorityManages | developerPriority | consultativeAdjustment
  deriving DecidableEq
def facilityUseAllocation (publicWork developerUses : Bool) : FacilityUseAllocation :=
  if publicWork then .publicAuthorityManages
  else if developerUses then .developerPriority else .consultativeAdjustment
theorem unitCivilDefenseUseAllocation : facilityUseAllocation false false = .consultativeAdjustment := by rfl
example : facilityUseAllocation false true = .developerPriority := by decide
example : facilityUseAllocation true false ≠ .consultativeAdjustment := by decide

end LocalLaw.«贵州省».«贵阳市».«贵阳市人民防空工程建设管理办法».Extra11
