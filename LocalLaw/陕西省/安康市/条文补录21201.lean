import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第十条（节选）　各级总河湖长是本行政区域内河湖长制的第一责任人，对本行政区域内的河道管理和保护负总责，负责部署河道管理和保护的重大任务、重大专项行动，协调解决河道管理工作中的重大问题，组织督促检查、绩效考核和问责追究等。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_37668a2b39dc_10 : Rule := ⟨"本行政区域内河湖长制的第一责任人", "各级总河湖长"⟩
def included_37668a2b39dc_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_37668a2b39dc_10.term = .yes ∧
  r.description check_37668a2b39dc_10.meaning = .yes
theorem rule_37668a2b39dc_10 (r : Review) (h : included_37668a2b39dc_10 r) :
    assess check_37668a2b39dc_10 r = .conflict ↔ r.usage check_37668a2b39dc_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_37668a2b39dc_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_37668a2b39dc_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
