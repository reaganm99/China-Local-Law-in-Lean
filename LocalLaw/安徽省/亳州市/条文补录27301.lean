import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《亳州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08507babc10ec
原文节选
第三十三条（节选）　本条例所称城市绿化用地，包括公园绿地、生产绿地、防护绿地、附属绿地（含道路绿地、单位绿地、居住区绿地）和其他绿地等。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cf94f0279985_33 : Rule := ⟨"城市绿化用地", "公园绿地、生产绿地、防护绿地、附属绿地（含道路绿地、单位绿地、居住区绿地）和其他绿地等"⟩
def included_cf94f0279985_33 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cf94f0279985_33.term = .yes ∧
  r.description check_cf94f0279985_33.meaning = .yes
theorem rule_cf94f0279985_33 (r : Review) (h : included_cf94f0279985_33 r) :
    assess check_cf94f0279985_33 r = .conflict ↔ r.usage check_cf94f0279985_33.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cf94f0279985_33 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cf94f0279985_33 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
