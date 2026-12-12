import Std

/- 《常州市道路交通安全条例》
常州市人民代表大会常务委员会 · 索引公布日 2019-12-09，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
-/

namespace LocalLaw.«江苏省».«常州市».«常州市道路交通安全条例»

/- 原文
第二十条　机动车应当按照规定办理注销登记。对逾期未办理注销登记的机动车，公安机关交通管理部门应当公告机动车登记证书、号牌、行驶证作废，调查核实后符合相关规定的予以注销。
-/

/- 逾期未办理注销登记的处置。逾期未办理注销登记时公安机关交通管理部门应公告登记证书、号牌和行驶证作废，调查核实后符合规定才予注销 -/
def invalidityAnnouncementComplete
    (overdueUnregistered certificate plates drivingPermit : Bool) : Bool :=
  !overdueUnregistered || (certificate && plates && drivingPermit)

def mustCancelAfterOverdue (overdueUnregistered verified meetsRules : Bool) : Bool :=
  overdueUnregistered && verified && meetsRules

theorem overdueBeforeVerification (meetsRules : Bool) :
    invalidityAnnouncementComplete true true true false = false ∧ mustCancelAfterOverdue true false meetsRules = false :=
  ⟨rfl, rfl⟩

example : invalidityAnnouncementComplete true true true true = true := rfl
example : invalidityAnnouncementComplete true false true true = false := rfl
example : invalidityAnnouncementComplete true true false true = false := rfl
example : mustCancelAfterOverdue true true true = true := rfl
example : mustCancelAfterOverdue true true false = false := rfl

/- 原文
第三十七条　发生道路交通事故，仅造成轻微财产损失且基本事实清楚的，除法定情形外，当事人应当采取现场拍照等方式固定证据后，立即撤离现场，再自行协商处理损害赔偿事宜。
当事人不撤离现场的，交通警察应当按照规定记录交通事故相关事项，由当事人签名后，责令当事人撤离现场，恢复交通。对拒不撤离现场的，予以强制撤离。
-/

/- 第一款轻微财损事故处置。仅造成轻微财产损失且基本事实清楚的道路交通事故，无法定例外时应先固定证据，再立即撤离，随后自行协商损害赔偿 -/
inductive MinorCollisionStep where
  | preserveEvidence | withdrawImmediately | negotiateCompensation
  deriving DecidableEq

def minorCollisionSequence (roadCollision onlyMinorPropertyLoss factsClear
    statutoryException : Bool) : List MinorCollisionStep :=
  if roadCollision && onlyMinorPropertyLoss && factsClear && !statutoryException then
    [.preserveEvidence, .withdrawImmediately, .negotiateCompensation]
  else []

theorem statutoryExceptionDisablesSequence (roadCollision onlyMinorPropertyLoss
    factsClear : Bool) :
    minorCollisionSequence roadCollision onlyMinorPropertyLoss factsClear true = [] := by
  simp [minorCollisionSequence]

example : minorCollisionSequence true true true false =
    [.preserveEvidence, .withdrawImmediately, .negotiateCompensation] := rfl
example : minorCollisionSequence true true false false = [] := rfl

end LocalLaw.«江苏省».«常州市».«常州市道路交通安全条例»
