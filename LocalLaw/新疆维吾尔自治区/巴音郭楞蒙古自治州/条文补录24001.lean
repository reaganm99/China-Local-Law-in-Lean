import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《巴音郭楞蒙古自治州农田防护林建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5
原文节选
第三条（节选）　本条例所称的农田防护林是指配置在农田四周，以抵御自然灾害，改善农田小气候环境，给农作物的生长和发育创造有利条件，保障农作物稳产高产为主要目的的综合性防护林体系。
地方文件明列术语与完整释义
-/
def check_7174ab8b42b3_3 : Rule :=
  ⟨"农田防护林", "配置在农田四周，以抵御自然灾害，改善农田小气候环境，给农作物的生长和发育创造有利条件，保障农作物稳产高产为主要目的的综合性防护林体系"⟩
theorem rule_7174ab8b42b3_3 (e : Review) :
    assess check_7174ab8b42b3_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7174ab8b42b3_3.term = .yes ∧
      ((e.description check_7174ab8b42b3_3.meaning = .yes ∧ e.usage check_7174ab8b42b3_3.term = .no) ∨
       (e.description check_7174ab8b42b3_3.meaning = .no ∧ e.usage check_7174ab8b42b3_3.term = .yes)) :=
  conflict_iff check_7174ab8b42b3_3 e
example : tests check_7174ab8b42b3_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
