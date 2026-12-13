import Std

/- 《辽宁省科技创新条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-07-28，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省科技创新条例»

/- 原文
第三条　科技创新应当坚持深化科技体制机制改革，营造良好创新生态；坚持面向科学前沿，提升原始创新能力；坚持发挥市场对创新要素配置的导向作用，推动产业链、创新链、资金链深度融合；坚持发挥人才第一资源作用，充分调动各类创新主体积极性。
-/

/- 科技创新基本原则。将体制改革、原始创新、市场导向与人才作用四项要求一并表示 -/
def article3MeetsPrinciples (systemReform originalInnovation
    marketGuidance talentRole : Bool) : Bool :=
  systemReform && originalInnovation && marketGuidance && talentRole

theorem article3RequiresTalentRole (reform innovation market : Bool) :
    article3MeetsPrinciples reform innovation market false = false := by
  cases reform <;> cases innovation <;> cases market <;> decide

example : article3MeetsPrinciples true true true true = true := by decide
example : article3MeetsPrinciples true true false true = false := by decide

/- 原文
第三十八条　对于利用财政性资金设立的科研项目，科研人员具有自主选择和调整技术路线的权利。直接费用中除新增单价五十万元以上的设备费预算总额调增外，其他科目费用调剂权全部下放给项目承担单位，间接费用按照不超过直接费用扣除设备购置费用的一定比例核定，间接费用中的绩效支出不设比例限制，可以提高智力密集型项目的间接费用核定比例。
-/

/- 财政科研项目直接费用调剂。项目承担单位的直接费用调剂权排除新增单价达到五十万元的设备费预算总额调增 -/
def article38InstitutionMayReallocate (fiscalProject equipmentBudgetIncrease : Bool)
    (newEquipmentUnitPriceYuan : Nat) : Bool :=
  fiscalProject && !(equipmentBudgetIncrease && decide (500000 ≤ newEquipmentUnitPriceYuan))

theorem article38ThresholdIncludedInException :
    article38InstitutionMayReallocate true true 500000 = false := by decide

example : article38InstitutionMayReallocate true true 499999 = true := by decide
example : article38InstitutionMayReallocate true false 500000 = true := by decide
example : article38InstitutionMayReallocate false false 0 = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省科技创新条例»
