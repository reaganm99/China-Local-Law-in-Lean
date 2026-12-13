import Std

/- 《周口市水资源管理条例》
周口市人民代表大会常务委员会 · 索引公布日 2022-11-16，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
-/

namespace LocalLaw.«河南省».«周口市».«周口市水资源管理条例»

/- 原文
第六条　建设本市行政区域内的现代化水网，逐步连通沙河、颍河、涡河、贾鲁河、汾河以及其他自然水系，加强引调水后续工程和调蓄工程及其配套设施建设，实行智慧化调控，构建内外连通、蓄泄兼备、旱浇涝排、功能多样、生态宜居的现代化水网，实现丰枯调剂，相互补充，优化水资源配置，提高供水保障能力。
-/

/- 周口市现代化水网建设。逐步连通自然水系，并加强引调水、调蓄及配套设施建设，实行智慧化调控。 -/
def waterNetworkPlan (riverConnections transferWorks storageWorks supportingFacilities smartControl : Bool) : Prop :=
  riverConnections = true ∧ transferWorks = true ∧ storageWorks = true ∧
    supportingFacilities = true ∧ smartControl = true

theorem waterNetworkRequiresSmartControl {a b c d e : Bool}
    (h : waterNetworkPlan a b c d e) : e = true := h.2.2.2.2

example : waterNetworkPlan true true true true true := by
  unfold waterNetworkPlan
  decide
example : ¬ waterNetworkPlan true true true true false := by
  unfold waterNetworkPlan
  decide

end LocalLaw.«河南省».«周口市».«周口市水资源管理条例»
