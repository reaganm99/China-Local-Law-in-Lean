import Std

/- 《朔州市扬尘污染防治条例》
朔州市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市扬尘污染防治条例»

/- 原文
第三条　扬尘污染防治应当坚持预防为主、防治结合，源头控制、综合治理，公众参与、损害担责的原则。
-/

/- 扬尘污染防治原则。防治工作兼顾预防优先、防治结合、源头控制、综合治理、公众参与和损害担责。 -/
def DustPrinciples (preventionFirst preventionAndControl sourceControl integratedManagement
    publicParticipation responsibilityForHarm : Bool) : Prop :=
  preventionFirst = true ∧ preventionAndControl = true ∧ sourceControl = true ∧
    integratedManagement = true ∧ publicParticipation = true ∧ responsibilityForHarm = true

theorem dust_principles_require_public_participation
    {preventionFirst preventionAndControl sourceControl integratedManagement publicParticipation responsibilityForHarm : Bool}
    (h : DustPrinciples preventionFirst preventionAndControl sourceControl integratedManagement
      publicParticipation responsibilityForHarm) : publicParticipation = true :=
  h.2.2.2.2.1

example : DustPrinciples true true true true true true := by
  unfold DustPrinciples
  decide
example : ¬ DustPrinciples true true true true false true := by
  unfold DustPrinciples
  decide

/- 原文
第十八条　房屋建筑施工，除遵守本条例第十七条的规定外，还应当采取下列扬尘污染防治措施：
（一）拆除脚手架清理残留灰渣时采取洒水、喷淋等防尘措施；
（二）清理建筑上层、脚手架和高处平台等位置易产生扬尘的物料或者废弃物的，应当采取洒水、喷淋等防尘措施；清运物料或者废弃物应采取密闭方式，禁止高空抛撒。
-/

/- 房屋建筑施工扬尘防治。房屋建筑施工须遵守第十七条，对两类清理活动采取防尘措施，并对清运采取密闭措施且不得高空抛撒。 -/
def BuildingDustCompliant (article17 scaffoldAshCleanup scaffoldDustControl elevatedCleanup
    elevatedDustControl removal enclosed highAltitudeThrowing : Bool) : Prop :=
  article17 = true ∧ (scaffoldAshCleanup = true → scaffoldDustControl = true) ∧
    (elevatedCleanup = true → elevatedDustControl = true) ∧
    (removal = true → enclosed = true) ∧ highAltitudeThrowing = false

theorem building_removal_requires_enclosure
    {article17 scaffoldAshCleanup scaffoldDustControl elevatedCleanup elevatedDustControl removal enclosed highAltitudeThrowing : Bool}
    (h : BuildingDustCompliant article17 scaffoldAshCleanup scaffoldDustControl elevatedCleanup
      elevatedDustControl removal enclosed highAltitudeThrowing) (hr : removal = true) :
    enclosed = true := h.2.2.2.1 hr

example : BuildingDustCompliant true true true true true true true false := by
  unfold BuildingDustCompliant
  decide
example : ¬ BuildingDustCompliant true false false true true true false false := by
  unfold BuildingDustCompliant
  decide

end LocalLaw.«山西省».«朔州市».«朔州市扬尘污染防治条例»
