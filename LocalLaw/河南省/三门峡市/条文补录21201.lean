import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第六条（节选）　县级以上人民政府林业行政主管部门是白天鹅及其栖息地保护的主管部门，负责本行政区域内白天鹅及其栖息地保护的组织实施、综合协调和指导监督工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2667b19caf67_6 : Rule := ⟨"白天鹅及其栖息地保护的主管部门", "县级以上人民政府林业行政主管部门"⟩
def included_2667b19caf67_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2667b19caf67_6.term = .yes ∧
  r.description check_2667b19caf67_6.meaning = .yes
theorem rule_2667b19caf67_6 (r : Review) (h : included_2667b19caf67_6 r) :
    assess check_2667b19caf67_6 r = .conflict ↔ r.usage check_2667b19caf67_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2667b19caf67_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2667b19caf67_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
