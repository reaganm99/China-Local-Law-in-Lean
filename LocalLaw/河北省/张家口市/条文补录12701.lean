import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《张家口市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8b993530e7
原文节选
第三条（节选）　本条例所称吸烟，是指吸食或者携带点燃的卷烟、雪茄烟、烟丝、烟叶等烟草制品以及电子类烟制品。
本法规术语与完整定义的双向比对
-/
def check_f76cb9b8cb10_3 : Rule :=
  ⟨"吸烟", "吸食或者携带点燃的卷烟、雪茄烟、烟丝、烟叶等烟草制品以及电子类烟制品"⟩
theorem rule_f76cb9b8cb10_3 (e : Review) :
    assess check_f76cb9b8cb10_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f76cb9b8cb10_3.term = .yes ∧
      ((e.description check_f76cb9b8cb10_3.meaning = .yes ∧ e.usage check_f76cb9b8cb10_3.term = .no) ∨
       (e.description check_f76cb9b8cb10_3.meaning = .no ∧ e.usage check_f76cb9b8cb10_3.term = .yes)) :=
  conflict_iff check_f76cb9b8cb10_3 e
example : tests check_f76cb9b8cb10_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第三十二条（节选）　本条例所称地下水，指赋存于地表以下的水体（含地热水、矿泉水）。
本法规术语与完整定义的双向比对
-/
def check_cbef9b900c60_32 : Rule :=
  ⟨"地下水", "赋存于地表以下的水体（含地热水、矿泉水）"⟩
theorem rule_cbef9b900c60_32 (e : Review) :
    assess check_cbef9b900c60_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_cbef9b900c60_32.term = .yes ∧
      ((e.description check_cbef9b900c60_32.meaning = .yes ∧ e.usage check_cbef9b900c60_32.term = .no) ∨
       (e.description check_cbef9b900c60_32.meaning = .no ∧ e.usage check_cbef9b900c60_32.term = .yes)) :=
  conflict_iff check_cbef9b900c60_32 e
example : tests check_cbef9b900c60_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
