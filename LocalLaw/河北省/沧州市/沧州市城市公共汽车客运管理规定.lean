import Std

/- 《沧州市城市公共汽车客运管理规定》
沧州市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
-/

namespace LocalLaw.«河北省».«沧州市».«沧州市城市公共汽车客运管理规定»

/- 原文
第二条　本规定所称城市公共汽车客运，是指在市、县级人民政府确定的区域内，运用符合国家有关标准和规定的公共汽车和有关系统、设施，按照核准的线路、站点、时间和票价运营，为社会公众提供基本出行服务。
-/

/- 城市公共汽车客运定义。同时考虑确定区域、车辆和设施合规、核准运营要求及公众基本出行服务 -/
def cityBusService (designatedArea compliantEquipment approvedOperations publicBasicService : Bool) : Bool :=
  designatedArea && compliantEquipment && approvedOperations && publicBasicService

theorem busServiceDefinitionIff (area equipment operations service : Bool) :
    cityBusService area equipment operations service = true ↔
      area = true ∧ equipment = true ∧ operations = true ∧ service = true := by
  cases area <;> cases equipment <;> cases operations <;> cases service <;> decide

example : cityBusService true true true true = true := by decide
example : cityBusService true true false true = false := by decide

/- 原文
第十九条　乘客应当遵守下列规定：
（一）听从驾驶员的指引，排队等车、按序乘车，按规定支付乘车费；
（二）不得携带易燃、易爆、剧毒、管制刀具等危险品乘车，应当配合做好安检工作；
（三）不得有强行上下车、抢夺方向盘、殴打驾驶员等干扰正常工作，影响行车安全的行为；
（四）不得在车内吸烟、随地吐痰或者向车内外丢弃纸屑、果皮等物品；
（五）除导盲犬等残障人士的扶助犬外，不得携带其他宠物乘车；
（六）不得擅自操作、破坏车辆以及相关设施、设备；
（七）不得在车内从事营销、行乞以及散发宣传品等活动；
（八）学龄前儿童以及不能辨认或者不能控制自己行为的人，应当在看护人的陪护下乘车；
（九）法律、法规规定的其他事项。
-/

/- 第五项扶助犬例外。宠物乘车限制对残障人士的扶助犬设例外 -/
def petRestricted (hasPet assistanceDog : Bool) : Bool :=
  hasPet && !assistanceDog

theorem petRestrictionIff (hasPet assistanceDog : Bool) :
    petRestricted hasPet assistanceDog = true ↔
      hasPet = true ∧ assistanceDog = false := by
  cases hasPet <;> cases assistanceDog <;> decide

example : petRestricted true false = true := by decide
example : petRestricted true true = false := by decide

end LocalLaw.«河北省».«沧州市».«沧州市城市公共汽车客运管理规定»
