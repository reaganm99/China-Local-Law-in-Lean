import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《文山壮族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，引领良好社会风尚，体现社会文明进步的行为。
本法规术语与完整定义的双向比对
-/
def check_118e54c98881_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律法规，践行社会主义核心价值观，符合新时代公民道德要求，维护公序良俗，引领良好社会风尚，体现社会文明进步的行为"⟩
theorem rule_118e54c98881_3 (e : Review) :
    assess check_118e54c98881_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_118e54c98881_3.term = .yes ∧
      ((e.description check_118e54c98881_3.meaning = .yes ∧ e.usage check_118e54c98881_3.term = .no) ∨
       (e.description check_118e54c98881_3.meaning = .no ∧ e.usage check_118e54c98881_3.term = .yes)) :=
  conflict_iff check_118e54c98881_3 e
example : tests check_118e54c98881_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第二条（节选）　本条例所称河道，是指河流、湖泊、人工水道、水库库区、行洪区、蓄滞洪区。
本法规术语与完整定义的双向比对
-/
def check_9f296c1890c0_2 : Rule :=
  ⟨"河道", "河流、湖泊、人工水道、水库库区、行洪区、蓄滞洪区"⟩
theorem rule_9f296c1890c0_2 (e : Review) :
    assess check_9f296c1890c0_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9f296c1890c0_2.term = .yes ∧
      ((e.description check_9f296c1890c0_2.meaning = .yes ∧ e.usage check_9f296c1890c0_2.term = .no) ∨
       (e.description check_9f296c1890c0_2.meaning = .no ∧ e.usage check_9f296c1890c0_2.term = .yes)) :=
  conflict_iff check_9f296c1890c0_2 e
example : tests check_9f296c1890c0_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
