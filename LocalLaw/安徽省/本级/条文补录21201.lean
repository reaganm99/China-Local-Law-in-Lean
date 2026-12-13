import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第二十二条（节选）　农村公路的养护作业，分为养护工程和日常养护。
分类列举的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_77511b143c63_22 : Rule := ⟨"农村公路的养护作业", "养护工程和日常养护"⟩
def included_77511b143c63_22 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_77511b143c63_22.term = .yes ∧
  r.description check_77511b143c63_22.meaning = .yes
theorem rule_77511b143c63_22 (r : Review) (h : included_77511b143c63_22 r) :
    assess check_77511b143c63_22 r = .conflict ↔ r.usage check_77511b143c63_22.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_77511b143c63_22 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_77511b143c63_22 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第二条（节选）　本规定所称的人大代表建议、批评和意见，是指人大代表在本级人民代表大会会议期间提出的书面建议、批评和意见；
释义的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ae8044a84025_2 : Rule := ⟨"本规定所称的人大代表建议、批评和意见", "人大代表在本级人民代表大会会议期间提出的书面建议、批评和意见"⟩
def included_ae8044a84025_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ae8044a84025_2.term = .yes ∧
  r.description check_ae8044a84025_2.meaning = .yes
theorem rule_ae8044a84025_2 (r : Review) (h : included_ae8044a84025_2 r) :
    assess check_ae8044a84025_2 r = .conflict ↔ r.usage check_ae8044a84025_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ae8044a84025_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ae8044a84025_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《安徽省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceb7a80ea4
原文节选
第二条（节选）　科协是科学技术工作者组成的人民团体，是发展科学技术事业的重要社会力量。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ac090430a75e_2 : Rule := ⟨"科学技术工作者组成的人民团体", "科协"⟩
def included_ac090430a75e_2 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ac090430a75e_2.term = .yes ∧
  r.description check_ac090430a75e_2.meaning = .yes
theorem rule_ac090430a75e_2 (r : Review) (h : included_ac090430a75e_2 r) :
    assess check_ac090430a75e_2 r = .conflict ↔ r.usage check_ac090430a75e_2.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ac090430a75e_2 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ac090430a75e_2 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement
