import Std

/- 《海南藏族自治州快递市场管理条例》
海南藏族自治州人民代表大会 · 索引公布日 2026-10-12，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
-/

namespace LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州快递市场管理条例»

/- 原文
第九条　自治州、县人民政府及其有关部门应当加快培育数字寄递新业态新模式，推动快递业数字化发展，提升寄递科技水平。
鼓励经营快递业务的企业合规使用无人快递车、无人机等运载工具，推广应用智能快件箱、智能安检、自动化分拣等设备。
-/

/- 数字寄递发展职责。自治州、县政府及其有关部门应推进数字寄递业态培育和快递业数字化发展。 -/
def digitalDeliveryDevelopmentDuty (prefecture county relevantDepartment : Bool) : Bool :=
  prefecture || county || relevantDepartment

theorem relevantDepartmentDevelopsDigitalDelivery (prefecture county : Bool) :
    digitalDeliveryDevelopmentDuty prefecture county true = true := by
  cases prefecture <;> cases county <;> rfl

example : digitalDeliveryDevelopmentDuty false true false = true := rfl
example : digitalDeliveryDevelopmentDuty false false false = false := rfl

/- 原文
第十七条　经营快递业务的企业应当落实安全生产责任制，建立健全寄递安全制度，及时消除寄递安全事故隐患。经营快递业务的企业收寄快件和快递用户交寄快件，应当遵守国家有关禁止寄递或者限制寄递物品的规定。
经营快递业务的企业发现快递用户交寄禁止寄递物品的，应当拒绝收寄；发现已经收寄的快件中有疑似禁止寄递物品的，立即停止分拣、运输、投递。对快件中依法应当没收、销毁或者可能涉及违法犯罪的物品，经营快递业务的企业应当立即向有关部门报告并配合调查处理；对其他禁止寄递物品以及限制寄递物品，应当按照国家有关规定处理。
-/

/- 报告和配合调查义务。快件中物品依法应当没收、销毁或可能涉及违法犯罪时，经营快递业务的企业应立即报告并配合调查。 -/
def postalReportingAndCooperationRequired
    (courierOperator confiscationRequired destructionRequired possibleOffence : Bool) : Bool :=
  courierOperator && (confiscationRequired || destructionRequired || possibleOffence)

theorem suspectedOffenceTriggersPostalReporting (confiscation destruction : Bool) :
    postalReportingAndCooperationRequired true confiscation destruction true = true := by
  cases confiscation <;> cases destruction <;> rfl

example : postalReportingAndCooperationRequired true true false false = true := rfl
example : postalReportingAndCooperationRequired true false false false = false := rfl

end LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州快递市场管理条例»
