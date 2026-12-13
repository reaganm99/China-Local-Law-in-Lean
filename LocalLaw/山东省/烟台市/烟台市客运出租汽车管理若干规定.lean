import Std

/- 《烟台市客运出租汽车管理若干规定》
烟台市人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-07-25
https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市客运出租汽车管理若干规定»

/- 原文
第五条　从事客运出租汽车经营的车辆应当安装符合国家和行业标准的具有行驶记录功能的卫星定位装置、应急报警装置，并根据交通运输主管部门的相关要求安装车内监控等信息化设备。
前款信息化装置和设备使用过程中涉及的个人信息数据的处理，应当遵守数据安全和个人信息保护等有关法律、法规。
-/

/- 第二款数据处理。设备使用中涉及的个人信息数据处理应遵守数据安全和个人信息保护等规定。 -/
def taxiDataCompliance (dataSecurity personalInformationProtection : Bool) : Bool := dataSecurity && personalInformationProtection
theorem personalInformationComplianceRequired (dataSecurity : Bool) : taxiDataCompliance dataSecurity false = false := by cases dataSecurity <;> rfl
example : taxiDataCompliance true true = true := by decide
example : taxiDataCompliance true false = false := by decide

/- 原文
第十一条　客运出租汽车驾驶员利用客运出租汽车从事违法活动或者在经营活动中以侮辱、殴打等方式侵害他人合法权益，受到行政拘留处罚或者刑事处罚的，由交通运输主管部门吊销客运出租汽车驾驶员从业资格证件。
-/

/- 从业资格吊销。驾驶员实施条列行为并受到行政拘留或刑事处罚，由交通运输主管部门吊销从业资格。 -/
def transportAuthorityRevokes (listedConduct administrativeDetention criminalPunishment : Bool) : Bool := listedConduct && (administrativeDetention || criminalPunishment)
theorem qualifyingMisconductRequired (detention punishment : Bool) : transportAuthorityRevokes false detention punishment = false := rfl
example : transportAuthorityRevokes true false true = true := by decide
example : transportAuthorityRevokes true false false = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市客运出租汽车管理若干规定»
