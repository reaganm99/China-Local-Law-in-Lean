import Std

/- 《上海市集体合同条例》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285bdb791b29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285bdb791b29
-/

namespace LocalLaw.«上海市».«本级».«上海市集体合同条例»

/- 原文
第十三条　工资集体协商一般包括下列内容：
（一）工资分配制度、工资标准、工资分配形式和工资支付办法；
（二）职工年度平均工资水平的调整幅度；
（三）奖金、津贴、补贴等分配办法；
（四）加班工资以及试用期、病假、事假等期间的工资待遇；
（五）双方认为应当协商的其他工资事项。
-/

/- 全文。工资集体协商范围包括工资标准分配、年度调整、奖金津补贴、加班及休假等。 -/
def collectiveWageTopics13 (wageNegotiation paymentSystem annualAdjustment allowances leaveOvertime otherAgreedItem : Bool) : Bool := wageNegotiation && (paymentSystem || annualAdjustment || allowances || leaveOvertime || otherAgreedItem)
theorem collectiveWageTopics13Positive : collectiveWageTopics13 true false false false true false = true := rfl
example : collectiveWageTopics13 true false false false true false = true := rfl
example : collectiveWageTopics13 false false false false true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市集体合同条例»
