import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第八条（节选）　人民调解委员会是调解民间纠纷的群众性组织。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_dffff1f9936f_8 : Rule := ⟨"调解民间纠纷的群众性组织", "人民调解委员会"⟩
def included_dffff1f9936f_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_dffff1f9936f_8.term = .yes ∧
  r.description check_dffff1f9936f_8.meaning = .yes
theorem rule_dffff1f9936f_8 (r : Review) (h : included_dffff1f9936f_8 r) :
    assess check_dffff1f9936f_8 r = .conflict ↔ r.usage check_dffff1f9936f_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_dffff1f9936f_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_dffff1f9936f_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第六条（节选）　西湖自然生态包括西湖特有的湿润温和小气候及其从森林（亚热带常绿阔叶林）向湿地过渡的植被景观特色和樟、枫等古树名木。
范围含有明示项目
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e0a9b96423fb_6 : Rule := ⟨"西湖自然生态", "西湖特有的湿润温和小气候及其从森林（亚热带常绿阔叶林）向湿地过渡的植被景观特色和樟、枫等古树名木"⟩
def included_e0a9b96423fb_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e0a9b96423fb_6.term = .yes ∧
  r.description check_e0a9b96423fb_6.meaning = .yes
theorem rule_e0a9b96423fb_6 (r : Review) (h : included_e0a9b96423fb_6 r) :
    assess check_e0a9b96423fb_6 r = .conflict ↔ r.usage check_e0a9b96423fb_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e0a9b96423fb_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e0a9b96423fb_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十条（节选）　风景区规划分为风景区总体规划、风景区详细规划和风景区控制性详细规划。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c7039608f55f_10 : Rule := ⟨"风景区规", "风景区总体规划、风景区详细规划和风景区控制性详细规划"⟩
def included_c7039608f55f_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c7039608f55f_10.term = .yes ∧
  r.description check_c7039608f55f_10.meaning = .yes
theorem rule_c7039608f55f_10 (r : Review) (h : included_c7039608f55f_10 r) :
    assess check_c7039608f55f_10 r = .conflict ↔ r.usage check_c7039608f55f_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c7039608f55f_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c7039608f55f_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
