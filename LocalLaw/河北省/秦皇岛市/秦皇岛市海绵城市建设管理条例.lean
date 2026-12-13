import Std

/- 《秦皇岛市海绵城市建设管理条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市海绵城市建设管理条例»

/- 原文
第十五条　海绵设施与新建、改建、扩建建设项目主体工程应当同步设计、同步施工、同步验收、同步使用。
-/

/- 海绵设施同步建设要求。以四项独立事实表示设施与新建、改建、扩建项目主体工程的四个同步环节 -/
def synchronizedSpongeFacilities
    (design construction acceptance use : Bool) : Prop :=
  design = true ∧ construction = true ∧ acceptance = true ∧ use = true

theorem failsSynchronizationWhenStageMissing (design construction acceptance use : Bool)
    (missing : design = false ∨ construction = false ∨ acceptance = false ∨ use = false) :
    ¬ synchronizedSpongeFacilities design construction acceptance use := by
  intro satisfied
  rcases satisfied with ⟨hd, hc, ha, hu⟩
  rcases missing with h | h | h | h
  · simp [h] at hd
  · simp [h] at hc
  · simp [h] at ha
  · simp [h] at hu

example : synchronizedSpongeFacilities true true true true := by
  unfold synchronizedSpongeFacilities
  decide

example : ¬ synchronizedSpongeFacilities true true false true := by
  unfold synchronizedSpongeFacilities
  decide

/- 原文
第二十八条　违反本条例第十七条规定，建设单位对海绵城市设施未组织验收或者验收不合格即交付使用的，由住建或者其他有处罚权的主管部门责令改正，处海绵城市建设工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
-/

/- 违规交付的罚款幅度。限于未组织验收或者验收不合格即交付使用的情形，以同一货币单位及整数交叉相乘表示罚款上下限 -/
def improperDeliveryFine
    (delivered acceptanceHeld acceptancePassed : Bool) (contractPrice fine : Nat) : Prop :=
  delivered = true ∧ (acceptanceHeld = false ∨ acceptancePassed = false) ∧
  2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice

theorem improperDeliveryFineBounds (delivered held passed : Bool) (price fine : Nat)
    (h : improperDeliveryFine delivered held passed price fine) :
    2 * price ≤ 100 * fine ∧ 100 * fine ≤ 4 * price := h.2.2

example : improperDeliveryFine true true false 10000 400 := by
  unfold improperDeliveryFine
  decide

example : ¬ improperDeliveryFine true false false 10000 401 := by
  unfold improperDeliveryFine
  decide

example : ¬ improperDeliveryFine true true true 10000 200 := by
  unfold improperDeliveryFine
  decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市海绵城市建设管理条例»
