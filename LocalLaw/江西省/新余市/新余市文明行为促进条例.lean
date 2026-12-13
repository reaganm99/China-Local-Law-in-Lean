import Std

/- 《新余市文明行为促进条例》
新余市人民代表大会常务委员会 · 索引公布日 2022-10-17，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
-/

namespace LocalLaw.«江西省».«新余市».«新余市文明行为促进条例»

/- 原文
第八条　公民应当维护公共秩序，遵守下列规范：
（一）衣着整洁、言行得体；
（二）依次排队，先出后进，先下后上，靠右行走；
（三）使用手机等电子设备时保持静音或者控制外放音量；
（四）观看电影、展览、演出、比赛，参加游园、集会、节庆等公共活动时，服从现场管理；
（五）爱护和合理使用公共设施；
（六）携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疾病传播；
（七）遇到突发事件时，服从现场指挥，配合应急处置，不聚集、不围观；
（八）其他维护公共秩序的规范。
-/

/- 第（四）项。参加条文所列公共活动时，应服从现场管理 -/
def violatesEventManagementRule
    (watchingFilm otherCoveredPublicEvent followsOnSiteManagement : Bool) : Bool :=
  (watchingFilm || otherCoveredPublicEvent) && !followsOnSiteManagement

theorem cinemaNoncomplianceViolatesPublicOrder (otherEvent : Bool) :
    violatesEventManagementRule true otherEvent false = true := rfl

example : violatesEventManagementRule false true false = true := rfl
example : violatesEventManagementRule true false true = false := rfl

/- 原文
第二十六条　违反本条例第十条第六项规定，驾驶、乘坐电动自行车不佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元罚款。
-/

/- 电动自行车头盔处罚。驾驶或乘坐电动自行车未佩戴安全头盔并违反第十条第六项的，由公安机关交通管理部门处警告或二十元罚款 -/
inductive HelmetSanction where
  | warning
  | fine (yuan : Nat)

def helmetSanctionAllowed
    (electricBicycle driving riding helmet violatesArticle10Item6 : Bool)
    (sanction : HelmetSanction) : Prop :=
  electricBicycle = true ∧ (driving = true ∨ riding = true) ∧ helmet = false ∧
    violatesArticle10Item6 = true ∧
    match sanction with
    | .warning => True
    | .fine amount => amount = 20

theorem electricBicycleHelmetFineIsTwenty
    (electricBicycle driving riding helmet violation : Bool) (yuan : Nat)
    (allowed : helmetSanctionAllowed electricBicycle driving riding helmet violation (.fine yuan)) :
    yuan = 20 :=
  allowed.2.2.2.2

example : helmetSanctionAllowed true false true false true (.fine 20) :=
  ⟨rfl, Or.inr rfl, rfl, rfl, rfl⟩
example : ¬ helmetSanctionAllowed true true false false true (.fine 21) := by
  intro allowed
  exact (by decide : 21 ≠ 20) (electricBicycleHelmetFineIsTwenty true true false false true 21 allowed)

end LocalLaw.«江西省».«新余市».«新余市文明行为促进条例»
