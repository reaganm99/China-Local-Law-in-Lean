import Std

/- 《池州市农村村民住房建设管理条例》
池州市人民代表大会常务委员会 · 索引公布日 2022-04-08，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
-/

namespace LocalLaw.«安徽省».«池州市».«池州市农村村民住房建设管理条例»

/- 原文
第三十七条　违反本条例规定，农村村民未经批准或者采取欺骗手段获取批准，非法占用土地建设住房的，或者未取得乡村建设规划许可证，或者未按照乡村建设规划许可证的规定进行建设的，依照《中华人民共和国土地管理法》和有关法律、法规的规定进行处罚。
-/

/- 违法建设住房的处罚转致。农村村民未经批准或骗取批准而非法占地建房，或者无乡村建设规划许可证或未按许可证建设的，依照土地管理法和有关法律法规处罚。 -/
inductive SanctionReferral where
  | landManagementLawAndRelatedLegislation
  deriving DecidableEq

def housingSanctionReferral (ruralVillager illegalLandOccupationForHousing approved
    approvalByFraud planningPermit compliesWithPermit : Bool) : Option SanctionReferral :=
  if ruralVillager && ((illegalLandOccupationForHousing && (!approved || approvalByFraud)) ||
    !planningPermit || !compliesWithPermit) then
    some .landManagementLawAndRelatedLegislation
  else
    none

theorem housingSanction_fraudulentApprovalTriggersReferral :
    housingSanctionReferral true true true true true true =
      some .landManagementLawAndRelatedLegislation := by
  rfl

example : housingSanctionReferral true false true false false false =
    some .landManagementLawAndRelatedLegislation := by decide
example : housingSanctionReferral true false true false true true = none := by decide

end LocalLaw.«安徽省».«池州市».«池州市农村村民住房建设管理条例»
