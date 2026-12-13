import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第二十五条（节选）　本条例所称城市道路设施包括车行道（含机动车道和非机动车道）、人行道（含盲道和缘石坡道）、路肩、路边坡、路边沟、路名牌、隔离带等设施及道路附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_49e1a0e23cd7_25 : Rule := ⟨"城市道路设施", "车行道（含机动车道和非机动车道）、人行道（含盲道和缘石坡道）、路肩、路边坡、路边沟、路名牌、隔离带等设施及道路附属设施"⟩
def included_49e1a0e23cd7_25 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_49e1a0e23cd7_25.term = .yes ∧
  r.description check_49e1a0e23cd7_25.meaning = .yes
theorem rule_49e1a0e23cd7_25 (r : Review) (h : included_49e1a0e23cd7_25 r) :
    assess check_49e1a0e23cd7_25 r = .conflict ↔ r.usage check_49e1a0e23cd7_25.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_49e1a0e23cd7_25 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_49e1a0e23cd7_25 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四十条（节选）　本条例所称城市桥涵设施包括各种桥梁、涵洞、地下通道、隧道以及标志牌等桥涵附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_49e1a0e23cd7_40 : Rule := ⟨"城市桥涵设施", "各种桥梁、涵洞、地下通道、隧道以及标志牌等桥涵附属设施"⟩
def included_49e1a0e23cd7_40 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_49e1a0e23cd7_40.term = .yes ∧
  r.description check_49e1a0e23cd7_40.meaning = .yes
theorem rule_49e1a0e23cd7_40 (r : Review) (h : included_49e1a0e23cd7_40 r) :
    assess check_49e1a0e23cd7_40 r = .conflict ↔ r.usage check_49e1a0e23cd7_40.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_49e1a0e23cd7_40 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_49e1a0e23cd7_40 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《海口市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1
原文节选
第四十六条（节选）　本条例所称城市道路照明设施包括城市道路、桥涵、广场、公共绿地等处的路灯配电室、变压器、配电箱、灯杆、地上地下管线、灯具、工作井以及照明附属设备等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_49e1a0e23cd7_46 : Rule := ⟨"城市道路照明设施", "城市道路、桥涵、广场、公共绿地等处的路灯配电室、变压器、配电箱、灯杆、地上地下管线、灯具、工作井以及照明附属设备等"⟩
def included_49e1a0e23cd7_46 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_49e1a0e23cd7_46.term = .yes ∧
  r.description check_49e1a0e23cd7_46.meaning = .yes
theorem rule_49e1a0e23cd7_46 (r : Review) (h : included_49e1a0e23cd7_46 r) :
    assess check_49e1a0e23cd7_46 r = .conflict ↔ r.usage check_49e1a0e23cd7_46.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_49e1a0e23cd7_46 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_49e1a0e23cd7_46 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
