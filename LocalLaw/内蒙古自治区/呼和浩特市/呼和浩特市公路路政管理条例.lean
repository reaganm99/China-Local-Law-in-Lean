import Std

/- 《呼和浩特市公路路政管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2025-12-08
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市公路路政管理条例»

/- 原文
第十三条　在公路、公路用地、建筑控制区范围内修建桥梁、渡槽、架设或者埋设电缆、电线及利用桥涵设置电缆、电线、管道的，按下列规定办理：
（一）所修建、架设或者埋设的设施应当符合公路工程技术标准的要求；
（二）修建工程应当事先经有关交通运输主管部门同意，影响交通安全的，还须征得有关公安机关交通管理部门的同意。
-/

/- 条文列举的涉路设施工程。设施符合工程技术标准，事先取得交通运输主管部门同意，影响交通安全时还须取得公安交通管理部门同意。 -/
def roadWorksMeetRequirements
    (technicalStandard priorTransportConsent affectsTrafficSafety policeConsent : Bool) : Bool :=
  technicalStandard && priorTransportConsent && (!affectsTrafficSafety || policeConsent)

theorem trafficImpactRequiresPoliceConsent (standard transport police : Bool)
    (h : roadWorksMeetRequirements standard transport true police = true) :
    police = true := by
  cases police <;> simp_all [roadWorksMeetRequirements]

example : roadWorksMeetRequirements true true false false = true := by decide
example : roadWorksMeetRequirements true true true false = false := by decide
example : roadWorksMeetRequirements true true true true = true := by decide

/- 原文
第十七条　禁止毁坏或者擅自移动、涂改、拆除交通标志、标识、界碑、护栏、隔离栅、护网及其他公路设施。
-/

/- 对列举或属于兜底范围的公路设施实施毁坏、移动、涂改或拆除。毁坏公路设施一律禁止，移动、涂改、拆除在擅自实施时禁止。 -/
inductive RoadFacilityAction where
  | damage | move | alter | remove | other

def roadFacilityActionProhibited (action : RoadFacilityAction) (authorized : Bool) : Bool :=
  match action with
  | .damage => true
  | .move | .alter | .remove => !authorized
  | .other => false

theorem damageIsProhibited (authorized : Bool) :
    roadFacilityActionProhibited .damage authorized = true := rfl

example : roadFacilityActionProhibited .move false = true := by decide
example : roadFacilityActionProhibited .remove true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市公路路政管理条例»
