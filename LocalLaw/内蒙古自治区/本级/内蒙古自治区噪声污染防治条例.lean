import Std

/- 《内蒙古自治区噪声污染防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区噪声污染防治条例»

/- 原文
第二十条　在已建成或者在建的高速公路、城市高架、城市快速路、铁路和城市轨道交通线路等城市交通干线两侧新建噪声敏感建筑物的，应当根据国家声环境质量标准和民用建筑隔声设计相关标准保留一定的退让距离，退让距离以内区域应当进行绿化或者作为交通服务设施、仓储物流设施等非噪声敏感性应用。
-/

/- 城市交通干线两侧新建噪声敏感建筑物。符合适用条件时保留退让距离，距离以内区域进行绿化或者用于非噪声敏感用途 -/
def SetbackCompliance (arterialBuiltOrUnderConstruction newSensitiveBuildingAtSide
    requiredDistanceRetained landscaped nonsensitiveUse : Prop) : Prop :=
  arterialBuiltOrUnderConstruction → newSensitiveBuildingAtSide →
    requiredDistanceRetained ∧ (landscaped ∨ nonsensitiveUse)

theorem setbackRequiresDistanceAndUse {built sensitive distance green nonsensitive : Prop}
    (h : SetbackCompliance built sensitive distance green nonsensitive)
    (hb : built) (hs : sensitive) : distance ∧ (green ∨ nonsensitive) :=
  h hb hs

example : SetbackCompliance True True True False True :=
  fun _ _ => ⟨trivial, Or.inr trivial⟩
example : ¬ SetbackCompliance True True True False False := by
  intro h
  exact (h trivial trivial).2.elim id id

/- 原文
第二十八条　使用家用电器、乐器或者进行文化娱乐、体育锻炼等其他家庭场所活动，应当控制音量或者采取其他有效措施，防止噪声污染。
-/

/- 家庭场所活动。开展适用的家庭场所活动时，控制音量或者采取其他有效措施防止噪声污染 -/
def HomeNoiseMeasures (coveredActivity controlsVolume otherEffectiveMeasure : Prop) : Prop :=
  coveredActivity → controlsVolume ∨ otherEffectiveMeasure

theorem bothMeasuresAbsentFails {covered controls other : Prop}
    (hc : covered) (hn : ¬ controls) (ho : ¬ other) : ¬ HomeNoiseMeasures covered controls other :=
  fun h => (h hc).elim hn ho

example : HomeNoiseMeasures True False True := fun _ => Or.inr trivial
example : ¬ HomeNoiseMeasures True False False :=
  bothMeasuresAbsentFails trivial id id

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区噪声污染防治条例»
