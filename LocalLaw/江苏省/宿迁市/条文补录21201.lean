import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十二条（节选）　城市绿线范围内已建成的绿地分为永久保护绿地、重点保护绿地和一般保护绿地。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bd5ad874cf01_12 : Rule := ⟨"城市绿线范围内已建成的绿地", "永久保护绿地、重点保护绿地和一般保护绿地"⟩
def included_bd5ad874cf01_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bd5ad874cf01_12.term = .yes ∧
  r.description check_bd5ad874cf01_12.meaning = .yes
theorem rule_bd5ad874cf01_12 (r : Review) (h : included_bd5ad874cf01_12 r) :
    assess check_bd5ad874cf01_12 r = .conflict ↔ r.usage check_bd5ad874cf01_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bd5ad874cf01_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bd5ad874cf01_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第四条（节选）　生产经营单位是安全生产的责任主体，对本单位的安全生产承担主体责任，依法对未履行安全生产主体责任导致的后果负责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e7605cb52c4c_4 : Rule := ⟨"安全生产的责任主体", "生产经营单位"⟩
def included_e7605cb52c4c_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e7605cb52c4c_4.term = .yes ∧
  r.description check_e7605cb52c4c_4.meaning = .yes
theorem rule_e7605cb52c4c_4 (r : Review) (h : included_e7605cb52c4c_4 r) :
    assess check_e7605cb52c4c_4 r = .conflict ↔ r.usage check_e7605cb52c4c_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e7605cb52c4c_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e7605cb52c4c_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
