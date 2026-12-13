import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第二条（节选）　本条例所称中小学、幼儿园，包括各级人民政府和社会力量依法举办的全日制小学、初中、普通高中、中等职业学校、特殊教育学校和幼儿园。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c2c3829f3f39_2 : Rule := ⟨"中小学、幼儿园", "各级人民政府和社会力量依法举办的全日制小学、初中、普通高中、中等职业学校、特殊教育学校和幼儿园"⟩
def included_c2c3829f3f39_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c2c3829f3f39_2.term = .yes ∧
  r.description check_c2c3829f3f39_2.meaning = .yes
theorem rule_c2c3829f3f39_2 (r : Review) (h : included_c2c3829f3f39_2 r) :
    assess check_c2c3829f3f39_2 r = .conflict ↔ r.usage check_c2c3829f3f39_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c2c3829f3f39_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c2c3829f3f39_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第十四条（节选）　供热设施包括热源生产设施、管网输配设施、换热站设施和户内采暖设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_56ef24c27cfe_14 : Rule := ⟨"供热设施", "热源生产设施、管网输配设施、换热站设施和户内采暖设施"⟩
def included_56ef24c27cfe_14 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_56ef24c27cfe_14.term = .yes ∧
  r.description check_56ef24c27cfe_14.meaning = .yes
theorem rule_56ef24c27cfe_14 (r : Review) (h : included_56ef24c27cfe_14 r) :
    assess check_56ef24c27cfe_14 r = .conflict ↔ r.usage check_56ef24c27cfe_14.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_56ef24c27cfe_14 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_56ef24c27cfe_14 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
