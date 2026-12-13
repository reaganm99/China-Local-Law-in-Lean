import Std

/- 《唐山市城市绿化管理条例》
唐山市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市城市绿化管理条例»

/- 原文
第三十四条　单位或者个人违反本条例有关规定的，由县级以上人民政府城市绿化行政主管部门予以处罚。
建制镇规划区内的单位或者个人，违反本条例有关规定的，可以由建制镇人民政府予以处罚。
-/

/- 第二款。单位或者个人在建制镇规划区内违反本条例有关规定的，可以由建制镇人民政府处罚 -/
def townMayPenalize (inTownPlanningArea violatesRegulation : Bool) : Bool :=
  inTownPlanningArea && violatesRegulation

theorem townPowerRequiresPlanningArea (violatesRegulation : Bool) :
    townMayPenalize false violatesRegulation = false := by
  simp [townMayPenalize]

example : townMayPenalize true true = true := by decide
example : townMayPenalize true false = false := by decide

/- 原文
第三十七条　违反本条例第十七条规定的，责令限期改正；城市绿化工程设计委托不具有相应资质的单位设计的，对项目建设单位处该绿化工程设计费百分之五以上百分之十以下的罚款。
-/

/- 分号后的罚款规定。委托无相应资质单位设计城市绿化工程的，对项目建设单位处设计费百分之五以上百分之十以下罚款 -/
def designFineAuthorized (entrustedUnqualifiedFirm : Bool)
    (designFee fine : Nat) : Prop :=
  entrustedUnqualifiedFirm = true ∧ 5 * designFee ≤ 100 * fine ∧
    100 * fine ≤ 10 * designFee

theorem fineAtLowerBound (designFee fine : Nat)
    (h : 100 * fine = 5 * designFee) :
    designFineAuthorized true designFee fine := by
  refine ⟨rfl, Nat.le_of_eq h.symm, ?_⟩
  rw [h]
  exact Nat.mul_le_mul_right designFee (by decide)

example : designFineAuthorized true 1000 100 := by
  unfold designFineAuthorized
  decide

example : ¬ designFineAuthorized true 1000 101 := by
  unfold designFineAuthorized
  decide

end LocalLaw.«河北省».«唐山市».«唐山市城市绿化管理条例»
