import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《南宁市扬美古镇保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea0181482fc2173ab2
原文节选
第三条（节选）　古镇保护范围包括核心保护区、建设控制地带和环境协调区。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7983f969d207_3 : Rule := ⟨"古镇保护范围", "核心保护区、建设控制地带和环境协调区"⟩
def included_7983f969d207_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7983f969d207_3.term = .yes ∧
  r.description check_7983f969d207_3.meaning = .yes
theorem rule_7983f969d207_3 (r : Review) (h : included_7983f969d207_3 r) :
    assess check_7983f969d207_3 r = .conflict ↔ r.usage check_7983f969d207_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7983f969d207_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7983f969d207_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第三条（节选）　西津国家湿地公园保护范围包括西津国家湿地公园总体规划范围（以下简称湿地公园）和外围保护地带。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c5f3aacb4d97_3 : Rule := ⟨"西津国家湿地公园保护范围", "西津国家湿地公园总体规划范围（以下简称湿地公园）和外围保护地带"⟩
def included_c5f3aacb4d97_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c5f3aacb4d97_3.term = .yes ∧
  r.description check_c5f3aacb4d97_3.meaning = .yes
theorem rule_c5f3aacb4d97_3 (r : Review) (h : included_c5f3aacb4d97_3 r) :
    assess check_c5f3aacb4d97_3 r = .conflict ↔ r.usage check_c5f3aacb4d97_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c5f3aacb4d97_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c5f3aacb4d97_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
