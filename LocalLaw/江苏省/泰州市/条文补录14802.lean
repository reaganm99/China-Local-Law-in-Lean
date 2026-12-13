import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《泰州市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07
原文节选
第三条（节选）　本条例所称农业面源污染，是指在农业生产经营活动中，不合理使用农业投入品或者未按照规定利用和处置农业废弃物，对水体、土壤、空气以及农产品造成的污染。
本法规术语与完整定义的双向比对
-/
def check_ffefa8f52340_3 : Rule :=
  ⟨"农业面源污染", "在农业生产经营活动中，不合理使用农业投入品或者未按照规定利用和处置农业废弃物，对水体、土壤、空气以及农产品造成的污染"⟩
theorem rule_ffefa8f52340_3 (e : Review) :
    assess check_ffefa8f52340_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_ffefa8f52340_3.term = .yes ∧
      ((e.description check_ffefa8f52340_3.meaning = .yes ∧ e.usage check_ffefa8f52340_3.term = .no) ∨
       (e.description check_ffefa8f52340_3.meaning = .no ∧ e.usage check_ffefa8f52340_3.term = .yes)) :=
  conflict_iff check_ffefa8f52340_3 e
example : tests check_ffefa8f52340_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第二十一条（节选）　本条例所称群租房，是指集中供他人居住，居室达十间以上或者床位达十张以上的出租房屋。
本法规术语与完整定义的双向比对
-/
def check_4aaa91f4290a_21 : Rule :=
  ⟨"群租房", "集中供他人居住，居室达十间以上或者床位达十张以上的出租房屋"⟩
theorem rule_4aaa91f4290a_21 (e : Review) :
    assess check_4aaa91f4290a_21 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4aaa91f4290a_21.term = .yes ∧
      ((e.description check_4aaa91f4290a_21.meaning = .yes ∧ e.usage check_4aaa91f4290a_21.term = .no) ∨
       (e.description check_4aaa91f4290a_21.meaning = .no ∧ e.usage check_4aaa91f4290a_21.term = .yes)) :=
  conflict_iff check_4aaa91f4290a_21 e
example : tests check_4aaa91f4290a_21 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
