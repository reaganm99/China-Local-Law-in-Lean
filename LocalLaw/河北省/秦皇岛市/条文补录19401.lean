import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《秦皇岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902
原文节选
第四十四条（节选）　本条例所称县（区）包括秦皇岛经济技术开发区和北戴河新区。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f0827efcffa1_44 : Rule := ⟨"县（区）", "秦皇岛经济技术开发区和北戴河新区"⟩
def included_f0827efcffa1_44 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f0827efcffa1_44.term = .yes ∧
  r.description check_f0827efcffa1_44.meaning = .yes
theorem rule_f0827efcffa1_44 (r : Review) (h : included_f0827efcffa1_44 r) :
    assess check_f0827efcffa1_44 r = .conflict ↔ r.usage check_f0827efcffa1_44.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f0827efcffa1_44 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f0827efcffa1_44 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
原文节选
第五十九条（节选）　本条例所称县（区）包括秦皇岛经济技术开发区和北戴河新区。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8187ee855d7d_59 : Rule := ⟨"县（区）", "秦皇岛经济技术开发区和北戴河新区"⟩
def included_8187ee855d7d_59 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8187ee855d7d_59.term = .yes ∧
  r.description check_8187ee855d7d_59.meaning = .yes
theorem rule_8187ee855d7d_59 (r : Review) (h : included_8187ee855d7d_59 r) :
    assess check_8187ee855d7d_59 r = .conflict ↔ r.usage check_8187ee855d7d_59.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8187ee855d7d_59 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8187ee855d7d_59 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
原文节选
第四十二条（节选）　本条例所称县、区包括秦皇岛经济技术开发区和北戴河新区。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_89e5066661fc_42 : Rule := ⟨"县、区", "秦皇岛经济技术开发区和北戴河新区"⟩
def included_89e5066661fc_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_89e5066661fc_42.term = .yes ∧
  r.description check_89e5066661fc_42.meaning = .yes
theorem rule_89e5066661fc_42 (r : Review) (h : included_89e5066661fc_42 r) :
    assess check_89e5066661fc_42 r = .conflict ↔ r.usage check_89e5066661fc_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_89e5066661fc_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_89e5066661fc_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
原文节选
第四十四条（节选）　本条例所称县（区）包括秦皇岛经济技术开发区和北戴河新区。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_56ab34e53f30_44 : Rule := ⟨"县（区）", "秦皇岛经济技术开发区和北戴河新区"⟩
def included_56ab34e53f30_44 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_56ab34e53f30_44.term = .yes ∧
  r.description check_56ab34e53f30_44.meaning = .yes
theorem rule_56ab34e53f30_44 (r : Review) (h : included_56ab34e53f30_44 r) :
    assess check_56ab34e53f30_44 r = .conflict ↔ r.usage check_56ab34e53f30_44.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_56ab34e53f30_44 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_56ab34e53f30_44 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
