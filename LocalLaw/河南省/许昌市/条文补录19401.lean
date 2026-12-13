import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《许昌市中心城区河湖水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
原文节选
第四十五条（节选）　本条例所称水系附属设施，包括水系建设的配套工程、游园广场、园林绿化、桥梁道路、照明亮化、体育卫生、经营服务设施和其他相关设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_27ec65d568d8_45 : Rule := ⟨"水系附属设施", "水系建设的配套工程、游园广场、园林绿化、桥梁道路、照明亮化、体育卫生、经营服务设施和其他相关设施"⟩
def included_27ec65d568d8_45 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_27ec65d568d8_45.term = .yes ∧
  r.description check_27ec65d568d8_45.meaning = .yes
theorem rule_27ec65d568d8_45 (r : Review) (h : included_27ec65d568d8_45 r) :
    assess check_27ec65d568d8_45 r = .conflict ↔ r.usage check_27ec65d568d8_45.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_27ec65d568d8_45 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_27ec65d568d8_45 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
