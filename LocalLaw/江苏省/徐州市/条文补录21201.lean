import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第十二条（节选）　各级总河长是本行政区域内河长制湖长制的第一责任人，负责部署河湖管理和保护的重大任务、重大专项行动，协调解决河湖工作中的重大问题，组织督促检查、绩效考核和问责追究。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1e49854159e3_12 : Rule := ⟨"本行政区域内河长制湖长制的第一责任人", "各级总河长"⟩
def included_1e49854159e3_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1e49854159e3_12.term = .yes ∧
  r.description check_1e49854159e3_12.meaning = .yes
theorem rule_1e49854159e3_12 (r : Review) (h : included_1e49854159e3_12 r) :
    assess check_1e49854159e3_12 r = .conflict ↔ r.usage check_1e49854159e3_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1e49854159e3_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1e49854159e3_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
