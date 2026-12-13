import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第二条（节选）　柳林泉域保护区包括离石区、方山县全部，中阳县、柳林县大部，临县东部和南部，兴县南部。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_df5ebb7a5476_2 : Rule := ⟨"柳林泉域保护区", "离石区、方山县全部，中阳县、柳林县大部，临县东部和南部，兴县南部"⟩
def included_df5ebb7a5476_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_df5ebb7a5476_2.term = .yes ∧
  r.description check_df5ebb7a5476_2.meaning = .yes
theorem rule_df5ebb7a5476_2 (r : Review) (h : included_df5ebb7a5476_2 r) :
    assess check_df5ebb7a5476_2 r = .conflict ↔ r.usage check_df5ebb7a5476_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_df5ebb7a5476_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_df5ebb7a5476_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
