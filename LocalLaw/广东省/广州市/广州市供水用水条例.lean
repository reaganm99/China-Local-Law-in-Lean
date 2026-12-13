import Std

/- 《广州市供水用水条例》
广州市人民代表大会常务委员会 · 索引公布日 2019-04-18，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
-/

namespace LocalLaw.«广东省».«广州市».«广州市供水用水条例»

/- 原文
第十五条　供水设施竣工后，建设单位应当按照国家和地方规定的建设工程施工质量验收标准、技术规范，组织勘察单位、设计单位、施工单位、监理单位、供水单位等进行联合验收。
供水设施使用不符合国家、地方规定的质量验收标准以及技术规范的建设材料，或者住宅项目配建的供水设施不符合"一户一表、水表出户"要求的，验收时应当认定为不合格。
供水设施未经验收或者验收不合格的，不得投入使用。
供水、住房和城乡建设等行政管理部门发现建设单位在竣工验收过程中，有违反国家或者地方建设工程施工质量验收标准、技术规范行为的，应当重新组织验收。
供水设施竣工验收后，建设单位应当自验收合格之日起十个工作日内，将竣工验收资料报送所在地的区供水行政主管部门备案，并在六个月内向所在地的区建设档案管理部门报送建设工程竣工档案。
3.  供水设施保护与管理
-/

/- 第三、第五款。供水设施投入使用及竣工备案、档案报送的验收条件与期限 -/
inductive WaterAcceptance where
  | pending | failed | passed
  deriving DecidableEq

def facilityMayEnterService (acceptance : WaterAcceptance) : Prop :=
  acceptance = .passed

def filingWithinWaterDeadline (elapsedWorkingDays : Nat) : Prop :=
  elapsedWorkingDays ≤ 10

def archiveWithinWaterDeadline (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ 6

theorem unacceptedFacilityCannotEnterService :
    ¬ facilityMayEnterService .pending := by
  unfold facilityMayEnterService
  decide

example : facilityMayEnterService .passed ∧
    filingWithinWaterDeadline 10 ∧ archiveWithinWaterDeadline 6 := by
  unfold facilityMayEnterService filingWithinWaterDeadline archiveWithinWaterDeadline
  decide

example : ¬ facilityMayEnterService .failed ∧
    ¬ filingWithinWaterDeadline 11 ∧ ¬ archiveWithinWaterDeadline 7 := by
  unfold facilityMayEnterService filingWithinWaterDeadline archiveWithinWaterDeadline
  decide

/- 原文
第五十二条　在公共供水设施不能提供服务的偏远农村地区，各级人民政府应当组织勘探水源，采取打井、修渠、建蓄水井等多种措施，建设农村集中式供水设施，但条件不具备的除外。
供水行政主管部门应当会同发展改革、财政、公安、住房和城乡建设、卫生健康、生态环境等行政管理部门，按照供水专项规划的要求，制定农村集中式供水设施建设方案，报同级人民政府批准后组织实施。
鼓励社会各方投资、捐资建设农村集中式供水设施。
-/

/- 第一款。公共供水不能覆盖的偏远农村地区，具备条件时政府应组织建设集中式供水设施 -/
def ruralConstructionDuty (remote publicServiceAvailable conditionsMet : Bool) : Prop :=
  remote = true ∧ publicServiceAvailable = false ∧ conditionsMet = true

theorem noRuralConstructionDutyWithoutConditions (remote available : Bool) :
    ¬ ruralConstructionDuty remote available false := by
  intro duty
  exact Bool.noConfusion duty.2.2

example : ruralConstructionDuty true false true := by
  unfold ruralConstructionDuty
  decide
example : ¬ ruralConstructionDuty true true true := by
  unfold ruralConstructionDuty
  decide

/- 原文
第五十三条　政府投资的农村集中式供水设施由所在地的区人民政府委托专业机构进行日常维护、管理，其维护、管理费在水费收入中列支，不足部分，纳入区人民政府财政预算予以解决。
社会投资、捐资的农村集中式供水设施由投资建设主体确定运行和维护方式。
-/

/- 全条。政府投资由所在地的区政府委托专业机构运维，水费不足由区级预算补足。社会投资或捐资由投资建设主体决定运维方式 -/
inductive RuralInvestment where
  | government | socialContribution

inductive RuralMaintenanceArrangement where
  | districtCommissionsProfessionalBody | investorDeterminesMethod
  deriving DecidableEq

def ruralMaintenanceArrangement (investment : RuralInvestment) :
    RuralMaintenanceArrangement :=
  match investment with
  | .government => .districtCommissionsProfessionalBody
  | .socialContribution => .investorDeterminesMethod

def districtMaintenanceShortfall (expense feeIncome : Nat) : Nat :=
  expense - feeIncome

theorem noDistrictShortfallWhenFeesCoverCost (expense feeIncome : Nat)
    (covered : expense ≤ feeIncome) : districtMaintenanceShortfall expense feeIncome = 0 :=
  Nat.sub_eq_zero_of_le covered

example : ruralMaintenanceArrangement .government = .districtCommissionsProfessionalBody ∧
    districtMaintenanceShortfall 100 90 = 10 := by decide

example : ruralMaintenanceArrangement .socialContribution ≠ .districtCommissionsProfessionalBody := by decide

end LocalLaw.«广东省».«广州市».«广州市供水用水条例»


/- 《广州市供水用水条例》
广州市人民代表大会常务委员会 · 索引公布日 2019-04-18，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
-/

namespace LocalLaw.«广东省».«广州市».«广州市供水用水条例».Extra75

/- 原文
第七十五条　本条例规定的"日"是以自然日计算，包括法定节假日；"工作日"不包括法定节假日。
-/

/- 全文。“日”按自然日计算含法定节假日，“工作日”排除法定节假日。 -/
def waterDeadlineDay75 (calendarDayTerm workingDayTerm statutoryHoliday : Bool) : Bool := calendarDayTerm || (workingDayTerm && !statutoryHoliday)
theorem waterDeadlineDay75Positive : waterDeadlineDay75 true false false = true := rfl
example : waterDeadlineDay75 true false false = true := rfl
example : waterDeadlineDay75 false true true = false := rfl

end LocalLaw.«广东省».«广州市».«广州市供水用水条例».Extra75
