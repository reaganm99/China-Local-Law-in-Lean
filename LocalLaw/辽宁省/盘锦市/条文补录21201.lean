import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第四十一条（节选）　前款所称废弃食用油脂，是指不能再食用的动植物油脂、各类油水混合物和经油水分离器、隔油池等分离处理后产生的油脂等。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_89320eefb500_41 : Rule := ⟨"前款所称废弃食用油脂", "不能再食用的动植物油脂、各类油水混合物和经油水分离器、隔油池等分离处理后产生的油脂等"⟩
def included_89320eefb500_41 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_89320eefb500_41.term = .yes ∧
  r.description check_89320eefb500_41.meaning = .yes
theorem rule_89320eefb500_41 (r : Review) (h : included_89320eefb500_41 r) :
    assess check_89320eefb500_41 r = .conflict ↔ r.usage check_89320eefb500_41.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_89320eefb500_41 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_89320eefb500_41 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
