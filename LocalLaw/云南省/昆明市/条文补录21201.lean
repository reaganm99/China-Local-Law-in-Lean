import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第五条（节选）　市、县发展规划分为国民经济和社会发展总体规划（以下简称总体发展规划）、国民经济和社会发展年度计划（以下简称年度计划）、专项发展规划、区域发展规划和主体功能区实施规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_849a9b82c6da_5 : Rule := ⟨"市、县发展规", "国民经济和社会发展总体规划（以下简称总体发展规划）、国民经济和社会发展年度计划（以下简称年度计划）、专项发展规划、区域发展规划和主体功能区实施规划"⟩
def included_849a9b82c6da_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_849a9b82c6da_5.term = .yes ∧
  r.description check_849a9b82c6da_5.meaning = .yes
theorem rule_849a9b82c6da_5 (r : Review) (h : included_849a9b82c6da_5 r) :
    assess check_849a9b82c6da_5 r = .conflict ↔ r.usage check_849a9b82c6da_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_849a9b82c6da_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_849a9b82c6da_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第十三条（节选）　编制发展规划的基本程序主要包括文本起草、衔接协调、意见征询、论证、审核批准和公开发布。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_849a9b82c6da_13 : Rule := ⟨"编制发展规划的基本程序", "文本起草、衔接协调、意见征询、论证、审核批准和公开发布"⟩
def included_849a9b82c6da_13 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_849a9b82c6da_13.term = .yes ∧
  r.description check_849a9b82c6da_13.meaning = .yes
theorem rule_849a9b82c6da_13 (r : Review) (h : included_849a9b82c6da_13 r) :
    assess check_849a9b82c6da_13 r = .conflict ↔ r.usage check_849a9b82c6da_13.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_849a9b82c6da_13 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_849a9b82c6da_13 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第四条（节选）　村民委员会主任、村民小组组长是实施村务公开的主要责任人。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_b486ba50a4e7_4 : Rule := ⟨"实施村务公开的主要责任人", "村民委员会主任、村民小组组长"⟩
def included_b486ba50a4e7_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_b486ba50a4e7_4.term = .yes ∧
  r.description check_b486ba50a4e7_4.meaning = .yes
theorem rule_b486ba50a4e7_4 (r : Review) (h : included_b486ba50a4e7_4 r) :
    assess check_b486ba50a4e7_4 r = .conflict ↔ r.usage check_b486ba50a4e7_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_b486ba50a4e7_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_b486ba50a4e7_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第四条（节选）　市、县（市、区）住房城乡建设行政部门是燃气管理部门，按照规定的权限负责本行政区域内的燃气管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e1db376a4822_4 : Rule := ⟨"燃气管理部门", "市、县（市、区）住房城乡建设行政部门"⟩
def included_e1db376a4822_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e1db376a4822_4.term = .yes ∧
  r.description check_e1db376a4822_4.meaning = .yes
theorem rule_e1db376a4822_4 (r : Review) (h : included_e1db376a4822_4 r) :
    assess check_e1db376a4822_4 r = .conflict ↔ r.usage check_e1db376a4822_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e1db376a4822_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e1db376a4822_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第五条（节选）　市、县（市、区）人民政府工业经济主管部门是本行政区域内的节能行政主管部门，负责对辖区内节能工作的规划、宣传、指导、协调和监督管理。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_961704906fb9_5 : Rule := ⟨"本行政区域内的节能行政主管部门", "市、县（市、区）人民政府工业经济主管部门"⟩
def included_961704906fb9_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_961704906fb9_5.term = .yes ∧
  r.description check_961704906fb9_5.meaning = .yes
theorem rule_961704906fb9_5 (r : Review) (h : included_961704906fb9_5 r) :
    assess check_961704906fb9_5 r = .conflict ↔ r.usage check_961704906fb9_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_961704906fb9_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_961704906fb9_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
