import Std

/- 《吕梁市水土保持条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市水土保持条例»

/- 原文
第十七条　在侵蚀沟的沟坡和沟岸、河流的两岸以及湖泊和水库的周边，土地所有权人、使用权人或者有关管理单位应当根据实地地形、土壤、水文等条件营造涵养水源、保持水土的植物保护带。
禁止占用和破坏植物保护带。
-/

/- 植物保护带营造。在条文所列地带，土地所有权人、使用权人或者有关管理单位负有根据实地条件营造植物保护带的义务。 -/
inductive Site where
  | gullySlope | gullyBank | riverbank | lakePerimeter | reservoirPerimeter | other

inductive Actor where
  | owner | user | managementUnit | other

def mustEstablish (site : Site) (actor : Actor) : Bool :=
  match site, actor with
  | .other, _ => false
  | _, .other => false
  | _, _ => true

theorem riverbankUserMustEstablish : mustEstablish .riverbank .user = true := rfl

example : mustEstablish .reservoirPerimeter .managementUnit = true := rfl
example : mustEstablish .other .owner = false := rfl
example : mustEstablish .gullySlope .other = false := rfl

/- 原文
第十九条　水土保持方案分为报告书和报告表。
征占地面积五公顷以上或者挖填土石方总量五万立方米以上的生产建设项目，应当编制水土保持方案报告书；征占地面积0.5公顷以上、不足五公顷或者挖填土石方总量一千立方米以上、不足五万立方米的生产建设项目，应当编制水土保持方案报告表。
征占地面积不足0.5公顷并且挖填土石方总量不足一千立方米的生产建设项目，不需要编制水土保持方案，但是应当按照水土保持有关技术标准，做好水土流失防治工作。
-/

/- 生产建设项目报告书与方案豁免。征占地满五公顷或挖填土石方满五万立方米触发报告书；面积和土石方均低于各自最低门槛时免编方案，仍须做好水土流失防治。面积以平方米计。 -/
def needsFullReport (areaSqM earthworkCuM : Nat) : Bool :=
  decide (50000 ≤ areaSqM ∨ 50000 ≤ earthworkCuM)

def exemptFromPlan (areaSqM earthworkCuM : Nat) : Bool :=
  decide (areaSqM < 5000 ∧ earthworkCuM < 1000)

theorem exemptionEndsAtAreaThreshold :
    exemptFromPlan 4999 999 = true ∧ exemptFromPlan 5000 999 = false :=
  ⟨rfl, rfl⟩

example : exemptFromPlan 4999 1000 = false := rfl
example : needsFullReport 0 50000 = true := rfl
example : needsFullReport 49999 49999 = false := rfl

end LocalLaw.«山西省».«吕梁市».«吕梁市水土保持条例»
