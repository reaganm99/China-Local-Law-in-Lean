import Std

/- 《延安市农村集体聚餐食品安全管理条例》
延安市人民代表大会常务委员会 · 索引公布日 2023-05-08，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
-/

namespace LocalLaw.«陕西省».«延安市».«延安市农村集体聚餐食品安全管理条例»

/- 原文
第十四条　食品留样按照品种分别盛放于清洗消毒后的密闭容器内，在专用冷藏设备中冷藏存放四十八小时以上，每个品种的留样量不少于一百二十五克，并标注留样食品名称、时间、人员等。使用非统一供应居民生活用水的，对用水留样。
-/

/- 食品留样量、冷藏时长、非统一供水留样。每个品种至少留样125克并冷藏至少48小时；用水非统一供应时另须留样。 -/
def sampleRequirements (grams hours : Nat) (unifiedWater waterSampled : Bool) : Prop :=
  125 ≤ grams ∧ 48 ≤ hours ∧ (unifiedWater = false → waterSampled = true)

theorem sampleRequiredForNonUnifiedWater {grams hours : Nat} {waterSampled : Bool}
    (h : sampleRequirements grams hours false waterSampled) : waterSampled = true :=
  h.2.2 rfl

example : sampleRequirements 125 48 false true := by
  exact ⟨by decide, by decide, fun _ => rfl⟩

example : ¬ sampleRequirements 125 48 false false := by
  intro h
  have impossible := sampleRequiredForNonUnifiedWater h
  cases impossible

end LocalLaw.«陕西省».«延安市».«延安市农村集体聚餐食品安全管理条例»
