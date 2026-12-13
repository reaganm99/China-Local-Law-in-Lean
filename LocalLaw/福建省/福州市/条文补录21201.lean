import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第六条（节选）　水行政主管部门是本市全域治水的主管部门，负责组织实施本条例。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_7b43cc60864e_6 : Rule := ⟨"本市全域治水的主管部门", "水行政主管部门"⟩
def included_7b43cc60864e_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_7b43cc60864e_6.term = .yes ∧
  r.description check_7b43cc60864e_6.meaning = .yes
theorem rule_7b43cc60864e_6 (r : Review) (h : included_7b43cc60864e_6 r) :
    assess check_7b43cc60864e_6 r = .conflict ↔ r.usage check_7b43cc60864e_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_7b43cc60864e_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_7b43cc60864e_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第六条（节选）　福州市建设行政主管部门是本市城市排水设施行政主管部门，负责组织实施本办法。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_148c18c0bd02_6 : Rule := ⟨"本市城市排水设施行政主管部门", "福州市建设行政主管部门"⟩
def included_148c18c0bd02_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_148c18c0bd02_6.term = .yes ∧
  r.description check_148c18c0bd02_6.meaning = .yes
theorem rule_148c18c0bd02_6 (r : Review) (h : included_148c18c0bd02_6 r) :
    assess check_148c18c0bd02_6 r = .conflict ↔ r.usage check_148c18c0bd02_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_148c18c0bd02_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_148c18c0bd02_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第二十九条（节选）　设置人是户外广告安全管理的责任主体。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b3f0046e0a4e_29 : Rule := ⟨"户外广告安全管理的责任主体", "设置人"⟩
def included_b3f0046e0a4e_29 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b3f0046e0a4e_29.term = .yes ∧
  r.description check_b3f0046e0a4e_29.meaning = .yes
theorem rule_b3f0046e0a4e_29 (r : Review) (h : included_b3f0046e0a4e_29 r) :
    assess check_b3f0046e0a4e_29 r = .conflict ↔ r.usage check_b3f0046e0a4e_29.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b3f0046e0a4e_29 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b3f0046e0a4e_29 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
