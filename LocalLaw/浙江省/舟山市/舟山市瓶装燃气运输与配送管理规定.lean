import Std

/- 《舟山市瓶装燃气运输与配送管理规定》
舟山市人民代表大会常务委员会 · 索引公布日 2024-06-15，施行日 2024-11-01
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市瓶装燃气运输与配送管理规定»

/- 原文
第十二条　瓶装燃气配送应当综合考虑不同配送区域的地理环境、道路交通条件等因素，使用符合安全技术条件的车辆。具体办法由市城市管理部门会同交通运输、公安、市场监督管理等部门制定。
-/

/- 末句制定机关。市城市管理部门会同交通运输、公安、市场监督管理等部门制定具体办法。 -/
def deliveryRuleHasNamedParticipants
    (cityManagement transport publicSecurity marketRegulator : Bool) : Bool :=
  cityManagement && transport && publicSecurity && marketRegulator

theorem deliveryRuleNeedsMarketRegulator (cityManagement transport publicSecurity : Bool) :
    deliveryRuleHasNamedParticipants cityManagement transport publicSecurity false = false := by
  cases cityManagement <;> cases transport <;> cases publicSecurity <;> decide

example : deliveryRuleHasNamedParticipants true true true true = true := by decide
example : deliveryRuleHasNamedParticipants true false true true = false := by decide

/- 原文
第十四条　对不具备设置瓶装燃气供应站条件的偏远区域，瓶装燃气经营者可以在符合安全条件的场所设置瓶装燃气便民服务点，保障瓶装燃气供应。具体办法由市城市管理部门会同资源规划、市场监督管理、消防救援等部门和机构制定。
-/

/- 末句制定机关。市城市管理部门会同资源规划、市场监督管理、消防救援等部门和机构制定具体办法。 -/
def servicePointRuleHasNamedParticipants
    (cityManagement resourcePlanning marketRegulator fireRescue : Bool) : Bool :=
  cityManagement && resourcePlanning && marketRegulator && fireRescue

theorem servicePointRuleNeedsResourcePlanning (cityManagement marketRegulator fireRescue : Bool) :
    servicePointRuleHasNamedParticipants cityManagement false marketRegulator fireRescue = false := by
  cases cityManagement <;> cases marketRegulator <;> cases fireRescue <;> decide

example : servicePointRuleHasNamedParticipants true true true true = true := by decide
example : servicePointRuleHasNamedParticipants true true true false = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市瓶装燃气运输与配送管理规定»
