import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第四十一条（节选）　（二）家庭厨余垃圾，是指居民家庭日常生活产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾。
地方文件明列术语与完整释义
-/
def check_9ddc0d9a03f8_41 : Rule :=
  ⟨"家庭厨余垃圾", "居民家庭日常生活产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾"⟩
theorem rule_9ddc0d9a03f8_41 (e : Review) :
    assess check_9ddc0d9a03f8_41 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9ddc0d9a03f8_41.term = .yes ∧
      ((e.description check_9ddc0d9a03f8_41.meaning = .yes ∧ e.usage check_9ddc0d9a03f8_41.term = .no) ∨
       (e.description check_9ddc0d9a03f8_41.meaning = .no ∧ e.usage check_9ddc0d9a03f8_41.term = .yes)) :=
  conflict_iff check_9ddc0d9a03f8_41 e
example : tests check_9ddc0d9a03f8_41 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
