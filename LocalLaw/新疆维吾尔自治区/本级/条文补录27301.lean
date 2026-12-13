import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二条（节选）　本条例所称地质环境，是指人类活动所涉及的各种岩体、土体、地下水、矿藏以及地质遗迹等地质要素的总和。
本地术语明示范围的正向核对
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5338eb723ebe_2 : Rule := ⟨"地质环境", "人类活动所涉及的各种岩体、土体、地下水、矿藏以及地质遗迹等地质要素的总和"⟩
def included_5338eb723ebe_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5338eb723ebe_2.term = .yes ∧
  r.description check_5338eb723ebe_2.meaning = .yes
theorem rule_5338eb723ebe_2 (r : Review) (h : included_5338eb723ebe_2 r) :
    assess check_5338eb723ebe_2 r = .conflict ↔ r.usage check_5338eb723ebe_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5338eb723ebe_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5338eb723ebe_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
