import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第十条（节选）　风力发电设施的保护范围包括风力发电使用的发电机、变压器、升压站以及其他有关附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4992678c1e0e_10 : Rule := ⟨"风力发电设施的保护范围", "风力发电使用的发电机、变压器、升压站以及其他有关附属设施"⟩
def included_4992678c1e0e_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4992678c1e0e_10.term = .yes ∧
  r.description check_4992678c1e0e_10.meaning = .yes
theorem rule_4992678c1e0e_10 (r : Review) (h : included_4992678c1e0e_10 r) :
    assess check_4992678c1e0e_10 r = .conflict ↔ r.usage check_4992678c1e0e_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4992678c1e0e_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4992678c1e0e_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
