import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第七条（节选）　市文物行政管理部门所属的文物事业单位是保护、研究、宣传文物的业务机构，并根据文物行政管理部门的委托进行委托范围内的文物行政管理工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_12c9344db151_7 : Rule := ⟨"保护、研究、宣传文物的业务机构", "市文物行政管理部门所属的文物事业单位"⟩
def included_12c9344db151_7 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_12c9344db151_7.term = .yes ∧
  r.description check_12c9344db151_7.meaning = .yes
theorem rule_12c9344db151_7 (r : Review) (h : included_12c9344db151_7 r) :
    assess check_12c9344db151_7 r = .conflict ↔ r.usage check_12c9344db151_7.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_12c9344db151_7 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_12c9344db151_7 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《洛阳市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce6971c20
原文节选
第二条（节选）　本条例所称中小学校、幼儿园，是指全日制小学、初中、普通高中、中等职业学校、特殊教育学校和幼儿园。
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9ad8c88dbd6b_2 : Rule := ⟨"本条例所称中小学校、幼儿园", "全日制小学、初中、普通高中、中等职业学校、特殊教育学校和幼儿园"⟩
def included_9ad8c88dbd6b_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9ad8c88dbd6b_2.term = .yes ∧
  r.description check_9ad8c88dbd6b_2.meaning = .yes
theorem rule_9ad8c88dbd6b_2 (r : Review) (h : included_9ad8c88dbd6b_2 r) :
    assess check_9ad8c88dbd6b_2 r = .conflict ↔ r.usage check_9ad8c88dbd6b_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9ad8c88dbd6b_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9ad8c88dbd6b_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《洛阳市陆浑水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e3f837b6754
原文节选
第十一条（节选）　陆浑水库饮用水水源保护区分为一级保护区和二级保护区。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_3cf0aa85e823_11 : Rule := ⟨"陆浑水库饮用水水源保护区", "一级保护区和二级保护区"⟩
def included_3cf0aa85e823_11 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_3cf0aa85e823_11.term = .yes ∧
  r.description check_3cf0aa85e823_11.meaning = .yes
theorem rule_3cf0aa85e823_11 (r : Review) (h : included_3cf0aa85e823_11 r) :
    assess check_3cf0aa85e823_11 r = .conflict ↔ r.usage check_3cf0aa85e823_11.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_3cf0aa85e823_11 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_3cf0aa85e823_11 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
