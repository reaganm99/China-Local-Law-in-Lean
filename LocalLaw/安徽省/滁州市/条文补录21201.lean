import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第五条（节选）　风景名胜区核心景区包括醉翁亭景区、琅琊寺景区、丰乐亭景区和清流关古驿道古关隘保护区域。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a247c38206bb_5 : Rule := ⟨"风景名胜区核心景区", "醉翁亭景区、琅琊寺景区、丰乐亭景区和清流关古驿道古关隘保护区域"⟩
def included_a247c38206bb_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a247c38206bb_5.term = .yes ∧
  r.description check_a247c38206bb_5.meaning = .yes
theorem rule_a247c38206bb_5 (r : Review) (h : included_a247c38206bb_5 r) :
    assess check_a247c38206bb_5 r = .conflict ↔ r.usage check_a247c38206bb_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a247c38206bb_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a247c38206bb_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
