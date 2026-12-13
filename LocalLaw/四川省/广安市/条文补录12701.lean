import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广安市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79
原文节选
第三条（节选）　本条例所称红色资源，是指五四运动以来，中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义、教育意义的物质资源和精神资源。
本法规术语与完整定义的双向比对
-/
def check_f9e301db3516_3 : Rule :=
  ⟨"红色资源", "五四运动以来，中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义、教育意义的物质资源和精神资源"⟩
theorem rule_f9e301db3516_3 (e : Review) :
    assess check_f9e301db3516_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f9e301db3516_3.term = .yes ∧
      ((e.description check_f9e301db3516_3.meaning = .yes ∧ e.usage check_f9e301db3516_3.term = .no) ∨
       (e.description check_f9e301db3516_3.meaning = .no ∧ e.usage check_f9e301db3516_3.term = .yes)) :=
  conflict_iff check_f9e301db3516_3 e
example : tests check_f9e301db3516_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
