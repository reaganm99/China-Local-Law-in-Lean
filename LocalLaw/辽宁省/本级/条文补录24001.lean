import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第四十一条（节选）　（三）主要农作物是指稻、小麦、玉米、棉花、大豆。
地方文件明列术语与完整释义
-/
def check_84f422e01734_41 : Rule :=
  ⟨"主要农作物", "稻、小麦、玉米、棉花、大豆"⟩
theorem rule_84f422e01734_41 (e : Review) :
    assess check_84f422e01734_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_84f422e01734_41.term = .yes ∧
      ((e.description check_84f422e01734_41.meaning = .yes ∧ e.usage check_84f422e01734_41.term = .no) ∨
       (e.description check_84f422e01734_41.meaning = .no ∧ e.usage check_84f422e01734_41.term = .yes)) :=
  conflict_iff check_84f422e01734_41 e
example : tests check_84f422e01734_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
