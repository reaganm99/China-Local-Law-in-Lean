import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《德宏傣族景颇族自治州芒市城中田园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180274f5ae17c86
原文节选
第四条（节选）　城中田园保护范围分为芒市大河西片区、芒市大河---果朗河片区和果朗河南片区。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_75ff19f9805e_4 : Rule := ⟨"城中田园保护范围", "芒市大河西片区、芒市大河---果朗河片区和果朗河南片区"⟩
def included_75ff19f9805e_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_75ff19f9805e_4.term = .yes ∧
  r.description check_75ff19f9805e_4.meaning = .yes
theorem rule_75ff19f9805e_4 (r : Review) (h : included_75ff19f9805e_4 r) :
    assess check_75ff19f9805e_4 r = .conflict ↔ r.usage check_75ff19f9805e_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_75ff19f9805e_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_75ff19f9805e_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
