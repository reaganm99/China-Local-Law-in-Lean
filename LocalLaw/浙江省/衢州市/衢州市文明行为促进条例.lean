import Std

/- 《衢州市文明行为促进条例》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市文明行为促进条例»

/- 原文
第十八条　使用互联网租赁车辆应当爱护车辆，在规定地点有序停放。
互联网租赁车辆经营企业应当合理、有序投放车辆，采用设置电子停车围栏等技术手段规范停放秩序，加强车辆停放管理，及时清理随意停放影响通行或者市容市貌的车辆。
-/

/- 互联网租赁车辆随意停放的清理。随意停放的车辆影响通行或者市容市貌，经营企业应及时清理 -/
def article18Cleanup (improperlyParked obstructsPassage affectsCityAppearance : Bool) : Bool :=
  improperlyParked && (obstructsPassage || affectsCityAppearance)

theorem article18_cleanup_when_obstructing (affectsCityAppearance : Bool) :
    article18Cleanup true true affectsCityAppearance = true := by
  rfl

example : article18Cleanup true false true = true := by decide
example : article18Cleanup true false false = false := by decide
example : article18Cleanup false true true = false := by decide

/- 原文
第三十三条　居民委员会、村民委员会、业主委员会、行业协会等在依法组织制定居民公约、村规民约、管理规约、行业协会章程时，可以根据本条例规定，对文明行为相关内容予以具体约定，由成员共同遵守。
-/

/- 自治规范中的文明行为约定。有权组织可在依法组织制定所列公约、规约或章程时，依据条例具体约定文明行为内容 -/
def article33MaySpecify (eligibleOrganization lawfullyDrafting basedOnRegulation : Bool) : Bool :=
  eligibleOrganization && lawfullyDrafting && basedOnRegulation

theorem article33_no_permission_without_basis (eligibleOrganization lawfullyDrafting : Bool) :
    article33MaySpecify eligibleOrganization lawfullyDrafting false = false := by
  cases eligibleOrganization <;> cases lawfullyDrafting <;> rfl

example : article33MaySpecify true true true = true := by decide
example : article33MaySpecify true false true = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市文明行为促进条例»
