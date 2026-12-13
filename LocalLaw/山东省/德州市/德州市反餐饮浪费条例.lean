import Std

/- 《德州市反餐饮浪费条例》
德州市人民代表大会常务委员会 · 索引公布日 2022-12-22，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b
-/

namespace LocalLaw.«山东省».«德州市».«德州市反餐饮浪费条例»

/- 原文
第三条　反餐饮浪费坚持厉行节约、反对浪费的方针，遵循政府主导、部门监管、行业推进、单位自律、公众参与、社会监督的原则。
-/

/- 治理原则。六项治理原则依原文顺序编号 -/
def foodWasteGovernancePrinciple (principle : Nat) : Bool := decide (1 ≤ principle ∧ principle ≤ 6)
theorem foodWasteGovernancePrincipleCase : foodWasteGovernancePrinciple 6 = true := by rfl
example : foodWasteGovernancePrinciple 5 = true := by decide
example : foodWasteGovernancePrinciple 7 = false := by decide

/- 原文
第九条　鼓励餐饮服务经营者采取下列反餐饮浪费措施：
（一）在菜单上标注食品主辅配料、口味、分量、规格、建议消费人数等信息，为消费者提供点餐提示；
（二）提供分餐服务；
（三）引导餐饮消费"光盘行动"，提示消费者餐后打包带走剩余饭菜，提供打包服务，并可以通过打折、积分、免费停车、优惠券等多种形式给予节约用餐消费者鼓励；
（四）鼓励自助餐服务单位建立备餐评估、供餐巡视等制度，及时调整餐饮品种和供应数量，可以采取事先约定的方式，对造成浪费的消费者收取相应费用。
-/

/- 自助餐浪费费用。自助餐服务单位可依事先约定对造成浪费者收费 -/
def buffetWasteChargeAllowed (buffet priorAgreement causedWaste : Bool) : Bool := buffet && priorAgreement && causedWaste
theorem buffetWasteChargeAllowedCase : buffetWasteChargeAllowed true false true = false := by rfl
example : buffetWasteChargeAllowed true true true = true := by decide
example : buffetWasteChargeAllowed true false true = false := by decide

end LocalLaw.«山东省».«德州市».«德州市反餐饮浪费条例»
