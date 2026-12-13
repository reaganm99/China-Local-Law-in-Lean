import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第五条（节选）　东湖生态旅游风景区管理委员会（以下简称风景区管委会）是市人民政府的派出机构，按照市人民政府赋予的职责，负责风景区的规划、保护、利用、服务和管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_423e666bec29_5 : Rule := ⟨"市人民政府的派出机构", "东湖生态旅游风景区管理委员会（以下简称风景区管委会）"⟩
def included_423e666bec29_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_423e666bec29_5.term = .yes ∧
  r.description check_423e666bec29_5.meaning = .yes
theorem rule_423e666bec29_5 (r : Review) (h : included_423e666bec29_5 r) :
    assess check_423e666bec29_5 r = .conflict ↔ r.usage check_423e666bec29_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_423e666bec29_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_423e666bec29_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第五十六条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a8199ea501d2_56 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_a8199ea501d2_56 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a8199ea501d2_56.term = .yes ∧
  r.description check_a8199ea501d2_56.meaning = .yes
theorem rule_a8199ea501d2_56 (r : Review) (h : included_a8199ea501d2_56 r) :
    assess check_a8199ea501d2_56 r = .conflict ↔ r.usage check_a8199ea501d2_56.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a8199ea501d2_56 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a8199ea501d2_56 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第七十七条（节选）　本办法所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d0d85bf6baa2_77 : Rule := ⟨"本办法所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_d0d85bf6baa2_77 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d0d85bf6baa2_77.term = .yes ∧
  r.description check_d0d85bf6baa2_77.meaning = .yes
theorem rule_d0d85bf6baa2_77 (r : Review) (h : included_d0d85bf6baa2_77 r) :
    assess check_d0d85bf6baa2_77 r = .conflict ↔ r.usage check_d0d85bf6baa2_77.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d0d85bf6baa2_77 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d0d85bf6baa2_77 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十九条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_365b5dc7a592_49 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_365b5dc7a592_49 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_365b5dc7a592_49.term = .yes ∧
  r.description check_365b5dc7a592_49.meaning = .yes
theorem rule_365b5dc7a592_49 (r : Review) (h : included_365b5dc7a592_49 r) :
    assess check_365b5dc7a592_49 r = .conflict ↔ r.usage check_365b5dc7a592_49.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_365b5dc7a592_49 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_365b5dc7a592_49 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第五十九条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_de65460be91e_59 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_de65460be91e_59 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_de65460be91e_59.term = .yes ∧
  r.description check_de65460be91e_59.meaning = .yes
theorem rule_de65460be91e_59 (r : Review) (h : included_de65460be91e_59 r) :
    assess check_de65460be91e_59 r = .conflict ↔ r.usage check_de65460be91e_59.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_de65460be91e_59 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_de65460be91e_59 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第四十七条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_5d0326d43d71_47 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_5d0326d43d71_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_5d0326d43d71_47.term = .yes ∧
  r.description check_5d0326d43d71_47.meaning = .yes
theorem rule_5d0326d43d71_47 (r : Review) (h : included_5d0326d43d71_47 r) :
    assess check_5d0326d43d71_47 r = .conflict ↔ r.usage check_5d0326d43d71_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_5d0326d43d71_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_5d0326d43d71_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第六十条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8ae7d6606ffe_60 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_8ae7d6606ffe_60 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8ae7d6606ffe_60.term = .yes ∧
  r.description check_8ae7d6606ffe_60.meaning = .yes
theorem rule_8ae7d6606ffe_60 (r : Review) (h : included_8ae7d6606ffe_60 r) :
    assess check_8ae7d6606ffe_60 r = .conflict ↔ r.usage check_8ae7d6606ffe_60.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8ae7d6606ffe_60 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8ae7d6606ffe_60 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第五十六条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_6d4f35d209c5_56 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_6d4f35d209c5_56 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_6d4f35d209c5_56.term = .yes ∧
  r.description check_6d4f35d209c5_56.meaning = .yes
theorem rule_6d4f35d209c5_56 (r : Review) (h : included_6d4f35d209c5_56 r) :
    assess check_6d4f35d209c5_56 r = .conflict ↔ r.usage check_6d4f35d209c5_56.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_6d4f35d209c5_56 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_6d4f35d209c5_56 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第四十一条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bdb807bda002_41 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_bdb807bda002_41 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bdb807bda002_41.term = .yes ∧
  r.description check_bdb807bda002_41.meaning = .yes
theorem rule_bdb807bda002_41 (r : Review) (h : included_bdb807bda002_41 r) :
    assess check_bdb807bda002_41 r = .conflict ↔ r.usage check_bdb807bda002_41.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bdb807bda002_41 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bdb807bda002_41 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第四十条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_be3d90d59304_40 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_be3d90d59304_40 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_be3d90d59304_40.term = .yes ∧
  r.description check_be3d90d59304_40.meaning = .yes
theorem rule_be3d90d59304_40 (r : Review) (h : included_be3d90d59304_40 r) :
    assess check_be3d90d59304_40 r = .conflict ↔ r.usage check_be3d90d59304_40.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_be3d90d59304_40 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_be3d90d59304_40 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第四十一条（节选）　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4d444733aee1_41 : Rule := ⟨"本条例所称开发区", "武汉东湖新技术开发区、武汉经济技术开发区"⟩
def included_4d444733aee1_41 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4d444733aee1_41.term = .yes ∧
  r.description check_4d444733aee1_41.meaning = .yes
theorem rule_4d444733aee1_41 (r : Review) (h : included_4d444733aee1_41 r) :
    assess check_4d444733aee1_41 r = .conflict ↔ r.usage check_4d444733aee1_41.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4d444733aee1_41 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4d444733aee1_41 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
