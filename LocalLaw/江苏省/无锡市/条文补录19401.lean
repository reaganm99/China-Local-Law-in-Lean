import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第四十七条（节选）　本条例所称历史地名，包括具有历史文化价值的地名、具有纪念意义的地名，以及历史悠久或者其他使用五十年以上的地名。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_38bfce2b8504_47 : Rule := ⟨"历史地名", "具有历史文化价值的地名、具有纪念意义的地名，以及历史悠久或者其他使用五十年以上的地名"⟩
def included_38bfce2b8504_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_38bfce2b8504_47.term = .yes ∧
  r.description check_38bfce2b8504_47.meaning = .yes
theorem rule_38bfce2b8504_47 (r : Review) (h : included_38bfce2b8504_47 r) :
    assess check_38bfce2b8504_47 r = .conflict ↔ r.usage check_38bfce2b8504_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_38bfce2b8504_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_38bfce2b8504_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
