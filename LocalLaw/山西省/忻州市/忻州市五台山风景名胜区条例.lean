import Std

/- 《忻州市五台山风景名胜区条例》
忻州市人民代表大会常务委员会 · 索引公布日 2022-10-09，施行日 2022-10-09
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市五台山风景名胜区条例»

/- 原文
第七条　五台山风景名胜区规划分为总体规划、详细规划和专项保护规划。
编制五台山风景名胜区规划应当坚持突出五台山文化景观和自然生态环境特色，坚持保护优先的原则，并广泛征求有关部门、社会公众和专家的意见。
-/

/- 风景名胜区规划的意见征求。编制规划需广泛征求有关部门、社会公众和专家三方的意见。 -/
def planningConsultation (departments publicConsulted experts : Bool) : Bool :=
  departments && publicConsulted && experts

theorem planningConsultation_withPublic (departments experts : Bool) :
    planningConsultation departments true experts = true ↔
      departments = true ∧ experts = true := by
  cases departments <;> cases experts <;> decide

example : planningConsultation true true true = true := by decide
example : planningConsultation true true false = false := by decide
example : planningConsultation true false true = false := by decide

/- 原文
第二十七条　风景名胜区的门票收入和风景名胜资源有偿使用费，实行收支两条线管理。
风景名胜区的门票收入和风景名胜资源有偿使用费应当专门用于风景名胜资源的保护和管理以及风景名胜区内所有权人、使用权人损失的补偿。
-/

/- 门票收入和资源有偿使用费的收支管理及用途。两项收入均实行收支两条线，专用于资源保护、管理或景区内所有权人及使用权人的损失补偿。 -/
inductive ScenicRevenueUse where
  | protection
  | management
  | ownerLoss (withinScenicArea : Bool)
  | userLoss (withinScenicArea : Bool)
  | other

def scenicRevenueCheck (separateAccounts : Bool) (use : ScenicRevenueUse) : Bool :=
  separateAccounts && (match use with
  | .protection | .management => true
  | .ownerLoss inside | .userLoss inside => inside
  | .other => false)

theorem outsideCompensation_rejected (separateAccounts : Bool) :
    scenicRevenueCheck separateAccounts (.ownerLoss false) = false ∧
      scenicRevenueCheck separateAccounts (.userLoss false) = false := by
  cases separateAccounts <;> decide

example : scenicRevenueCheck true (.userLoss true) = true := by decide
example : scenicRevenueCheck true (.ownerLoss false) = false := by decide
example : scenicRevenueCheck false .protection = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市五台山风景名胜区条例»
