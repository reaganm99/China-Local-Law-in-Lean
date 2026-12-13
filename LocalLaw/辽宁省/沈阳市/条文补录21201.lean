import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《沈阳市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7ace83831
原文节选
第四条（节选）　沈阳住房公积金管理委员会（以下简称管委会）是住房公积金管理的决策机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6ea5e7686920_4 : Rule := ⟨"住房公积金管理的决策机构", "沈阳住房公积金管理委员会（以下简称管委会）"⟩
def included_6ea5e7686920_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6ea5e7686920_4.term = .yes ∧
  r.description check_6ea5e7686920_4.meaning = .yes
theorem rule_6ea5e7686920_4 (r : Review) (h : included_6ea5e7686920_4 r) :
    assess check_6ea5e7686920_4 r = .conflict ↔ r.usage check_6ea5e7686920_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6ea5e7686920_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6ea5e7686920_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第八条（节选）　专职督学包括主任督学、副主任督学、督学、助理督学。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_93e1e9685eff_8 : Rule := ⟨"专职督学", "主任督学、副主任督学、督学、助理督学"⟩
def included_93e1e9685eff_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_93e1e9685eff_8.term = .yes ∧
  r.description check_93e1e9685eff_8.meaning = .yes
theorem rule_93e1e9685eff_8 (r : Review) (h : included_93e1e9685eff_8 r) :
    assess check_93e1e9685eff_8 r = .conflict ↔ r.usage check_93e1e9685eff_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_93e1e9685eff_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_93e1e9685eff_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《沈阳市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edb0da2d6f
原文节选
第十二条（节选）　教育督导分为综合督导、专项督导和随机督导。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_93e1e9685eff_12 : Rule := ⟨"教育督导", "综合督导、专项督导和随机督导"⟩
def included_93e1e9685eff_12 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_93e1e9685eff_12.term = .yes ∧
  r.description check_93e1e9685eff_12.meaning = .yes
theorem rule_93e1e9685eff_12 (r : Review) (h : included_93e1e9685eff_12 r) :
    assess check_93e1e9685eff_12 r = .conflict ↔ r.usage check_93e1e9685eff_12.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_93e1e9685eff_12 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_93e1e9685eff_12 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第六条（节选）　科学技术协会是科学技术工作者的群众组织，是科普工作的主要社会力量，依法履行科普工作职责。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8911e70accc4_6 : Rule := ⟨"科学技术工作者的群众组织", "科学技术协会"⟩
def included_8911e70accc4_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8911e70accc4_6.term = .yes ∧
  r.description check_8911e70accc4_6.meaning = .yes
theorem rule_8911e70accc4_6 (r : Review) (h : included_8911e70accc4_6 r) :
    assess check_8911e70accc4_6 r = .conflict ↔ r.usage check_8911e70accc4_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8911e70accc4_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8911e70accc4_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
