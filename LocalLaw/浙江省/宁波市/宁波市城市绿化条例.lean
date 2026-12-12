import Std

/- 《宁波市城市绿化条例》
宁波市人民代表大会常务委员会 · 索引公布日 2017-12-18，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市城市绿化条例»

/- 原文
第十八条　除生产绿地外，建设单位应当委托具有相应资质的设计单位承担城市绿地建设工程的设计。
政府投资新建、改（扩）建城市绿地建设工程的，建设单位应当按照规定通过招标方式确定设计单位。
附属绿地建设工程应当与其主体工程同步规划、同步设计、同步实施。
-/

/- 第二款设计招标。政府投资实施新建、改建或扩建的城市绿地建设工程应通过招标确定设计单位 -/
inductive GreenProjectKind where
  | newBuild | renovation | expansion | maintenance

def designTenderRequired (governmentFunded : Bool) (kind : GreenProjectKind) : Prop :=
  governmentFunded = true ∧
    (kind = .newBuild ∨ kind = .renovation ∨ kind = .expansion)

theorem designTenderCases (governmentFunded : Bool) (kind : GreenProjectKind) :
    designTenderRequired governmentFunded kind ↔
      (governmentFunded = true ∧ kind = .newBuild) ∨
      (governmentFunded = true ∧ kind = .renovation) ∨
      (governmentFunded = true ∧ kind = .expansion) := by
  unfold designTenderRequired
  constructor
  · rintro ⟨h, k | k | k⟩
    · exact Or.inl ⟨h, k⟩
    · exact Or.inr (Or.inl ⟨h, k⟩)
    · exact Or.inr (Or.inr ⟨h, k⟩)
  · rintro (⟨h, k⟩ | ⟨h, k⟩ | ⟨h, k⟩)
    · exact ⟨h, Or.inl k⟩
    · exact ⟨h, Or.inr (Or.inl k)⟩
    · exact ⟨h, Or.inr (Or.inr k)⟩

example : designTenderRequired true .expansion := ⟨rfl, Or.inr (Or.inr rfl)⟩
example : ¬ designTenderRequired false .newBuild := by
  intro h
  cases h.1

/- 原文
第四十三条　违反本条例第二十九条、第三十条的规定，擅自占用城市绿化规划用地、已建城市绿地或者改变其使用性质，或者临时占用城市绿地超过批准期限的，由城市绿化行政主管部门责令限期退还、恢复原状，可以处所占绿化用地面积的城市绿化补偿费一至五倍罚款；造成损失的，依法赔偿损失。
-/

/- 可处罚款金额。以所占绿化用地面积对应的城市绿化补偿费为基数，适用一至五倍区间 -/
def occupationFineInRange (compensation fine : Nat) : Prop :=
  compensation ≤ fine ∧ fine ≤ 5 * compensation

theorem sixfoldOutsideOccupationFine (compensation : Nat) (positive : 0 < compensation) :
    ¬ occupationFineInRange compensation (6 * compensation) := by
  unfold occupationFineInRange
  omega

example : occupationFineInRange 100 500 := by
  unfold occupationFineInRange
  decide
example : ¬ occupationFineInRange 100 99 := by
  unfold occupationFineInRange
  decide

end LocalLaw.«浙江省».«宁波市».«宁波市城市绿化条例»
