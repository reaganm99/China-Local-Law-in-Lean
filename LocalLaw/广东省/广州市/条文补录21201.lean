import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第六十六条（节选）　本条例关于“三十日”、“九十日”、“一百八十日”的规定是指自然日。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bf01e52da037_66 : Rule := ⟨"本条例关于“三十日”、“九十日”、“一百八十日”的规定", "自然日"⟩
def included_bf01e52da037_66 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bf01e52da037_66.term = .yes ∧
  r.description check_bf01e52da037_66.meaning = .yes
theorem rule_bf01e52da037_66 (r : Review) (h : included_bf01e52da037_66 r) :
    assess check_bf01e52da037_66 r = .conflict ↔ r.usage check_bf01e52da037_66.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bf01e52da037_66 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bf01e52da037_66 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第四条（节选）　本市公安局是实施本规定的主管机关。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3476dca8e565_4 : Rule := ⟨"实施本规定的主管机关", "本市公安局"⟩
def included_3476dca8e565_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3476dca8e565_4.term = .yes ∧
  r.description check_3476dca8e565_4.meaning = .yes
theorem rule_3476dca8e565_4 (r : Review) (h : included_3476dca8e565_4 r) :
    assess check_3476dca8e565_4 r = .conflict ↔ r.usage check_3476dca8e565_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3476dca8e565_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3476dca8e565_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
