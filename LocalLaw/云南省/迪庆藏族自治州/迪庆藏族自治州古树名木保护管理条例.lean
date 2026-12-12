import Std

/- 《迪庆藏族自治州古树名木保护管理条例》
迪庆藏族自治州人民代表大会常务委员会 · 索引公布日 2020-08-11，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
-/

namespace LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州古树名木保护管理条例»

/- 原文
第十六条　在古树名木树冠垂直投影外5米范围周边，建设工程施工影响古树名木正常生长的，建设单位应当采取避让措施；无法避让的，建设单位应当在施工前制定保护方案并组织实施。古树名木行政主管部门可以根据古树名木保护的需要，向建设单位提出相应的保护要求，并加强监督检查。
-/

/- 古树名木周边建设工程。用已位于树冠垂直投影外侧的施工点至投影边界的厘米距离、是否影响生长及能否避让刻画建设单位义务。 -/
inductive ConstructionDuty where
  | none
  | avoid
  | planBeforeWorksAndImplement
  deriving DecidableEq

def constructionDuty
    (distanceCm : Nat) (affectsGrowth canAvoid : Bool) : ConstructionDuty :=
  if distanceCm ≤ 500 ∧ affectsGrowth = true then
    if canAvoid then .avoid else .planBeforeWorksAndImplement
  else
    .none

theorem unavoidableImpactRequiresProtectionPlan
    (distanceCm : Nat) (withinRange : distanceCm ≤ 500) :
    constructionDuty distanceCm true false = .planBeforeWorksAndImplement := by
  simp [constructionDuty, withinRange]

example : constructionDuty 500 true true = .avoid := by decide
example : constructionDuty 500 true false = .planBeforeWorksAndImplement := by decide
example : constructionDuty 501 true false = .none := by decide

/- 原文
第二十条　任何单位和个人不得擅自处理未经确认死亡并注销的古树名木。
古树名木死亡的，养护责任人应当及时向县级古树名木行政主管部门报告，经查明原因并且明确责任后，上报州级古树名木行政主管部门核准，予以注销。因人为因素故意导致古树名木死亡的，依法追究相关法律责任后核准注销。
除具有重要文化、景观、科研价值的应当采取相应措施予以保留外，已注销死亡的古树名木，可以由所有权人依法处置。
-/

/- 已死亡古树名木的所有权人处置。将确认死亡、已注销和重要文化、景观、科研价值作为本条所规定的处置条件。 -/
def ownerDisposalAllowed
    (deathConfirmed deregistered cultural landscape research : Bool) : Bool :=
  deathConfirmed && deregistered && !(cultural || landscape || research)

theorem retentionValuePrecludesOwnerDisposal
    (cultural landscape research : Bool)
    (hasRetentionValue : (cultural || landscape || research) = true) :
    ownerDisposalAllowed true true cultural landscape research = false := by
  simp [ownerDisposalAllowed, hasRetentionValue]

example : ownerDisposalAllowed true true false false false = true := rfl
example : ownerDisposalAllowed true true false true false = false := rfl
example : ownerDisposalAllowed true false false false false = false := rfl

end LocalLaw.«云南省».«迪庆藏族自治州».«迪庆藏族自治州古树名木保护管理条例»
