import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第二十三条（节选）　历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段的保护范围包括核心保护范围和建设控制地带。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_1fb030bb8a9d_23 : Rule := ⟨"历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段的保护范围", "核心保护范围和建设控制地带"⟩
def included_1fb030bb8a9d_23 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_1fb030bb8a9d_23.term = .yes ∧
  r.description check_1fb030bb8a9d_23.meaning = .yes
theorem rule_1fb030bb8a9d_23 (r : Review) (h : included_1fb030bb8a9d_23 r) :
    assess check_1fb030bb8a9d_23 r = .conflict ↔ r.usage check_1fb030bb8a9d_23.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_1fb030bb8a9d_23 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_1fb030bb8a9d_23 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第十二条（节选）　特级保护区是全面体现石林喀斯特地质、地貌、遗迹和天然名胜的区域，包括望城山、石箱子、雷打石、仙女湖、李子园箐区域；
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_55771e4f3040_12 : Rule := ⟨"特级保护区是全面体现石林喀斯特地质、地貌、遗迹和天然名胜的区域", "望城山、石箱子、雷打石、仙女湖、李子园箐区域"⟩
def included_55771e4f3040_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_55771e4f3040_12.term = .yes ∧
  r.description check_55771e4f3040_12.meaning = .yes
theorem rule_55771e4f3040_12 (r : Review) (h : included_55771e4f3040_12 r) :
    assess check_55771e4f3040_12 r = .conflict ↔ r.usage check_55771e4f3040_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_55771e4f3040_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_55771e4f3040_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三条（节选）　本条例所称社会医疗保险，包括职工基本医疗保险、城乡居民基本医疗保险、职工大额医疗费用补助和城乡居民大病保险。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b32455d340b4_3 : Rule := ⟨"社会医疗保险", "职工基本医疗保险、城乡居民基本医疗保险、职工大额医疗费用补助和城乡居民大病保险"⟩
def included_b32455d340b4_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b32455d340b4_3.term = .yes ∧
  r.description check_b32455d340b4_3.meaning = .yes
theorem rule_b32455d340b4_3 (r : Review) (h : included_b32455d340b4_3 r) :
    assess check_b32455d340b4_3 r = .conflict ↔ r.usage check_b32455d340b4_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b32455d340b4_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b32455d340b4_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
