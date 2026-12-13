import Std

/- 《滁州市养老服务促进条例》
滁州市人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市养老服务促进条例»

/- 原文
第十六条　市、县（市、区）人民政府应当完善居家养老服务政策，推动和支持社会力量，按照安全优质、价格合理的原则，为老年人提供下列居家养老服务：
（一）托养服务、生活照料、家政服务等日常生活服务；
（二）关怀访视、情绪疏导、心理咨询、生活陪伴等精神慰藉服务；
（三）家庭护理、保健指导、医疗康复、安宁疗护等医疗卫生健康服务；
（四）安全指导、安全监测、紧急救援、应急救助等安全服务；
（五）文化娱乐、体育健身、休闲养生等文化教育服务；
（六）法律咨询、人民调解等法律服务；
（七）其他适合居家老年人的服务。
-/

/- 第一项、第五项和第六项。市、县级政府推动和支持社会力量按照安全优质、价格合理的原则提供所列居家养老服务，模型取日常生活、文化教育和法律服务为例 -/
inductive HomeService where
  | dailyLiving | culturalEducation | legal | other
  deriving DecidableEq

def withinHomeServiceSubset (service : HomeService) : Prop :=
  service = .dailyLiving ∨ service = .culturalEducation ∨ service = .legal

def meetsSupportStandard (service : HomeService) (safeQuality reasonablePrice : Bool) : Prop :=
  withinHomeServiceSubset service ∧ safeQuality = true ∧ reasonablePrice = true

theorem homeLegalServiceNeedsBothStandards (safeQuality reasonablePrice : Bool)
    (supported : meetsSupportStandard .legal safeQuality reasonablePrice) :
    safeQuality = true ∧ reasonablePrice = true :=
  supported.2

example : meetsSupportStandard .legal true true := ⟨Or.inr (Or.inr rfl), rfl, rfl⟩
example : ¬ meetsSupportStandard .legal true false := fun h => Bool.noConfusion h.2.2

end LocalLaw.«安徽省».«滁州市».«滁州市养老服务促进条例»
