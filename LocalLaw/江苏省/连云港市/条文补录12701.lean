import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第四十三条（节选）　本条例所称生活垃圾分类设施是指满足垃圾分类的生活垃圾投放、收集、转运、处理设施，包括分类垃圾桶、生活垃圾收集站点、收集亭、垃圾房、场地等设施。
本法规术语与完整定义的双向比对
-/
def check_27144837d422_43 : Rule :=
  ⟨"生活垃圾分类设施", "满足垃圾分类的生活垃圾投放、收集、转运、处理设施，包括分类垃圾桶、生活垃圾收集站点、收集亭、垃圾房、场地等设施"⟩
theorem rule_27144837d422_43 (e : Review) :
    assess check_27144837d422_43 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_27144837d422_43.term = .yes ∧
      ((e.description check_27144837d422_43.meaning = .yes ∧ e.usage check_27144837d422_43.term = .no) ∨
       (e.description check_27144837d422_43.meaning = .no ∧ e.usage check_27144837d422_43.term = .yes)) :=
  conflict_iff check_27144837d422_43 e
example : tests check_27144837d422_43 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第四十二条（节选）　本条例所称石化产业基地拓展区，是指江苏连云港化工产业园区、灌云县临港产业区化工产业园，具体范围以《连云港石化产业基地总体发展规划》为准。
本法规术语与完整定义的双向比对
-/
def check_b1fcfe8310a3_42 : Rule :=
  ⟨"石化产业基地拓展区", "江苏连云港化工产业园区、灌云县临港产业区化工产业园，具体范围以《连云港石化产业基地总体发展规划》为准"⟩
theorem rule_b1fcfe8310a3_42 (e : Review) :
    assess check_b1fcfe8310a3_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b1fcfe8310a3_42.term = .yes ∧
      ((e.description check_b1fcfe8310a3_42.meaning = .yes ∧ e.usage check_b1fcfe8310a3_42.term = .no) ∨
       (e.description check_b1fcfe8310a3_42.meaning = .no ∧ e.usage check_b1fcfe8310a3_42.term = .yes)) :=
  conflict_iff check_b1fcfe8310a3_42 e
example : tests check_b1fcfe8310a3_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
