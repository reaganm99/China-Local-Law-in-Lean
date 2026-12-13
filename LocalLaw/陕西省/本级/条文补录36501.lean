import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第三条（节选）　本条例所称工资集体协商，指职工方与企业方就工资分配制度、工资分配形式、工资支付办法、工资标准等事项，依法进行商谈并签订工资专项集体合同的行为。
工资协商与集体合同的适用分支
-/
-- 核对双方、范围内的报酬议题、按原文要求的协商和指定合同的签订。明示协商一致时另核该前提。
def wageNegotiation_99a20e2e8c05_3 (employeeSide enterpriseSide wages lawfulDiscussion signed : Bool) : Bool :=
  employeeSide && enterpriseSide && wages && lawfulDiscussion && signed
theorem rule_99a20e2e8c05_3 : wageNegotiation_99a20e2e8c05_3 true true true true true = true ∧ wageNegotiation_99a20e2e8c05_3 true true true true false = false := by decide
example : wageNegotiation_99a20e2e8c05_3 true true true true true = true := by decide
example : wageNegotiation_99a20e2e8c05_3 true true true true false = false := by decide
example : wageNegotiation_99a20e2e8c05_3 false true true true true = false := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第十一条（节选）　协商双方的首席代表在集体协商期间轮流主持协商会议并负责集体协商的组织协调工作。
工资协商与集体合同的适用分支
-/
-- 限非首次会议的两方轮流主持要求，不决定首场主持人。
def rotatingChair_2ad3164c83ee_11 (previousSide actualSide leadRepresentative : Bool) : Bool :=
  previousSide != actualSide && leadRepresentative
theorem rule_2ad3164c83ee_11 : rotatingChair_2ad3164c83ee_11 true false true = true ∧ rotatingChair_2ad3164c83ee_11 true true true = false := by decide
example : rotatingChair_2ad3164c83ee_11 true false true = true := by decide
example : rotatingChair_2ad3164c83ee_11 false true true = true := by decide
example : rotatingChair_2ad3164c83ee_11 true true true = false := by decide
example : rotatingChair_2ad3164c83ee_11 true false false = false := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第十六条（节选）　集体合同的期限为一至三年。专项集体合同的期限为一年。
工资协商与集体合同的适用分支
-/
-- 一般合同和专项合同期限分支分别检查。
def specialTerm_2ad3164c83ee_16 (special : Bool) (months : Nat) : Bool :=
  if special then months == 12 else decide (12 ≤ months ∧ months ≤ 36)
theorem rule_2ad3164c83ee_16 : specialTerm_2ad3164c83ee_16 true 12 = true ∧ specialTerm_2ad3164c83ee_16 true 36 = false := by decide
example : specialTerm_2ad3164c83ee_16 true 12 = true := by decide
example : specialTerm_2ad3164c83ee_16 false 36 = true := by decide
example : specialTerm_2ad3164c83ee_16 true 36 = false := by decide
example : specialTerm_2ad3164c83ee_16 false 11 = false := by decide
example : specialTerm_2ad3164c83ee_16 false 37 = false := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第二十条（节选）　在集体合同有效期内，企业法定代表人的变更，不影响集体合同的效力。
工资协商与集体合同的适用分支
-/
-- 核实合同有效期间发生原文列举的变更且未仅以此改变合同效力。
def contractContinuity_2ad3164c83ee_20 (effective coveredChange changedSolelyForThatReason : Bool) : Bool :=
  effective && coveredChange && !changedSolelyForThatReason
theorem rule_2ad3164c83ee_20 : contractContinuity_2ad3164c83ee_20 true true false = true ∧ contractContinuity_2ad3164c83ee_20 true true true = false := by decide
example : contractContinuity_2ad3164c83ee_20 true true false = true := by decide
example : contractContinuity_2ad3164c83ee_20 true true true = false := by decide
example : contractContinuity_2ad3164c83ee_20 false true false = false := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第二十一条（节选）　集体合同期限届满或者双方约定的终止条件出现，该集体合同即行终止。
工资协商与集体合同的适用分支
-/
-- 到期及约定终止条件发生分别构成独立事由。
def agreementEnds_2ad3164c83ee_21 (expired agreedConditionOccurred : Bool) : Bool :=
  expired || agreedConditionOccurred
theorem rule_2ad3164c83ee_21 : agreementEnds_2ad3164c83ee_21 true false = true ∧ agreementEnds_2ad3164c83ee_21 false false = false := by decide
example : agreementEnds_2ad3164c83ee_21 true false = true := by decide
example : agreementEnds_2ad3164c83ee_21 false true = true := by decide
example : agreementEnds_2ad3164c83ee_21 false false = false := by decide

end LocalLaw.Supplement
