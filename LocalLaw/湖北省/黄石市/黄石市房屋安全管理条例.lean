import Std

/- 《黄石市房屋安全管理条例》
黄石市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市房屋安全管理条例»

/- 原文
第十八条　房屋装修工程施工前，房屋所有权人或者实际使用人、管理人应当向物业服务企业或者其他物业管理人备案；没有实行物业管理的向业主委员会或者居（村）民委员会备案。
物业服务企业或者其他物业管理人、业主委员会或者居（村）民委员会应当将房屋装修的禁止行为等注意事项书面告知房屋所有权人或者实际使用人、管理人及其委托的装饰装修企业或者其他施工人员。
-/

/- 第一款。房屋装修工程施工前备案。实行物业管理的向物业服务企业或者其他物业管理人备案。其余向业主委员会或者居（村）民委员会备案。 -/
inductive RenovationFilingRecipient where
  | propertyService | otherPropertyManager | ownersCommittee | residentsCommittee
  deriving DecidableEq

def renovationFilingComplies
    (beforeConstruction propertyManaged : Bool) (recipient : RenovationFilingRecipient) : Bool :=
  beforeConstruction && (if propertyManaged then
    decide (recipient = .propertyService ∨ recipient = .otherPropertyManager)
  else
    decide (recipient = .ownersCommittee ∨ recipient = .residentsCommittee))

theorem unmanagedOwnersCommitteeFiling :
    renovationFilingComplies true false .ownersCommittee = true := rfl

example : renovationFilingComplies true true .propertyService = true := rfl
example : renovationFilingComplies true true .residentsCommittee = false := rfl
example : renovationFilingComplies false false .ownersCommittee = false := rfl

/- 原文
第二十七条　房屋安全责任人是治理危险房屋的责任主体。相邻危险房屋的各房屋安全责任人，应当依法共同履行危险房屋的治理责任。
-/

/- 第二句。相邻危险房屋的各房屋安全责任人应依法共同治理。 -/
def jointRemediationRequired (adjacent firstDangerous secondDangerous : Bool) : Bool :=
  adjacent && firstDangerous && secondDangerous

theorem adjacentDangerousHousesTriggerJointDuty :
    jointRemediationRequired true true true = true := rfl

example : jointRemediationRequired true true true = true := rfl
example : jointRemediationRequired true true false = false := rfl
example : jointRemediationRequired false true true = false := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市房屋安全管理条例»
