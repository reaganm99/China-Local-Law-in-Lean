import Std

/- 《驻马店市城市公共汽车客运条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2022-11-18，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市城市公共汽车客运条例»

/- 原文
第二十二条　城市公共汽车客运经营者应当文明经营、安全运营，制定和实施作业计划，合理调度运营车辆和从业人员，保障社会公众的正常出行，并遵守以下规定：
（一）按照规定的线路、时间、站点、班次和车型运营；
（二）执行政府规定的票价标准和对特殊人群的减免规定，并提供发票；
（三）在规定位置设置老、幼、病、残、孕乘客专用座位；
（四）在无人售票车辆上配置符合规定的投币箱、电子读卡器、移动支付设备、电子报站等设备；
（五）建立实时查询、车辆运营调度、安全监控、应急处置等智能化信息管理系统；
（六）在车辆内张贴乘车规则、运行线路图、禁烟标识和投诉举报电话等；
（七）车辆整洁卫生，服务设施齐全，安全性能和环保指标符合国家规定的技术规范；
（八）依法应当遵守的其他规定。
-/

/- 第二项。公交经营者须执行政府票价和特殊人群减免规定并提供发票 -/
def meetsFareDuties (usesOfficialFare appliesDiscounts providesInvoice : Bool) : Bool :=
  usesOfficialFare && appliesDiscounts && providesInvoice

theorem invoiceRequiredForFareCompliance (fare discounts : Bool) :
    meetsFareDuties fare discounts false = false := by
  simp [meetsFareDuties]

example : meetsFareDuties true true true = true := by decide
example : meetsFareDuties true false true = false := by decide

/- 原文
第二十五条　乘客应当遵守以下规定：
（一）遵守乘车秩序，在规定的停靠站点依次上下车；
（二）主动交费或者出示免费乘车凭证；
（三）不得食用有刺激性的异味物品；
（四）不得携带畜禽、猫、狗等动物乘车，导盲犬除外；
（五）不得在车厢内吸烟或者向车内外随意吐痰、乱扔垃圾；
（六）不得躺卧、占座、踩踏座椅；
（七）醉酒者、无人监护的精神病患者以及无成年人带领的学龄前儿童不得乘车；
（八）遵守应急管理和突发公共卫生事件应急规定；
（九）其他有关乘车规定。
违反上述规定的，驾驶员、乘务员应当及时制止；不听劝告的，可以拒绝其乘车。
-/

/- 第二项和第四项。乘客主动交费或出示免费凭证，携带动物时仅导盲犬属于本项例外 -/
inductive PassengerAnimal where
  | none | guideDog | restricted

def meetsPassengerFareAndAnimalRules
    (paid freeProof : Bool) (animal : PassengerAnimal) : Bool :=
  (paid || freeProof) && (match animal with
    | .none | .guideDog => true
    | .restricted => false)

theorem paymentDoesNotWaiveAnimalRestriction (freeProof : Bool) :
    meetsPassengerFareAndAnimalRules true freeProof .restricted = false := by
  simp [meetsPassengerFareAndAnimalRules]

example : meetsPassengerFareAndAnimalRules false true .guideDog = true := by decide
example : meetsPassengerFareAndAnimalRules false false .none = false := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市城市公共汽车客运条例»
