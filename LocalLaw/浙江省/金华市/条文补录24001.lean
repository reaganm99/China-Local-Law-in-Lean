import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第四十一条（节选）　（一）城市绿地，是指城市规划区内以自然植被和人工植被为主要存在形态的城市用地，包括公园绿地、防护绿地、广场用地、附属绿地和区域绿地。
地方文件明列术语与完整释义
-/
def check_76c62f684cd1_41 : Rule :=
  ⟨"城市绿地", "城市规划区内以自然植被和人工植被为主要存在形态的城市用地，包括公园绿地、防护绿地、广场用地、附属绿地和区域绿地"⟩
theorem rule_76c62f684cd1_41 (e : Review) :
    assess check_76c62f684cd1_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_76c62f684cd1_41.term = .yes ∧
      ((e.description check_76c62f684cd1_41.meaning = .yes ∧ e.usage check_76c62f684cd1_41.term = .no) ∨
       (e.description check_76c62f684cd1_41.meaning = .no ∧ e.usage check_76c62f684cd1_41.term = .yes)) :=
  conflict_iff check_76c62f684cd1_41 e
example : tests check_76c62f684cd1_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
