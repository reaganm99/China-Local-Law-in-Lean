import Std

/- 《长春市档案安全保护条例》
长春市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
-/

namespace LocalLaw.«吉林省».«长春市».«长春市档案安全保护条例»

/- 原文
第二十条　库房内柜架与墙壁应当保持10厘米以上的距离；每行柜架之间应当留有通道，其间距应当保持60厘米以上（密集架除外）。柜架摆放应当成行地垂直于有窗的墙面。
-/

/- 档案库房柜架的墙距及行间距。柜架离墙至少十厘米，非密集架的行间通道至少六十厘米。密集架例外仅用于行间距。以自然数厘米建模，不涵盖摆放方向。 -/
def shelfClearancesMet (denseShelves : Bool) (wallCm aisleCm : Nat) : Prop :=
  10 ≤ wallCm ∧ (denseShelves = true ∨ 60 ≤ aisleCm)

theorem ordinaryShelvesMeetMinimumClearance (wallCm aisleCm : Nat)
    (wall : 10 ≤ wallCm) (aisle : 60 ≤ aisleCm) :
    shelfClearancesMet false wallCm aisleCm :=
  ⟨wall, Or.inr aisle⟩

example : shelfClearancesMet false 10 60 := by
  unfold shelfClearancesMet
  decide

example : shelfClearancesMet true 10 59 :=
  ⟨by decide, Or.inl rfl⟩

example : ¬ shelfClearancesMet true 9 60 := by
  unfold shelfClearancesMet
  decide

example : ¬ shelfClearancesMet false 10 59 := by
  unfold shelfClearancesMet
  decide

/- 原文
第二十八条　国家规定应当立卷归档的材料，必须按照规定立卷归档，定期向本单位档案机构或者档案管理人员移交，集中管理，任何个人不得据为已有或者擅自处理。
-/

/- 依法应立卷归档材料的单位管理。国家规定应当立卷归档的材料，应按规定归档、定期向本单位档案机构或档案管理人员移交并集中管理。 -/
def filingDutiesMet (covered filed toOffice toManager centralized : Bool) : Prop :=
  covered = true →
    filed = true ∧ (toOffice = true ∨ toManager = true) ∧ centralized = true

theorem eitherDesignatedRecipientSuffices (toOffice toManager : Bool)
    (recipient : toOffice = true ∨ toManager = true) :
    filingDutiesMet true true toOffice toManager true := by
  intro _
  exact ⟨rfl, recipient, rfl⟩

example : filingDutiesMet true true false true true :=
  eitherDesignatedRecipientSuffices false true (Or.inr rfl)

example : ¬ filingDutiesMet true true false false true := by
  unfold filingDutiesMet
  decide

end LocalLaw.«吉林省».«长春市».«长春市档案安全保护条例»
