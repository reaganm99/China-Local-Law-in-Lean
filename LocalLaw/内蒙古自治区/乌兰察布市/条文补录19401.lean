import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第五十一条（节选）　本条例所称城乡规划，包括城市规划、镇规划、苏木乡规划和嘎查村庄规划。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4e29d5ce8ad7_51 : Rule := ⟨"城乡规划", "城市规划、镇规划、苏木乡规划和嘎查村庄规划"⟩
def included_4e29d5ce8ad7_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4e29d5ce8ad7_51.term = .yes ∧
  r.description check_4e29d5ce8ad7_51.meaning = .yes
theorem rule_4e29d5ce8ad7_51 (r : Review) (h : included_4e29d5ce8ad7_51 r) :
    assess check_4e29d5ce8ad7_51 r = .conflict ↔ r.usage check_4e29d5ce8ad7_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4e29d5ce8ad7_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4e29d5ce8ad7_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《乌兰察布市岱海黄旗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c
原文节选
第二条（节选）　两湖保护范围包括凉城县岱海湖泊湿地自然保护区和察右前旗黄旗海湿地自然保护区及其流域。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2eef9ef52d6b_2 : Rule := ⟨"两湖保护范围", "凉城县岱海湖泊湿地自然保护区和察右前旗黄旗海湿地自然保护区及其流域"⟩
def included_2eef9ef52d6b_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2eef9ef52d6b_2.term = .yes ∧
  r.description check_2eef9ef52d6b_2.meaning = .yes
theorem rule_2eef9ef52d6b_2 (r : Review) (h : included_2eef9ef52d6b_2 r) :
    assess check_2eef9ef52d6b_2 r = .conflict ↔ r.usage check_2eef9ef52d6b_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2eef9ef52d6b_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2eef9ef52d6b_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
