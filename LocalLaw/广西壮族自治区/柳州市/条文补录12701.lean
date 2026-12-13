import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第五十一条（节选）　本条例所称柳州螺蛳粉原材料，是指用于制作柳州螺蛳粉米粉及配料所需的螺蛳、竹笋、豆角、大米、木耳、辣椒、大豆、花生、香辛料等原料。
本法规术语与完整定义的双向比对
-/
def check_5515cb2c5de3_51 : Rule :=
  ⟨"柳州螺蛳粉原材料", "用于制作柳州螺蛳粉米粉及配料所需的螺蛳、竹笋、豆角、大米、木耳、辣椒、大豆、花生、香辛料等原料"⟩
theorem rule_5515cb2c5de3_51 (e : Review) :
    assess check_5515cb2c5de3_51 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5515cb2c5de3_51.term = .yes ∧
      ((e.description check_5515cb2c5de3_51.meaning = .yes ∧ e.usage check_5515cb2c5de3_51.term = .no) ∨
       (e.description check_5515cb2c5de3_51.meaning = .no ∧ e.usage check_5515cb2c5de3_51.term = .yes)) :=
  conflict_iff check_5515cb2c5de3_51 e
example : tests check_5515cb2c5de3_51 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
