import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第八十一条（节选）　本条例所称建设工程，包括建筑工程和市政工程。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_67ab0d795a1d_81 : Rule := ⟨"建设工程", "建筑工程和市政工程"⟩
def included_67ab0d795a1d_81 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_67ab0d795a1d_81.term = .yes ∧
  r.description check_67ab0d795a1d_81.meaning = .yes
theorem rule_67ab0d795a1d_81 (r : Review) (h : included_67ab0d795a1d_81 r) :
    assess check_67ab0d795a1d_81 r = .conflict ↔ r.usage check_67ab0d795a1d_81.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_67ab0d795a1d_81 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_67ab0d795a1d_81 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十八条（节选）　公共信用信息分类包括基础信息、良好信息、失信信息和其他信息。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a34b40b41280_18 : Rule := ⟨"公共信用信息分类", "基础信息、良好信息、失信信息和其他信息"⟩
def included_a34b40b41280_18 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a34b40b41280_18.term = .yes ∧
  r.description check_a34b40b41280_18.meaning = .yes
theorem rule_a34b40b41280_18 (r : Review) (h : included_a34b40b41280_18 r) :
    assess check_a34b40b41280_18 r = .conflict ↔ r.usage check_a34b40b41280_18.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a34b40b41280_18 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a34b40b41280_18 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十九条（节选）　自然人的基础信息包括身份识别信息和记载信用基本情况的信息。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a34b40b41280_19 : Rule := ⟨"自然人的基础信息", "身份识别信息和记载信用基本情况的信息"⟩
def included_a34b40b41280_19 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a34b40b41280_19.term = .yes ∧
  r.description check_a34b40b41280_19.meaning = .yes
theorem rule_a34b40b41280_19 (r : Review) (h : included_a34b40b41280_19 r) :
    assess check_a34b40b41280_19 r = .conflict ↔ r.usage check_a34b40b41280_19.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a34b40b41280_19 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a34b40b41280_19 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
