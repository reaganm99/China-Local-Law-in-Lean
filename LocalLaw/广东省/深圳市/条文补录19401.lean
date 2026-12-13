import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第五条（节选）　义工服务范围包括助老扶弱、扶贫济困、支教助学、环境保护、社区服务以及其他社会公益性活动。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_859ead5dff3e_5 : Rule := ⟨"义工服务范围", "助老扶弱、扶贫济困、支教助学、环境保护、社区服务以及其他社会公益性活动"⟩
def included_859ead5dff3e_5 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_859ead5dff3e_5.term = .yes ∧
  r.description check_859ead5dff3e_5.meaning = .yes
theorem rule_859ead5dff3e_5 (r : Review) (h : included_859ead5dff3e_5 r) :
    assess check_859ead5dff3e_5 r = .conflict ↔ r.usage check_859ead5dff3e_5.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_859ead5dff3e_5 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_859ead5dff3e_5 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第五条（节选）　深圳大运会知识产权权利人是指国际大体联、中国大体协、深圳大运会组委会、经合法授权的被许可人和其他合法权利人。
条内完整释义与用语一致性
-/
def check_dfaa6934c8e3_5 : Rule :=
  ⟨"深圳大运会知识产权权利人", "国际大体联、中国大体协、深圳大运会组委会、经合法授权的被许可人和其他合法权利人"⟩
theorem rule_dfaa6934c8e3_5 (e : Review) :
    assess check_dfaa6934c8e3_5 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dfaa6934c8e3_5.term = .yes ∧
      ((e.description check_dfaa6934c8e3_5.meaning = .yes ∧ e.usage check_dfaa6934c8e3_5.term = .no) ∨
       (e.description check_dfaa6934c8e3_5.meaning = .no ∧ e.usage check_dfaa6934c8e3_5.term = .yes)) :=
  conflict_iff check_dfaa6934c8e3_5 e
example : tests check_dfaa6934c8e3_5 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
