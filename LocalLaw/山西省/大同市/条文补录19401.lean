import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《云冈石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744e1b73d70b2d
原文节选
第九条（节选）　云冈石窟保护区包括地上保护区和地下保护区；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_200a2db448db_9 : Rule := ⟨"云冈石窟保护区", "地上保护区和地下保护区"⟩
def included_200a2db448db_9 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_200a2db448db_9.term = .yes ∧
  r.description check_200a2db448db_9.meaning = .yes
theorem rule_200a2db448db_9 (r : Review) (h : included_200a2db448db_9 r) :
    assess check_200a2db448db_9 r = .conflict ↔ r.usage check_200a2db448db_9.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_200a2db448db_9 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_200a2db448db_9 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第七条（节选）　城乡规划包括城镇体系规划、城市规划、镇规划、乡规划和村庄规划。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f61218c63b89_7 : Rule := ⟨"城乡规划", "城镇体系规划、城市规划、镇规划、乡规划和村庄规划"⟩
def included_f61218c63b89_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f61218c63b89_7.term = .yes ∧
  r.description check_f61218c63b89_7.meaning = .yes
theorem rule_f61218c63b89_7 (r : Review) (h : included_f61218c63b89_7 r) :
    assess check_f61218c63b89_7 r = .conflict ↔ r.usage check_f61218c63b89_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f61218c63b89_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f61218c63b89_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大同市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f83281f321c9
原文节选
第二条（节选）　本条例所称城市管理区，包括市辖区、县中心城区、实行城市化管理的区域。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5432534a8641_2 : Rule := ⟨"城市管理区", "市辖区、县中心城区、实行城市化管理的区域"⟩
def included_5432534a8641_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5432534a8641_2.term = .yes ∧
  r.description check_5432534a8641_2.meaning = .yes
theorem rule_5432534a8641_2 (r : Review) (h : included_5432534a8641_2 r) :
    assess check_5432534a8641_2 r = .conflict ↔ r.usage check_5432534a8641_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5432534a8641_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5432534a8641_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《大同市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828a6286e1f59
原文节选
第二条（节选）　本条例所称电动车，包括电动自行车、电动三轮低速载货车、小型低速电动汽车。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e5991f501558_2 : Rule := ⟨"电动车", "电动自行车、电动三轮低速载货车、小型低速电动汽车"⟩
def included_e5991f501558_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e5991f501558_2.term = .yes ∧
  r.description check_e5991f501558_2.meaning = .yes
theorem rule_e5991f501558_2 (r : Review) (h : included_e5991f501558_2 r) :
    assess check_e5991f501558_2 r = .conflict ↔ r.usage check_e5991f501558_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e5991f501558_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e5991f501558_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
