import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第四十六条（节选）　本条例所称养犬人，包括饲养犬只的居民个人、实际携犬人、犬只领养人。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b4d157941a6c_46 : Rule := ⟨"养犬人", "饲养犬只的居民个人、实际携犬人、犬只领养人"⟩
def included_b4d157941a6c_46 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b4d157941a6c_46.term = .yes ∧
  r.description check_b4d157941a6c_46.meaning = .yes
theorem rule_b4d157941a6c_46 (r : Review) (h : included_b4d157941a6c_46 r) :
    assess check_b4d157941a6c_46 r = .conflict ↔ r.usage check_b4d157941a6c_46.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b4d157941a6c_46 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b4d157941a6c_46 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第三条（节选）　本条例所称城镇供水包括城镇公共供水、自建设施供水和二次供水。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_70730fdfe497_3 : Rule := ⟨"城镇供水", "城镇公共供水、自建设施供水和二次供水"⟩
def included_70730fdfe497_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_70730fdfe497_3.term = .yes ∧
  r.description check_70730fdfe497_3.meaning = .yes
theorem rule_70730fdfe497_3 (r : Review) (h : included_70730fdfe497_3 r) :
    assess check_70730fdfe497_3 r = .conflict ↔ r.usage check_70730fdfe497_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_70730fdfe497_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_70730fdfe497_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
