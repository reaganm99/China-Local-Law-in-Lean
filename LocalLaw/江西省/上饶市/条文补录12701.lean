import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第四十一条（节选）　本条例所称历史建筑构件是指木构件、石构件、砖构件、瓷构件、金属构件等，包括天花、藻井、隔扇、门窗、隔断、斗拱、雀替、斜撑、梁柱、门罩、匾额、柱础、吻兽、抱鼓石等。
本法规术语与完整定义的双向比对
-/
def check_1df13cb0f7ea_41 : Rule :=
  ⟨"历史建筑构件", "木构件、石构件、砖构件、瓷构件、金属构件等，包括天花、藻井、隔扇、门窗、隔断、斗拱、雀替、斜撑、梁柱、门罩、匾额、柱础、吻兽、抱鼓石等"⟩
theorem rule_1df13cb0f7ea_41 (e : Review) :
    assess check_1df13cb0f7ea_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1df13cb0f7ea_41.term = .yes ∧
      ((e.description check_1df13cb0f7ea_41.meaning = .yes ∧ e.usage check_1df13cb0f7ea_41.term = .no) ∨
       (e.description check_1df13cb0f7ea_41.meaning = .no ∧ e.usage check_1df13cb0f7ea_41.term = .yes)) :=
  conflict_iff check_1df13cb0f7ea_41 e
example : tests check_1df13cb0f7ea_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
