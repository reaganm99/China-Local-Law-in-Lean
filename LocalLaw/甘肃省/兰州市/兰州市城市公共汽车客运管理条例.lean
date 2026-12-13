import Std

/- 《兰州市城市公共汽车客运管理条例》
兰州市人民代表大会常务委员会 · 索引公布日 2017-08-07，施行日 2017-11-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市城市公共汽车客运管理条例»

/- 原文
第一条　为了促进畅交通、治污染和公共汽车（含以电力、天然气以及其他燃料为动力的公共电车、公共燃气车等，以下统称为"公共汽车"）客运事业的发展，规范公共汽车客运活动，保障运营安全，提高服务质量，维护公共汽车客运当事人的合法权益，根据有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。发展公交客运、提高服务质量并维护客运当事人合法权益。 -/
def transportPurposeApplies (serviceGrowth serviceQuality lawfulInterests : Bool) : Bool :=
  serviceGrowth && serviceQuality && lawfulInterests
theorem transportPurposeTrigger (serviceGrowth serviceQuality lawfulInterests : Bool) :
    transportPurposeApplies serviceGrowth serviceQuality lawfulInterests = true ↔ (serviceGrowth = true) ∧ (serviceQuality = true) ∧ (lawfulInterests = true) := by
  cases serviceGrowth <;> cases serviceQuality <;> cases lawfulInterests <;> decide
example : transportPurposeApplies true true true = true := by decide
example : transportPurposeApplies true true false = false := by decide

/- 原文
第二十三条　公共汽车客运实行特许经营。特许经营权应当通过招投标的方式取得；以招投标方式无法确定的，由道路运输管理机构从已取得运营权的运营企业中择优选择。
-/

/- 招投标落空时的选择。招投标无法确定时，道路运输管理机构在已取得运营权的运营企业中择优选择。 -/
def alternativeSelectionApplies (tenderUnable existingOperator meritSelection : Bool) : Bool :=
  tenderUnable && existingOperator && meritSelection
theorem alternativeSelectionTrigger (tenderUnable existingOperator meritSelection : Bool) :
    alternativeSelectionApplies tenderUnable existingOperator meritSelection = true ↔ (tenderUnable = true) ∧ (existingOperator = true) ∧ (meritSelection = true) := by
  cases tenderUnable <;> cases existingOperator <;> cases meritSelection <;> decide
example : alternativeSelectionApplies true true true = true := by decide
example : alternativeSelectionApplies true false true = false := by decide

/- 原文
第二十八条　从事公共汽车客运经营的车辆，应符合国家、行业标准和下列规定：
（一）车辆性能符合国家规定的安全技术标准，污染物排放符合相关标准；
（二）车辆整洁、设施完好；
（三）配置智能车载一体化终端、救生锤、灭火器等运营设备和安全设备；
（四）安装具有车辆行驶轨迹记录功能的车载设备、接入具备车辆数据传输、处理和管理的智能化系统平台；
（五）设置老、弱、病、残、孕和怀抱婴幼儿的乘客专用座位；
（六）在规定位置张贴线路走向示意图、运营收费标准、禁烟标志、乘坐规则和投诉联系方式；
（七）车载电子刷卡机或者投币箱等收费设施的价格设置正确，使用功能正常；
（八）法律、法规规定的其他条件。
-/

/- 第六项张贴信息。运营车辆在规定位置应张贴路线示意、收费标准、禁烟标志、乘坐规则和投诉联系方式。 -/
def vehiclePostingApplies (route fare noSmoking rules complaints : Bool) : Bool :=
  route && fare && noSmoking && rules && complaints
theorem vehiclePostingTrigger (route fare noSmoking rules complaints : Bool) :
    vehiclePostingApplies route fare noSmoking rules complaints = true ↔ (route = true) ∧ (fare = true) ∧ (noSmoking = true) ∧ (rules = true) ∧ (complaints = true) := by
  cases route <;> cases fare <;> cases noSmoking <;> cases rules <;> cases complaints <;> decide
example : vehiclePostingApplies true true true true true = true := by decide
example : vehiclePostingApplies true true true true false = false := by decide

/- 原文
第三十四条　乘客应当遵守下列规定：
（一）听从驾驶员、乘务员的指引，排队等车，按序乘车，前门上车，后门下车，按规定支付乘车费；
（二）不得携带易燃、易爆、剧毒、管制刀具等危险品及易污染车厢环境的物品乘车，应当配合驾驶员、乘务员做好安检工作；
（三）不得有强行上下车、抢夺方向盘、殴打驾驶员等严重影响运营安全及妨碍车辆行驶、停靠的危险行为；
（四）不得携带重量、体积、占地面积超过乘坐规则规定的物品上车；
（五）不得在车内吸烟、随地吐痰或者向车内外扔纸屑、果皮等垃圾；
（六）除导盲犬等残障人士的扶助犬外，不得携带其他宠物乘车；
（七）不得冒用、串用他人所持有的优惠票卡；
（八）不得有损坏车内设施或者在车内躺卧、蹬踏座位、将身体任何部位伸出窗外等行为；
（九）不得在车内从事营销、行乞、卖艺及散发宣传品等活动；
（十）学龄前儿童以及醉酒者、精神病患者，应当有他人陪同乘车。
乘客违反本条前款规定，经劝阻拒不改正的，驾驶员、乘务员可以拒绝为其提供运营服务，并可以向相关部门报告。相关部门接到报告后，应当及时处理。对未按照规定支付乘车费的，驾驶员、乘务员应当要求其补交乘车费。
-/

/- 第二款补交车费。乘客未按规定支付乘车费的，驾驶员、乘务员应要求其补交。 -/
def unpaidFareRequestApplies (passenger fareUnpaid : Bool) : Bool :=
  passenger && fareUnpaid
theorem unpaidFareRequestTrigger (passenger fareUnpaid : Bool) :
    unpaidFareRequestApplies passenger fareUnpaid = true ↔ (passenger = true) ∧ (fareUnpaid = true) := by
  cases passenger <;> cases fareUnpaid <;> decide
example : unpaidFareRequestApplies true true = true := by decide
example : unpaidFareRequestApplies true false = false := by decide

/- 原文
第四十七条　违反本条例规定，乘客有下列行为之一的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：
（一）携带易燃、易爆、剧毒等危险品乘车的；
（二）强行上下车、抢夺方向盘、殴打驾驶员的；
（三）故意损坏车内设施的。
-/

/- 第三项设施损坏。乘客故意损坏车内设施的，由公安机关依法处罚。 -/
def facilityDamagePenaltyApplies (passenger intentional facilityDamage : Bool) : Bool :=
  passenger && intentional && facilityDamage
theorem facilityDamagePenaltyTrigger (passenger intentional facilityDamage : Bool) :
    facilityDamagePenaltyApplies passenger intentional facilityDamage = true ↔ (passenger = true) ∧ (intentional = true) ∧ (facilityDamage = true) := by
  cases passenger <;> cases intentional <;> cases facilityDamage <;> decide
example : facilityDamagePenaltyApplies true true true = true := by decide
example : facilityDamagePenaltyApplies true false true = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市城市公共汽车客运管理条例»
