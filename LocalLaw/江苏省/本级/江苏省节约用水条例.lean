import Std

/- 《江苏省节约用水条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
-/

namespace LocalLaw.«江苏省».«本级».«江苏省节约用水条例»

/- 原文
第十四条　计划用水户应当按照国家和省规定的要求安装和使用合格的用水计量设施，对不同性质的用水分别分类计量。
年取用地表水十万立方米以上或者取用地下水五万立方米以上的计划用水户的用水计量设施应当符合水资源远程监控要求，并与水行政主管部门的水资源管理信息系统联网运行。
-/

/- 计划用水户的用水计量设施。计划用水户的年取用地表水量达到十万立方米或地下水量达到五万立方米，即触发远程监控和联网要求。 -/
def waterRemoteRequirement (planned : Bool) (surface groundwater : Nat)
    (remoteCapable connected : Bool) : Prop :=
  planned = true ∧ (100000 ≤ surface ∨ 50000 ≤ groundwater) →
    remoteCapable = true ∧ connected = true

theorem groundwaterThresholdRequiresBoth (surface groundwater : Nat) (remoteCapable connected : Bool)
    (threshold : 50000 ≤ groundwater)
    (h : waterRemoteRequirement true surface groundwater remoteCapable connected) :
    remoteCapable = true ∧ connected = true :=
  h ⟨rfl, Or.inr threshold⟩

example : waterRemoteRequirement true 99999 49999 false false := by
  unfold waterRemoteRequirement
  decide

example : ¬ waterRemoteRequirement true 100000 0 true false := by
  unfold waterRemoteRequirement
  decide

/- 原文
第三十二条　城乡绿化、环境卫生、建筑施工、道路以及车辆冲洗等市政用水，冷却、洗涤等企业生产用水，观赏性景观、生态湿地等环境用水，有条件使用再生水的，应当使用再生水。集中办公的机关、学校、宾馆饭店、住宅小区等适宜使用再生水的，鼓励使用再生水。
-/

/- 市政、企业生产和环境用途的再生水使用义务。列明的用水用途有条件使用再生水时承担使用义务。 -/
def reclaimedWaterRequirement (municipal industrial environmental feasible usesReclaimed : Bool) : Prop :=
  (municipal = true ∨ industrial = true ∨ environmental = true) ∧ feasible = true →
    usesReclaimed = true

theorem eligibleProductionRequiresReclaimedWater (municipal environmental usesReclaimed : Bool)
    (h : reclaimedWaterRequirement municipal true environmental true usesReclaimed) : usesReclaimed = true :=
  h ⟨Or.inr (Or.inl rfl), rfl⟩

example : reclaimedWaterRequirement true false false false false := by
  unfold reclaimedWaterRequirement
  decide

example : ¬ reclaimedWaterRequirement false false true true false := by
  unfold reclaimedWaterRequirement
  decide

end LocalLaw.«江苏省».«本级».«江苏省节约用水条例»
