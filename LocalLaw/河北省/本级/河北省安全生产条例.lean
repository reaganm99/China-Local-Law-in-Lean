import Std

/- 《河北省安全生产条例》
河北省人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-06-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
-/

namespace LocalLaw.«河北省».«本级».«河北省安全生产条例»

/- 原文
第十七条　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产条件所必需的资金投入，并对由于安全生产所必需的资金投入不足导致的后果承担责任。安全生产资金投入应当专项用于下列事项：
（一）安全技术措施工程建设以及安全设备、设施、器具的更新、改造、维护、检验检测和校验；
（二）安全生产宣传、教育、培训以及技术研究、成果推广和应用；
（三）安全生产风险因素辨识管控和事故隐患排查治理；
（四）劳动防护用品配备、更换和安全生产津贴、奖金发放；
（五）重大危险源监测监控，安全生产信息化、智能化平台建设及维护；
（六）安全生产应急管理、事故救援演练以及救援队伍建设；
（七）安全生产评价、评估和标准化建设；
（八）从业人员报告事故隐患或者举报违法行为的奖励；
（九）投保安全生产责任保险等与安全生产直接相关的法定保险；
（十）其他保障安全生产的事项。
-/

/- 第十七条第八项专项投入。从业人员报告事故隐患或举报违法行为的奖励属于列明用途 -/
def rewardUnderItemEight (employee reportsHazard reportsViolation : Bool) : Prop :=
  employee = true ∧ (reportsHazard = true ∨ reportsViolation = true)

theorem employeeReportingReward (employee reportsHazard reportsViolation : Bool)
    (hEmployee : employee = true) (hReport : reportsHazard = true ∨ reportsViolation = true) :
    rewardUnderItemEight employee reportsHazard reportsViolation :=
  ⟨hEmployee, hReport⟩

example : rewardUnderItemEight true false true := by
  unfold rewardUnderItemEight
  decide

example : ¬ rewardUnderItemEight true false false := by
  unfold rewardUnderItemEight
  decide

/- 原文
第三十六条　矿山、金属冶炼、建筑施工、运输单位和危险物品的生产、经营、储存、装卸单位，其主要负责人和安全生产管理人员，自任职之日起六个月内，应当由主管的负有安全生产监督管理职责的部门对其安全生产知识和管理能力考核合格。考核不得收费。
矿山、金属冶炼单位以及危险物品的生产、储存、装卸单位，应当按照一定比例配备注册安全工程师从事安全生产管理工作；鼓励其他生产经营单位聘用注册安全工程师从事安全生产管理工作。
-/

/- 第三十六条第一款考核。法定范围内单位的主要负责人和安全生产管理人员应在任职六个月内通过主管部门考核，考核不收费 -/
def timelyFreeAssessment (competentDepartment passed : Bool) (elapsedMonths fee : Nat) : Prop :=
  competentDepartment = true ∧ passed = true ∧ elapsedMonths ≤ 6 ∧ fee = 0

theorem assessmentDeadlineAndFee (department passed : Bool) (months fee : Nat)
    (h : timelyFreeAssessment department passed months fee) : months ≤ 6 ∧ fee = 0 :=
  h.2.2

example : timelyFreeAssessment true true 6 0 := by
  unfold timelyFreeAssessment
  decide

example : ¬ timelyFreeAssessment true true 6 1 := by
  unfold timelyFreeAssessment
  decide

example : ¬ timelyFreeAssessment true true 7 0 := by
  unfold timelyFreeAssessment
  decide

end LocalLaw.«河北省».«本级».«河北省安全生产条例»
