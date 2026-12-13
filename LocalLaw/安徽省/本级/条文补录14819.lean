import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二条（节选）　本条例所称主要农作物，是指稻、小麦、玉米、棉花、大豆。
本法规术语与完整定义的双向比对
-/
def check_13d312b14424_2 : Rule :=
  ⟨"主要农作物", "稻、小麦、玉米、棉花、大豆"⟩
theorem rule_13d312b14424_2 (e : Review) :
    assess check_13d312b14424_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_13d312b14424_2.term = .yes ∧
      ((e.description check_13d312b14424_2.meaning = .yes ∧ e.usage check_13d312b14424_2.term = .no) ∨
       (e.description check_13d312b14424_2.meaning = .no ∧ e.usage check_13d312b14424_2.term = .yes)) :=
  conflict_iff check_13d312b14424_2 e
example : tests check_13d312b14424_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第六十一条（节选）　本条例所称的“生产经营单位的主要负责人”是指法定代表人、实际控制人以及对本单位生产经营负有最高管理权限的其他人员。
本法规术语与完整定义的双向比对
-/
def check_685a58746ce8_61 : Rule :=
  ⟨"“生产经营单位的主要负责人”", "法定代表人、实际控制人以及对本单位生产经营负有最高管理权限的其他人员"⟩
theorem rule_685a58746ce8_61 (e : Review) :
    assess check_685a58746ce8_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_685a58746ce8_61.term = .yes ∧
      ((e.description check_685a58746ce8_61.meaning = .yes ∧ e.usage check_685a58746ce8_61.term = .no) ∨
       (e.description check_685a58746ce8_61.meaning = .no ∧ e.usage check_685a58746ce8_61.term = .yes)) :=
  conflict_iff check_685a58746ce8_61 e
example : tests check_685a58746ce8_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
