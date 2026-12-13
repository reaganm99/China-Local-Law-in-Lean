import Std

/- 《马鞍山市文物保护条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2022-06-01，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市文物保护条例»

/- 原文
第十八条　国有不可移动文物由使用人负责修缮、保养；非国有不可移动文物由所有人负责修缮、保养。不可移动文物所有权不明确、国有不可移动文物无使用人或者使用人不明确的，所在地县级人民政府负责修缮、保养。
-/

/- 不可移动文物修缮和保养责任。权属不明或国有文物无明确使用人时，由所在地县级人民政府负责 -/
inductive RelicOwnership where
  | state | nonState | unclear
  deriving DecidableEq

inductive RelicUser where
  | identified | absent | unclear
  deriving DecidableEq

inductive RelicMaintainer where
  | user | owner | countyGovernment
  deriving DecidableEq

def relicMaintainer : RelicOwnership → RelicUser → RelicMaintainer
  | .state, .identified => .user
  | .state, _ => .countyGovernment
  | .nonState, _ => .owner
  | .unclear, _ => .countyGovernment

theorem stateRelicWithoutIdentifiedUserUsesCounty (user : RelicUser)
    (h : user ≠ .identified) : relicMaintainer .state user = .countyGovernment := by
  cases user with
  | identified => exact False.elim (h rfl)
  | absent => rfl
  | unclear => rfl

example : relicMaintainer .unclear .identified = .countyGovernment := rfl
example : relicMaintainer .nonState .absent ≠ .countyGovernment := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市文物保护条例»
