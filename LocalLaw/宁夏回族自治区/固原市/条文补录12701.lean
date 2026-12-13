import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第三条（节选）　本条例所称固原古城遗址是指位于固原市原州区以明清时代形成的“回”字形双重城墙遗迹遗址为主体的不可移动文物，包括古城墙（墙体、城门、马面、附属建筑及其遗迹遗址）、文澜阁、财神楼、城隍庙等文物建筑。
本法规术语与完整定义的双向比对
-/
def check_0f3af937d1a9_3 : Rule :=
  ⟨"固原古城遗址", "位于固原市原州区以明清时代形成的“回”字形双重城墙遗迹遗址为主体的不可移动文物，包括古城墙（墙体、城门、马面、附属建筑及其遗迹遗址）、文澜阁、财神楼、城隍庙等文物建筑"⟩
theorem rule_0f3af937d1a9_3 (e : Review) :
    assess check_0f3af937d1a9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0f3af937d1a9_3.term = .yes ∧
      ((e.description check_0f3af937d1a9_3.meaning = .yes ∧ e.usage check_0f3af937d1a9_3.term = .no) ∨
       (e.description check_0f3af937d1a9_3.meaning = .no ∧ e.usage check_0f3af937d1a9_3.term = .yes)) :=
  conflict_iff check_0f3af937d1a9_3 e
example : tests check_0f3af937d1a9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
