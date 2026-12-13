import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《青海省人民政府向省人大常委会报告国有资产管理情况的实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df814f744295
原文节选
第十条（节选）　国有资产综合报告和专项报告包括报告正文、附件及编报说明等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_cf03917619ca_10 : Rule := ⟨"国有资产综合报告和专项报告", "报告正文、附件及编报说明等"⟩
def included_cf03917619ca_10 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_cf03917619ca_10.term = .yes ∧
  r.description check_cf03917619ca_10.meaning = .yes
theorem rule_cf03917619ca_10 (r : Review) (h : included_cf03917619ca_10 r) :
    assess check_cf03917619ca_10 r = .conflict ↔ r.usage check_cf03917619ca_10.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_cf03917619ca_10 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_cf03917619ca_10 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第六十五条（节选）　其他负责人，是指分管安全生产的负责人或者安全总监、主要技术负责人和其他相关负责人。
条内完整释义与用语一致性
-/
def check_4a0c77326696_65 : Rule :=
  ⟨"其他负责人", "分管安全生产的负责人或者安全总监、主要技术负责人和其他相关负责人"⟩
theorem rule_4a0c77326696_65 (e : Review) :
    assess check_4a0c77326696_65 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4a0c77326696_65.term = .yes ∧
      ((e.description check_4a0c77326696_65.meaning = .yes ∧ e.usage check_4a0c77326696_65.term = .no) ∨
       (e.description check_4a0c77326696_65.meaning = .no ∧ e.usage check_4a0c77326696_65.term = .yes)) :=
  conflict_iff check_4a0c77326696_65 e
example : tests check_4a0c77326696_65 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第四条（节选）　保存是指对非物质文化遗产采取的认定、记录、建档等措施。
条内完整释义与用语一致性
-/
def check_5c83bb455641_4 : Rule :=
  ⟨"保存", "对非物质文化遗产采取的认定、记录、建档等措施"⟩
theorem rule_5c83bb455641_4 (e : Review) :
    assess check_5c83bb455641_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5c83bb455641_4.term = .yes ∧
      ((e.description check_5c83bb455641_4.meaning = .yes ∧ e.usage check_5c83bb455641_4.term = .no) ∨
       (e.description check_5c83bb455641_4.meaning = .no ∧ e.usage check_5c83bb455641_4.term = .yes)) :=
  conflict_iff check_5c83bb455641_4 e
example : tests check_5c83bb455641_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
