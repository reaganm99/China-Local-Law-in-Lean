import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第十六条（节选）　土壤污染风险管控和修复，包括土壤污染状况调查、土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f521d3dd0251_16 : Rule := ⟨"土壤污染风险管控和修复", "土壤污染状况调查、土壤污染风险评估、风险管控、修复、风险管控效果评估、修复效果评估、后期管理等活动"⟩
def included_f521d3dd0251_16 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f521d3dd0251_16.term = .yes ∧
  r.description check_f521d3dd0251_16.meaning = .yes
theorem rule_f521d3dd0251_16 (r : Review) (h : included_f521d3dd0251_16 r) :
    assess check_f521d3dd0251_16 r = .conflict ↔ r.usage check_f521d3dd0251_16.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f521d3dd0251_16 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f521d3dd0251_16 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
