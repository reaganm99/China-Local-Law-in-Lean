import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第二十条（节选）　燃气经营包括管道燃气经营、瓶装燃气经营、燃气汽车加气站经营以及其他燃气经营。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_94644be9d427_20 : Rule := ⟨"燃气经营", "管道燃气经营、瓶装燃气经营、燃气汽车加气站经营以及其他燃气经营"⟩
def included_94644be9d427_20 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_94644be9d427_20.term = .yes ∧
  r.description check_94644be9d427_20.meaning = .yes
theorem rule_94644be9d427_20 (r : Review) (h : included_94644be9d427_20 r) :
    assess check_94644be9d427_20 r = .conflict ↔ r.usage check_94644be9d427_20.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_94644be9d427_20 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_94644be9d427_20 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第四条（节选）　省、市、县（含县级市、区）人民政府物价部门是涉案物品估价的主管部门，负责涉案物品估价的监督管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a171c15d6162_4 : Rule := ⟨"涉案物品估价的主管部门", "省、市、县（含县级市、区）人民政府物价部门"⟩
def included_a171c15d6162_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a171c15d6162_4.term = .yes ∧
  r.description check_a171c15d6162_4.meaning = .yes
theorem rule_a171c15d6162_4 (r : Review) (h : included_a171c15d6162_4 r) :
    assess check_a171c15d6162_4 r = .conflict ↔ r.usage check_a171c15d6162_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a171c15d6162_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a171c15d6162_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第五条（节选）　涉案物品的估价机构是物价部门设立的价格事务所和国家法律、法规规定的估价机构。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a171c15d6162_5 : Rule := ⟨"物价部门设立的价格事务所和国家法律、法规规定的估价机构", "涉案物品的估价机构"⟩
def included_a171c15d6162_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a171c15d6162_5.term = .yes ∧
  r.description check_a171c15d6162_5.meaning = .yes
theorem rule_a171c15d6162_5 (r : Review) (h : included_a171c15d6162_5 r) :
    assess check_a171c15d6162_5 r = .conflict ↔ r.usage check_a171c15d6162_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a171c15d6162_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a171c15d6162_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《辽宁省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f
原文节选
第三条（节选）　科协是科学技术工作者的群众组织，是中国共产党领导下的人民团体，是党和政府联系科学技术工作者的桥梁和纽带，是推动科学技术事业发展的重要力量，是国家创新体系的重要组成部分。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a273af02f0cb_3 : Rule := ⟨"科学技术工作者的群众组织", "科协"⟩
def included_a273af02f0cb_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a273af02f0cb_3.term = .yes ∧
  r.description check_a273af02f0cb_3.meaning = .yes
theorem rule_a273af02f0cb_3 (r : Review) (h : included_a273af02f0cb_3 r) :
    assess check_a273af02f0cb_3 r = .conflict ↔ r.usage check_a273af02f0cb_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a273af02f0cb_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a273af02f0cb_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
