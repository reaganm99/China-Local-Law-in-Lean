import Std

/- 《上海市职业教育条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-11-22，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
-/

namespace LocalLaw.«上海市».«上海市职业教育条例»

/- 原文
第十九条　申请设立中等职业学校的，审批机关应当自受理之日起三个月内以书面形式作出是否批准的决定，并送达申请人；申请设立高等职业学校的，审批机关自受理之日起六个月内以书面形式作出是否批准的决定，并送达申请人。
经批准设立的职业学校，审批机关应当按照法律、行政法规的规定，向其颁发办学许可证。取得办学许可证的职业学校，应当依法办理法人登记。
审批机关对批准设立的职业学校，应当通过政府网站或者其他方式向社会公示。
-/

/- 第一款书面审批决定及送达期限。以受理日为起点，按已依法计算的经过月数检查书面决定及送达申请人是否均在期限内，中等职业学校为三个月，高等职业学校为六个月。 -/
inductive SchoolLevel where
  | secondary
  | higher

def approvalDeadlineMonths : SchoolLevel → Nat
  | .secondary => 3
  | .higher => 6

def timelyWrittenDecision (level : SchoolLevel)
    (decisionMonths deliveryMonths : Nat) (written : Bool) : Bool :=
  written && decide (decisionMonths ≤ approvalDeadlineMonths level) &&
    decide (deliveryMonths ≤ approvalDeadlineMonths level)

theorem fourMonthsDistinguishesApprovalDeadlines :
    timelyWrittenDecision .higher 4 4 true = true ∧
    timelyWrittenDecision .secondary 4 4 true = false := by decide

example : timelyWrittenDecision .secondary 3 3 true = true := rfl
example : timelyWrittenDecision .higher 6 7 true = false := rfl

end LocalLaw.«上海市».«上海市职业教育条例»


/- 《上海市职业教育条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-11-22，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
-/

namespace LocalLaw.«上海市».«本级».«上海市职业教育条例».Extra4

/- 原文
第四条　本市建立健全与经济社会发展相适应，人才培养与劳动就业相结合，职业学校教育和职业培训并重，中等、高等职业教育相衔接，与其他教育互相沟通、协调发展，产教深度融合，体现终身教育理念的职业教育体系。
-/

/- 全文。职业教育体系须衔接就业、学校与培训、中高职、产教及终身教育。 -/
def vocationalEducationStructure4 (employmentIntegration schoolAndTraining secondaryHigherLink industryEducationIntegration lifelongLearning : Bool) : Bool := employmentIntegration && schoolAndTraining && secondaryHigherLink && industryEducationIntegration && lifelongLearning
theorem vocationalEducationStructure4Positive : vocationalEducationStructure4 true true true true true = true := rfl
example : vocationalEducationStructure4 true true true true true = true := rfl
example : vocationalEducationStructure4 true true true false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市职业教育条例».Extra4
