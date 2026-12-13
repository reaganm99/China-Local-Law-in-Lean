import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第二十二条（节选）　防洪区分为洪泛区、蓄滞洪区和防洪保护区。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b5d1a5ca8b9e_22 : Rule := ⟨"防洪区", "洪泛区、蓄滞洪区和防洪保护区"⟩
def included_b5d1a5ca8b9e_22 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b5d1a5ca8b9e_22.term = .yes ∧
  r.description check_b5d1a5ca8b9e_22.meaning = .yes
theorem rule_b5d1a5ca8b9e_22 (r : Review) (h : included_b5d1a5ca8b9e_22 r) :
    assess check_b5d1a5ca8b9e_22 r = .conflict ↔ r.usage check_b5d1a5ca8b9e_22.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b5d1a5ca8b9e_22 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b5d1a5ca8b9e_22 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
