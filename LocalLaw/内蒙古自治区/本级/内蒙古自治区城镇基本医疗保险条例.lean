import Std

/- 《内蒙古自治区城镇基本医疗保险条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2015-11-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城镇基本医疗保险条例»

/- 原文
第八条　旗县级以上人民政府医疗保险行政部门负责本行政区域内的城镇基本医疗保险管理工作，医疗保险经办机构具体承办城镇基本医疗保险事务。
基层劳动保障站所协助开展城镇基本医疗保险政策宣传，办理参保登记、咨询查询等服务。
医疗保险经办机构的人员经费和经办医疗保险发生的基本运行费用、管理费用，由同级财政按照国家规定予以保障。
-/

/- 基本医疗保险的行政管理与经办分工。旗县级以上的医保行政部门负责辖区管理，经办机构具体承办，基层劳动保障站所提供协助服务 -/
inductive InsuranceOffice where
  | administration | handlingAgency | grassrootsStation
  deriving DecidableEq

inductive InsuranceDuty where
  | territorialManagement | handling | grassrootsAssistance

def localInsuranceAssignment (atLeastBannerCounty : Bool) (duty : InsuranceDuty) :
    Option InsuranceOffice :=
  match duty with
  | .territorialManagement =>
    if atLeastBannerCounty then some .administration else none
  | .handling => some .handlingAgency
  | .grassrootsAssistance => some .grassrootsStation

theorem management_distinct_from_frontline_services
    (atLeastBannerCounty : Bool) (eligible : atLeastBannerCounty = true) :
    localInsuranceAssignment atLeastBannerCounty .territorialManagement ≠
      localInsuranceAssignment atLeastBannerCounty .handling ∧
    localInsuranceAssignment atLeastBannerCounty .territorialManagement ≠
      localInsuranceAssignment atLeastBannerCounty .grassrootsAssistance := by
  subst atLeastBannerCounty
  decide

example : localInsuranceAssignment true .handling = some .handlingAgency := by decide
example : localInsuranceAssignment false .territorialManagement = none := by decide

/- 原文
第二十五条　应当由旗县级以上人民政府负担的基本医疗保险费列入财政预算，按时足额拨付到位，不得拖欠。
-/

/- 政府负担的基本医疗保险费拨付。旗县级以上政府应负担的基本医疗保险费须纳入预算，并在规定时间内足额拨付 -/
def publicContributionCheck (governmentOwes : Bool) (budgeted : Bool)
    (paid required paymentDay deadline : Nat) : Bool :=
  !governmentOwes ||
    (budgeted && decide (required ≤ paid) && decide (paymentDay ≤ deadline))

theorem full_budgeted_payment_can_be_late (required paymentDay deadline : Nat)
    (late : deadline < paymentDay) :
    publicContributionCheck true true required required paymentDay deadline = false := by
  simp [publicContributionCheck, Nat.not_le_of_gt late]

example : publicContributionCheck true true 100 100 10 10 = true := by decide
example : publicContributionCheck true true 99 100 9 10 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城镇基本医疗保险条例»
