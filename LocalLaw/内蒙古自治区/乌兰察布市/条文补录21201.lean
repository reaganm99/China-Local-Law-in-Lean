import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第五十三条（节选）　特定地区包括开发区、边境口岸、独立工矿区、农林牧场区等。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4e29d5ce8ad7_53 : Rule := ⟨"特定地区", "开发区、边境口岸、独立工矿区、农林牧场区等"⟩
def included_4e29d5ce8ad7_53 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4e29d5ce8ad7_53.term = .yes ∧
  r.description check_4e29d5ce8ad7_53.meaning = .yes
theorem rule_4e29d5ce8ad7_53 (r : Review) (h : included_4e29d5ce8ad7_53 r) :
    assess check_4e29d5ce8ad7_53 r = .conflict ↔ r.usage check_4e29d5ce8ad7_53.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4e29d5ce8ad7_53 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4e29d5ce8ad7_53 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
