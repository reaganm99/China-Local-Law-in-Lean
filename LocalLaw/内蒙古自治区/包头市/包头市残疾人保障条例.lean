import Std

/- 《包头市残疾人保障条例》
包头市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286855602704
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市残疾人保障条例»

/- 原文
第二十条　用人单位安排残疾人就业，应当与残疾职工签订劳动合同；按时足额支付残疾职工工资，并依法缴纳养老、医疗、失业、工伤及生育等社会保险；对合同期满的残疾职工优先续签合同。
-/

/- 用人单位安排残疾人就业时的劳动合同与待遇。应签订劳动合同、按时足额支付工资并依法缴纳社会保险 -/
def meetsEmploymentBasics (signed onTime paidInFull insured : Bool) : Prop :=
  signed = true ∧ onTime = true ∧ paidInFull = true ∧ insured = true

theorem wageConditionsNecessary (signed onTime paidInFull insured : Bool)
    (compliance : meetsEmploymentBasics signed onTime paidInFull insured) :
    onTime = true ∧ paidInFull = true :=
  ⟨compliance.2.1, compliance.2.2.1⟩

example : meetsEmploymentBasics true true true true := by unfold meetsEmploymentBasics; decide
example : ¬ meetsEmploymentBasics true true false true := by unfold meetsEmploymentBasics; decide

/- 原文
第二十三条　市和旗县区人民政府要制定措施，完善残疾人社会保障机制，通过多种渠道救助生活困难的残疾人和残疾人家庭，保障和改善残疾人的基本生活。
丧失劳动能力、无扶养人或者扶养人不具有扶养能力、无生活来源的残疾人，在城镇的，由社会福利院收养；在农村牧区的，由敬老院收养或者按“五保”规定供养。
市和旗县区人民政府鼓励和扶持社会力量，兴办残疾人供养、托养服务机构。
-/

/- 城镇残疾人的社会福利院收养条件。丧失劳动能力、无生活来源且无扶养人或其无扶养能力时，城镇对象由社会福利院收养 -/
def qualifiesForUrbanWelfareHome (urban unableToWork noIncome noSupporter supporterIncapable : Bool) : Prop :=
  urban = true ∧ unableToWork = true ∧ noIncome = true ∧
    (noSupporter = true ∨ supporterIncapable = true)

theorem incapableSupporterSatisfiesCondition (noSupporter : Bool) :
    qualifiesForUrbanWelfareHome true true true noSupporter true :=
  ⟨rfl, rfl, rfl, Or.inr rfl⟩

example : qualifiesForUrbanWelfareHome true true true false true := by
  unfold qualifiesForUrbanWelfareHome
  decide
example : ¬ qualifiesForUrbanWelfareHome true true true false false := by
  unfold qualifiesForUrbanWelfareHome
  decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市残疾人保障条例»
