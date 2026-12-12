import Std

/- 《广西壮族自治区产品质量监督管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2019-07-25，施行日 2019-07-25
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区产品质量监督管理条例»

/- 原文
第十条　承担产品质量检验工作的产品质量检验机构，应当执行产品质量检验规范和标准，抽样检验的产品数量应当符合国家和自治区市场监督管理部门的有关规定，并出具抽样单。
承担产品质量检验工作的产品质量检验机构，在检验前应当妥善保管已抽取的样品，保持其原有状况。检验后的样品，除已正常耗损或者国家和自治区另有规定外，应当全部返还被检查人。
承担产品质量检验工作的机构和人员，应当依法按照有关标准，客观、公正地出具检验结果。
-/

/- 第二款检验后样品返还。样品正常耗损或国家、自治区另有规定时排除一般返还要求。 -/
def sampleReturnRequired (consumedNormally nationalException regionalException : Bool) : Bool :=
  !(consumedNormally || nationalException || regionalException)

theorem returnRequiredWithoutExceptions :
    sampleReturnRequired false false false = true := by decide

example : sampleReturnRequired true false false = false := by decide
example : sampleReturnRequired false false true = false := by decide

/- 原文
第十二条　承担产品质量检验工作的产品质量检验机构，应当按照市场监督管理部门规定的期限报告检验结果。市场监督管理部门应当在收到检验结果之日起七日内将结果通知被检查人。
生产者、销售者对检验结果有异议的，可以在收到检验结果之日起十五日内向实施监督检查的市场监督管理部门或者其上级市场监督管理部门申请复检。
-/

/- 第二款复检申请。生产者或销售者收到结果后有异议，在十五日内向原检查机关或其上级申请复检。 -/
def mayRequestReinspection (producer seller disputes inspectingAgency superiorAgency : Bool)
    (elapsedDays : Nat) : Bool :=
  (producer || seller) && disputes && (inspectingAgency || superiorAgency) &&
    decide (elapsedDays ≤ 15)

theorem reinspectionDeadlineBoundary :
    mayRequestReinspection true false true true false 15 = true ∧
    mayRequestReinspection true false true true false 16 = false := by decide

example : mayRequestReinspection false true true false true 10 = true := by decide
example : mayRequestReinspection false true true false false 10 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区产品质量监督管理条例»
