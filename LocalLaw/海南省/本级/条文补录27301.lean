import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十条（节选）　本条例所称城市道路设施包括车行道、人行道、里巷和楼间甬路，路面边缘至建筑线之间的土路、广场、公共停车场（包括地下停车场、多层停车场）以及路肩、分隔带、道路两侧边沟、路名牌等道路附属设施。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_814bb514de71_10 : Rule := ⟨"城市道路设施", "车行道、人行道、里巷和楼间甬路，路面边缘至建筑线之间的土路、广场、公共停车场（包括地下停车场、多层停车场）以及路肩、分隔带、道路两侧边沟、路名牌等道路附属设施"⟩
def included_814bb514de71_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_814bb514de71_10.term = .yes ∧
  r.description check_814bb514de71_10.meaning = .yes
theorem rule_814bb514de71_10 (r : Review) (h : included_814bb514de71_10 r) :
    assess check_814bb514de71_10 r = .conflict ↔ r.usage check_814bb514de71_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_814bb514de71_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_814bb514de71_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
