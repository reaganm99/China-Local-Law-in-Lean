import Std

/- 《江苏省医疗保障条例》
江苏省人民代表大会 · 索引公布日 2023-01-19，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
-/

namespace LocalLaw.«江苏省».«本级».«江苏省医疗保障条例»

/- 原文
第十七条　职工依法办理退休手续、参加职工基本医疗保险的灵活就业人员达到国家规定的退休年龄时，参加职工基本医疗保险累计缴费年限（包含按照国家规定认可的视同缴费年限和实际缴费年限）男性满二十五年、女性满二十年的，按照规定享受退休人员基本医疗保险待遇；未达到规定年限的，可以继续按月缴费至规定年限后享受退休人员基本医疗保险待遇，继续缴费期间享受在职职工基本医疗保险待遇，也可以按照规定一次性缴纳至规定年限后享受退休人员基本医疗保险待遇。
-/

/- 职工基本医疗保险退休待遇的缴费年限条件。男性累计缴费满二十五年、女性满二十年，实际与认可的视同缴费年限合并计算。 -/
def retirementContributionThreshold (male : Bool) : Nat :=
  if male then 25 else 20

def retirementInsuranceEligible (retirementCondition male : Bool) (actualYears creditedYears : Nat) : Bool :=
  retirementCondition && decide (retirementContributionThreshold male ≤ actualYears + creditedYears)

theorem retirementEligibilityAtContributionThreshold (male : Bool) (actualYears creditedYears : Nat)
    (h : retirementContributionThreshold male ≤ actualYears + creditedYears) :
    retirementInsuranceEligible true male actualYears creditedYears = true := by
  simp [retirementInsuranceEligible, h]

example : retirementInsuranceEligible true true 21 4 = true := by decide
example : retirementInsuranceEligible true false 19 0 = false := by decide
example : retirementInsuranceEligible false false 20 1 = false := by decide

/- 原文
第五十四条　医疗保障行政部门、医疗保障经办机构应当会同有关部门，在各级政务服务中心设立医疗保障服务窗口，提供一站式医疗保障公共服务；建立乡镇（街道）、村（社区）基层医疗保障公共服务站点，提供便利可及的医疗保障公共服务。
医疗保障公共服务应当推行新型服务方式，运用互联网、大数据、人工智能等数字技术，实现服务事项网上办理；同步提供传统服务方式，加强适老化和无障碍设施建设，满足多样化办事需求。
-/

/- 公共服务办理渠道。本条第二款要求实现网上办理，同时提供传统服务方式。 -/
def hasRequiredServiceChannels (online traditional : Bool) : Bool :=
  online && traditional

theorem onlineServiceWithoutTraditionalFails (online : Bool) :
    hasRequiredServiceChannels online false = false := by
  simp [hasRequiredServiceChannels]

example : hasRequiredServiceChannels true true = true := by decide
example : hasRequiredServiceChannels true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省医疗保障条例»
