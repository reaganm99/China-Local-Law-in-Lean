import Std

/- 《广西壮族自治区农村公路条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca99d4eb0314
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村公路条例»

/- 原文
第三十七条　农村客运经营者应当按照要求公布客运服务信息，并按规定和承诺提供连续服务。
开通农村客运班线的，应当在确保安全的前提下，依照便民原则，在距离村（居）民委员会所在地二公里以内合理设置停靠站点。开通预约响应式农村客运的，应当公示预约方式和价格标准。
农村客运车辆原则上应当采用七座以上营运客车，确有困难的地区可以采用五座车。
鼓励农村客运经营者在确保安全的情况下使用新能源汽车开展农村客运服务。
-/

/- 农村客运班线的停靠站点。在确保安全的前提下，依照便民原则，将站点合理设置在距村（居）民委员会所在地二公里以内。以米记录距离。 -/
def routeStopConditions (distanceMeters : Nat) (safe convenient : Prop) : Prop :=
  safe ∧ convenient ∧ distanceMeters ≤ 2000

theorem routeStopDistanceBound (distance : Nat) (safe convenient : Prop)
    (h : routeStopConditions distance safe convenient) : distance ≤ 2000 :=
  h.2.2

example : routeStopConditions 2000 True True := ⟨True.intro, True.intro, by decide⟩
example : ¬ routeStopConditions 2001 True True := by
  intro h
  exact (by decide : ¬ (2001 ≤ 2000)) h.2.2

/- 原文
第四十条　乡镇人民政府、街道办事处应当根据具体情况，确定村道自公路用地外缘起一般不少于三米的范围为建筑控制区，并向社会公告、设置明显标志。
受地形、地质等自然条件限制的村道局部路段建筑控制区范围不能符合前款规定标准的，可以由乡镇人民政府、街道办事处提出划定方案，报县级人民政府同意后向社会公告。
-/

/- 村道建筑控制区的一般标准与局部例外。普通划定距公路用地外缘一般不少于三米。以厘米记录；局部路段受自然条件限制、不能达标时，乡镇政府或街道办事处提出方案，经县政府同意后公告。仅表达不足三米时的例外手续。 -/
def zoneWidthCondition (widthCm : Nat)
    (localNaturalConstraint cannotMeetStandard proposed approved announced : Prop) : Prop :=
  300 ≤ widthCm ∨ (localNaturalConstraint ∧ cannotMeetStandard ∧ proposed ∧ approved ∧ announced)

theorem substandardZoneRequiresCountyConsent (widthCm : Nat)
    (natural cannotMeet proposed approved announced : Prop)
    (small : ¬ 300 ≤ widthCm)
    (h : zoneWidthCondition widthCm natural cannotMeet proposed approved announced) :
    approved :=
  h.elim (fun atLeast => False.elim (small atLeast)) (fun exception => exception.2.2.2.1)

example : zoneWidthCondition 299 True True True True True :=
  Or.inr ⟨True.intro, True.intro, True.intro, True.intro, True.intro⟩

example : ¬ zoneWidthCondition 299 True True True False True := by
  intro h
  exact substandardZoneRequiresCountyConsent 299 True True True False True (by decide) h

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区农村公路条例»
