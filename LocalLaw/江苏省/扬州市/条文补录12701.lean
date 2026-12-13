import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第四十四条（节选）　本条例所称空巢老年人，是指没有子女或与子女不在同一设区市主城区、同一县（市）居住的老年人，包括一人单独居住的老年人和“双老”家庭老年人。
本法规术语与完整定义的双向比对
-/
def check_cf29c02bb1a5_44 : Rule :=
  ⟨"空巢老年人", "没有子女或与子女不在同一设区市主城区、同一县（市）居住的老年人，包括一人单独居住的老年人和“双老”家庭老年人"⟩
theorem rule_cf29c02bb1a5_44 (e : Review) :
    assess check_cf29c02bb1a5_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cf29c02bb1a5_44.term = .yes ∧
      ((e.description check_cf29c02bb1a5_44.meaning = .yes ∧ e.usage check_cf29c02bb1a5_44.term = .no) ∨
       (e.description check_cf29c02bb1a5_44.meaning = .no ∧ e.usage check_cf29c02bb1a5_44.term = .yes)) :=
  conflict_iff check_cf29c02bb1a5_44 e
example : tests check_cf29c02bb1a5_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
