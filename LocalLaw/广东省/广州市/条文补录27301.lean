import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十九条（节选）　本条例所称公共体育设施，包括由各级人民政府举办和社会力量举办的，向公众开放用于开展体育活动的公益性的各类健身场馆、场地和设施。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f8e710213dd4_49 : Rule := ⟨"公共体育设施", "由各级人民政府举办和社会力量举办的，向公众开放用于开展体育活动的公益性的各类健身场馆、场地和设施"⟩
def included_f8e710213dd4_49 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f8e710213dd4_49.term = .yes ∧
  r.description check_f8e710213dd4_49.meaning = .yes
theorem rule_f8e710213dd4_49 (r : Review) (h : included_f8e710213dd4_49 r) :
    assess check_f8e710213dd4_49 r = .conflict ↔ r.usage check_f8e710213dd4_49.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f8e710213dd4_49 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f8e710213dd4_49 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
