import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第五十四条（节选）　本条例所称午间是指中午十二点至十四点之间，夜间是指晚上二十二点至次日六点之间。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c18dfeedc321_54 : Rule := ⟨"本条例所称午间", "中午十二点至十四点之间，夜间是指晚上二十二点至次日六点之间"⟩
def included_c18dfeedc321_54 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c18dfeedc321_54.term = .yes ∧
  r.description check_c18dfeedc321_54.meaning = .yes
theorem rule_c18dfeedc321_54 (r : Review) (h : included_c18dfeedc321_54 r) :
    assess check_c18dfeedc321_54 r = .conflict ↔ r.usage check_c18dfeedc321_54.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c18dfeedc321_54 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c18dfeedc321_54 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第四条（节选）　市、县（市）区人民政府统计机构是本行政区域内统计工作的行政主管部门，负责监督、管理本行政区域内的统计工作，并统一领导和协调本行政区域内包括中央和地方单位的统计工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5a98621ecafb_4 : Rule := ⟨"本行政区域内统计工作的行政主管部门", "市、县（市）区人民政府统计机构"⟩
def included_5a98621ecafb_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5a98621ecafb_4.term = .yes ∧
  r.description check_5a98621ecafb_4.meaning = .yes
theorem rule_5a98621ecafb_4 (r : Review) (h : included_5a98621ecafb_4 r) :
    assess check_5a98621ecafb_4 r = .conflict ↔ r.usage check_5a98621ecafb_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5a98621ecafb_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5a98621ecafb_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
