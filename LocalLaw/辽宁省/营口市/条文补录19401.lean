import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第二十二条（节选）　城市供水设施包括城市供水水库、井室（含井盖）、渗渠、净配水厂、引水渠道、输配水管道、加压泵站、阀门、计量器具、消火栓及其附属设施等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_32a51c9df1f8_22 : Rule := ⟨"城市供水设施", "城市供水水库、井室（含井盖）、渗渠、净配水厂、引水渠道、输配水管道、加压泵站、阀门、计量器具、消火栓及其附属设施等"⟩
def included_32a51c9df1f8_22 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_32a51c9df1f8_22.term = .yes ∧
  r.description check_32a51c9df1f8_22.meaning = .yes
theorem rule_32a51c9df1f8_22 (r : Review) (h : included_32a51c9df1f8_22 r) :
    assess check_32a51c9df1f8_22 r = .conflict ↔ r.usage check_32a51c9df1f8_22.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_32a51c9df1f8_22 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_32a51c9df1f8_22 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
