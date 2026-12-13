import Std

/- 《遂宁市文明行为促进条例》
遂宁市人民代表大会常务委员会 · 索引公布日 2020-10-12，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175641749e82f1c
-/

namespace LocalLaw.«四川省».«遂宁市».«遂宁市文明行为促进条例»

/- 原文
第八条　积极践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。
-/

/- 家庭美德的列举。勤俭持家、邻里互助均是本条列举的家庭美德。 -/
def familyVirtues (frugalHousekeeping neighborlyHelp : Bool) : Bool :=
  frugalHousekeeping && neighborlyHelp

theorem familyVirtuesIncludeNeighborlyHelp (frugalHousekeeping neighborlyHelp : Bool) (h : familyVirtues frugalHousekeeping neighborlyHelp = true) :
    neighborlyHelp = true := by
  cases frugalHousekeeping <;> cases neighborlyHelp <;> simp [familyVirtues] at *

example : familyVirtues true true = true := rfl
example : familyVirtues true false = false := rfl

/- 原文
第十三条　维护社区和谐，遵守下列规范：
（一）爱护社区公共物业和其他公用设施设备；
（二）文明饲养宠物，避免宠物影响环境卫生、惊扰他人；
（三）规范有序停放车辆，电动车辆在指定位置充电；
（四）保持公共通道畅通，不占用消防通道和公共区域；
（五）其他维护社区和谐的文明行为规范。
-/

/- 第三项车辆停放和充电。应规范有序停放车辆，电动车辆应当在指定位置充电。 -/
def communityVehicleConduct (orderlyParking designatedCharging : Bool) : Bool :=
  orderlyParking && designatedCharging

theorem chargingRequiresDesignatedLocation (orderlyParking designatedCharging : Bool) (h : communityVehicleConduct orderlyParking designatedCharging = true) :
    designatedCharging = true := by
  cases orderlyParking <;> cases designatedCharging <;> simp [communityVehicleConduct] at *

example : communityVehicleConduct true true = true := rfl
example : communityVehicleConduct true false = false := rfl

end LocalLaw.«四川省».«遂宁市».«遂宁市文明行为促进条例»
