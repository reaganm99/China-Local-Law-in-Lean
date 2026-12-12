import Std

/- 《金华两头乌猪产业发展促进条例》
金华市人民代表大会常务委员会 · 索引公布日 2025-04-18，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
-/

namespace LocalLaw.«浙江省».«金华市».«金华两头乌猪产业发展促进条例»

/- 原文
第二十一条　市、县（市、区）人民政府应当设立金华两头乌产业基金或者专项资金，重点支持保种育种、生态养殖、精深加工、产品开发、冷链物流、品牌保护等，推动金华两头乌全产业链发展。
-/

/- 市、县（市、区）人民政府的产业资金安排。产业基金与专项资金可择一设立 -/
def industryFundingSetUp (industryFund specialFunding : Bool) : Bool :=
  industryFund || specialFunding

theorem specialFundingSuffices (industryFund : Bool) :
    industryFundingSetUp industryFund true = true := by
  cases industryFund <;> decide

example : industryFundingSetUp true false = true := by decide
example : industryFundingSetUp false false = false := by decide

/- 原文
第二十四条　本条例涉及的鼓励和支持性规定，市人民政府应当制定具体措施，向社会公布并向市人大常委会报告，并依法备案。
-/

/- 市人民政府落实鼓励和支持性规定。具体措施须制定、公布、向市人大常委会报告并依法备案 -/
def supportMeasuresCompleted (formulated published reported lawfullyFiled : Bool) : Bool :=
  formulated && published && reported && lawfullyFiled

theorem filingRemainsNecessary (formulated published reported : Bool) :
    supportMeasuresCompleted formulated published reported false = false := by
  cases formulated <;> cases published <;> cases reported <;> decide

example : supportMeasuresCompleted true true true true = true := by decide
example : supportMeasuresCompleted true true false true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华两头乌猪产业发展促进条例»
