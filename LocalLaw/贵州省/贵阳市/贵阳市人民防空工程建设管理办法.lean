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
