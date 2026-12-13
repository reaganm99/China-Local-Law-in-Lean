import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第三条（节选）　本条例所称古树是指树龄在100年以上的树木，名木是指具有重要历史、文化、科研价值或者具有重要纪念意义的树木。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_20a2868f4a04_3 : Rule := ⟨"本条例所称古树", "树龄在100年以上的树木，名木是指具有重要历史、文化、科研价值或者具有重要纪念意义的树木"⟩
def included_20a2868f4a04_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_20a2868f4a04_3.term = .yes ∧
  r.description check_20a2868f4a04_3.meaning = .yes
theorem rule_20a2868f4a04_3 (r : Review) (h : included_20a2868f4a04_3 r) :
    assess check_20a2868f4a04_3 r = .conflict ↔ r.usage check_20a2868f4a04_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_20a2868f4a04_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_20a2868f4a04_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
