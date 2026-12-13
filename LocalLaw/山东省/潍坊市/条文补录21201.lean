import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十七条（节选）　本条例所称12345热线工作人员包括市12345热线工作机构和承办单位工作人员以及其他参与热线事项办理的工作人员。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_fd39b590c43e_37 : Rule := ⟨"本条例所称12345热线工作人员", "市12345热线工作机构和承办单位工作人员以及其他参与热线事项办理的工作人员"⟩
def included_fd39b590c43e_37 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_fd39b590c43e_37.term = .yes ∧
  r.description check_fd39b590c43e_37.meaning = .yes
theorem rule_fd39b590c43e_37 (r : Review) (h : included_fd39b590c43e_37 r) :
    assess check_fd39b590c43e_37 r = .conflict ↔ r.usage check_fd39b590c43e_37.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_fd39b590c43e_37 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_fd39b590c43e_37 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
