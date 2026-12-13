import Std

/- 《合肥市劳动用工条例》
合肥市人民代表大会常务委员会 · 索引公布日 2018-06-08，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市劳动用工条例»

/- 原文
第二十三条　用人单位已按照国家和地方有关改制、主辅分离、政策性破产、企业关闭退出和富余人员安置等规定，与劳动者办理了解除劳动合同手续并依法支付经济补偿的，新用人单位与劳动者在计算支付经济补偿的工作年限时，原用人单位的工作年限不连续计算。
-/

/- 全文。所列转制情形原单位已办理解除并依法付补偿时，新单位计补偿工龄不连续计入原工龄。 -/
def priorServiceExcluded23 (coveredRestructuring terminationCompleted compensationLawfullyPaid newEmployerCalculates : Bool) : Bool := coveredRestructuring && terminationCompleted && compensationLawfullyPaid && newEmployerCalculates
theorem priorServiceExcluded23Positive : priorServiceExcluded23 true true true true = true := rfl
example : priorServiceExcluded23 true true true true = true := rfl
example : priorServiceExcluded23 true true false true = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市劳动用工条例»
