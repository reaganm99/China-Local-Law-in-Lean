import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第二十二条（节选）　本条例所称城市供水设施包括城市公共供水设施和用户用水设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0d59ff57251f_22 : Rule := ⟨"城市供水设施", "城市公共供水设施和用户用水设施"⟩
def included_0d59ff57251f_22 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0d59ff57251f_22.term = .yes ∧
  r.description check_0d59ff57251f_22.meaning = .yes
theorem rule_0d59ff57251f_22 (r : Review) (h : included_0d59ff57251f_22 r) :
    assess check_0d59ff57251f_22 r = .conflict ↔ r.usage check_0d59ff57251f_22.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0d59ff57251f_22 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0d59ff57251f_22 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第四十九条（节选）　特殊困难老年人，是指失能、失智老年人，患有重大疾病且符合家庭病床建床条件的老年人，重度残疾老年人，计划生育特殊家庭老年人等经有关部门认定的老年人。
条内完整释义与用语一致性
-/
def check_c8036594617d_49 : Rule :=
  ⟨"特殊困难老年人", "失能、失智老年人，患有重大疾病且符合家庭病床建床条件的老年人，重度残疾老年人，计划生育特殊家庭老年人等经有关部门认定的老年人"⟩
theorem rule_c8036594617d_49 (e : Review) :
    assess check_c8036594617d_49 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c8036594617d_49.term = .yes ∧
      ((e.description check_c8036594617d_49.meaning = .yes ∧ e.usage check_c8036594617d_49.term = .no) ∨
       (e.description check_c8036594617d_49.meaning = .no ∧ e.usage check_c8036594617d_49.term = .yes)) :=
  conflict_iff check_c8036594617d_49 e
example : tests check_c8036594617d_49 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第二十五条（节选）　本条例所称城市桥涵设施包括桥梁（含高架道路、立体交叉桥、人行天桥）、地道、涵洞、隧道及其附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8afb9d0ad596_25 : Rule := ⟨"城市桥涵设施", "桥梁（含高架道路、立体交叉桥、人行天桥）、地道、涵洞、隧道及其附属设施"⟩
def included_8afb9d0ad596_25 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8afb9d0ad596_25.term = .yes ∧
  r.description check_8afb9d0ad596_25.meaning = .yes
theorem rule_8afb9d0ad596_25 (r : Review) (h : included_8afb9d0ad596_25 r) :
    assess check_8afb9d0ad596_25 r = .conflict ↔ r.usage check_8afb9d0ad596_25.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8afb9d0ad596_25 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8afb9d0ad596_25 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十五条（节选）　本条例所称城市排水设施包括各类雨水口、雨水管道、污水管道、检查井、排水沟、排水泵站、城市污水处理厂及其附属设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8afb9d0ad596_35 : Rule := ⟨"城市排水设施", "各类雨水口、雨水管道、污水管道、检查井、排水沟、排水泵站、城市污水处理厂及其附属设施"⟩
def included_8afb9d0ad596_35 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8afb9d0ad596_35.term = .yes ∧
  r.description check_8afb9d0ad596_35.meaning = .yes
theorem rule_8afb9d0ad596_35 (r : Review) (h : included_8afb9d0ad596_35 r) :
    assess check_8afb9d0ad596_35 r = .conflict ↔ r.usage check_8afb9d0ad596_35.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8afb9d0ad596_35 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8afb9d0ad596_35 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第四十二条（节选）　城市照明设施包括城市功能照明设施和城市景观照明设施。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8afb9d0ad596_42 : Rule := ⟨"城市照明设施", "城市功能照明设施和城市景观照明设施"⟩
def included_8afb9d0ad596_42 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8afb9d0ad596_42.term = .yes ∧
  r.description check_8afb9d0ad596_42.meaning = .yes
theorem rule_8afb9d0ad596_42 (r : Review) (h : included_8afb9d0ad596_42 r) :
    assess check_8afb9d0ad596_42 r = .conflict ↔ r.usage check_8afb9d0ad596_42.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8afb9d0ad596_42 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8afb9d0ad596_42 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第八条（节选）　本条例所称智慧经济发展规划，包括全市智慧经济发展总体规划，区域、部门、领域智慧经济发展专项规划以及规范体系规划等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f7d7a0ce10e0_8 : Rule := ⟨"智慧经济发展规划", "全市智慧经济发展总体规划，区域、部门、领域智慧经济发展专项规划以及规范体系规划等"⟩
def included_f7d7a0ce10e0_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f7d7a0ce10e0_8.term = .yes ∧
  r.description check_f7d7a0ce10e0_8.meaning = .yes
theorem rule_f7d7a0ce10e0_8 (r : Review) (h : included_f7d7a0ce10e0_8 r) :
    assess check_f7d7a0ce10e0_8 r = .conflict ↔ r.usage check_f7d7a0ce10e0_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f7d7a0ce10e0_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f7d7a0ce10e0_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三条（节选）　本条例所称河湖，包括江河、溪流、人工水道等河道，湖泊、水库、山塘，以及列入河湖名录的池塘、塘坝等其他水体。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_71edcb100373_3 : Rule := ⟨"河湖", "江河、溪流、人工水道等河道，湖泊、水库、山塘，以及列入河湖名录的池塘、塘坝等其他水体"⟩
def included_71edcb100373_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_71edcb100373_3.term = .yes ∧
  r.description check_71edcb100373_3.meaning = .yes
theorem rule_71edcb100373_3 (r : Review) (h : included_71edcb100373_3 r) :
    assess check_71edcb100373_3 r = .conflict ↔ r.usage check_71edcb100373_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_71edcb100373_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_71edcb100373_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
