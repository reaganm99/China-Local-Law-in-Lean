import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第二十七条（节选）　本条例所指的中小学校、幼儿园用地包含公办和民办的中小学校、幼儿园用地。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_913ff38b5243_27 : Rule := ⟨"本条例所指的中小学校、幼儿园用地", "公办和民办的中小学校、幼儿园用地"⟩
def included_913ff38b5243_27 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_913ff38b5243_27.term = .yes ∧
  r.description check_913ff38b5243_27.meaning = .yes
theorem rule_913ff38b5243_27 (r : Review) (h : included_913ff38b5243_27 r) :
    assess check_913ff38b5243_27 r = .conflict ↔ r.usage check_913ff38b5243_27.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_913ff38b5243_27 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_913ff38b5243_27 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第四条（节选）　市人民政府市政行政主管部门（以下称市市政设施主管部门）是本市市政设施的主管部门，负责市辖三区建成区内市政设施的管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bf4c1a855f11_4 : Rule := ⟨"本市市政设施的主管部门", "市人民政府市政行政主管部门（以下称市市政设施主管部门）"⟩
def included_bf4c1a855f11_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bf4c1a855f11_4.term = .yes ∧
  r.description check_bf4c1a855f11_4.meaning = .yes
theorem rule_bf4c1a855f11_4 (r : Review) (h : included_bf4c1a855f11_4 r) :
    assess check_bf4c1a855f11_4 r = .conflict ↔ r.usage check_bf4c1a855f11_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bf4c1a855f11_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bf4c1a855f11_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第十四条（节选）　直接实施行政执法行为的行政执法人员是行政执法责任人，对本人的行政执法行为承担直接责任。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_2ce60144cea6_14 : Rule := ⟨"行政执法责任人", "直接实施行政执法行为的行政执法人员"⟩
def included_2ce60144cea6_14 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_2ce60144cea6_14.term = .yes ∧
  r.description check_2ce60144cea6_14.meaning = .yes
theorem rule_2ce60144cea6_14 (r : Review) (h : included_2ce60144cea6_14 r) :
    assess check_2ce60144cea6_14 r = .conflict ↔ r.usage check_2ce60144cea6_14.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_2ce60144cea6_14 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_2ce60144cea6_14 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
