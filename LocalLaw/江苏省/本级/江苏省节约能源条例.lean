import Std

/- 《江苏省节约能源条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省节约能源条例»

/- 原文
第三十二条　服务行业应当在保证服务功能的前提下，选用能源利用效率高、能耗低的产品或者服务方式、服务项目，并加强对耗能设备使用和维修的管理。
-/

/- 服务行业用能选用要求。服务行业须在保证服务功能的前提下选用能源利用效率高、能耗低的产品、服务方式或项目。 -/
def article32ChoiceMeetsCriteria (preservesFunction highEfficiency lowConsumption : Bool) : Bool :=
  preservesFunction && highEfficiency && lowConsumption

theorem efficientServiceChoiceMeetsCriteria (preservesFunction : Bool) :
    article32ChoiceMeetsCriteria preservesFunction true true = preservesFunction := by
  cases preservesFunction <;> decide

example : article32ChoiceMeetsCriteria true true true = true := by decide
example : article32ChoiceMeetsCriteria true true false = false := by decide

/- 原文
第四十九条　违反本条例第十五条第三款规定，设计、建设单位使用国家明令淘汰的用能设备或者生产工艺的，由节能主管部门责令停止使用，没收国家明令淘汰的用能设备；情节严重的，可以由节能主管部门提出意见，报请本级人民政府按照国务院规定的权限责令停业整顿或者关闭。
-/

/- 严重节能违法的报请条件。设计、建设单位违规使用国家明令淘汰的用能设备或生产工艺，且情节严重时，节能主管部门可提出意见并报请本级人民政府依权限处理。 -/
def article49ReferralPermitted (designOrConstructionUnit violatesArticle15Paragraph3
    eliminatedEquipment eliminatedProcess serious : Bool) : Bool :=
  designOrConstructionUnit && violatesArticle15Paragraph3 &&
    (eliminatedEquipment || eliminatedProcess) && serious

theorem seriousUseOfEliminatedProcessPermitsReferral (eliminatedEquipment : Bool) :
    article49ReferralPermitted true true eliminatedEquipment true true = true := by
  cases eliminatedEquipment <;> decide

example : article49ReferralPermitted true true true false true = true := by decide
example : article49ReferralPermitted true true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省节约能源条例»
