import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第三条（节选）　本条例所称红山文化遗址群，包含红山遗址群和魏家窝铺遗址。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5bf3dd6a2f04_3 : Rule := ⟨"红山文化遗址群", "红山遗址群和魏家窝铺遗址"⟩
def included_5bf3dd6a2f04_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5bf3dd6a2f04_3.term = .yes ∧
  r.description check_5bf3dd6a2f04_3.meaning = .yes
theorem rule_5bf3dd6a2f04_3 (r : Review) (h : included_5bf3dd6a2f04_3 r) :
    assess check_5bf3dd6a2f04_3 r = .conflict ↔ r.usage check_5bf3dd6a2f04_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5bf3dd6a2f04_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5bf3dd6a2f04_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第三条（节选）　本条例所称辽代都城州城帝陵遗址，包括辽上京遗址、辽中京遗址、祖陵及祖州城、庆陵及庆州城、怀陵及奉陵邑、饶州故城址、武安州遗址、高州城址。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f4b4f5e90d3d_3 : Rule := ⟨"辽代都城州城帝陵遗址", "辽上京遗址、辽中京遗址、祖陵及祖州城、庆陵及庆州城、怀陵及奉陵邑、饶州故城址、武安州遗址、高州城址"⟩
def included_f4b4f5e90d3d_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f4b4f5e90d3d_3.term = .yes ∧
  r.description check_f4b4f5e90d3d_3.meaning = .yes
theorem rule_f4b4f5e90d3d_3 (r : Review) (h : included_f4b4f5e90d3d_3 r) :
    assess check_f4b4f5e90d3d_3 r = .conflict ↔ r.usage check_f4b4f5e90d3d_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f4b4f5e90d3d_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f4b4f5e90d3d_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
