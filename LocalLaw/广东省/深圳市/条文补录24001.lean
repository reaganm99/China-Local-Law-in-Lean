import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第七十四条（节选）　（二）家庭厨余垃圾，是指居民家庭日常生活产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾。
地方文件明列术语与完整释义
-/
def check_c9757f2a337c_74 : Rule :=
  ⟨"家庭厨余垃圾", "居民家庭日常生活产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾"⟩
theorem rule_c9757f2a337c_74 (e : Review) :
    assess check_c9757f2a337c_74 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c9757f2a337c_74.term = .yes ∧
      ((e.description check_c9757f2a337c_74.meaning = .yes ∧ e.usage check_c9757f2a337c_74.term = .no) ∨
       (e.description check_c9757f2a337c_74.meaning = .no ∧ e.usage check_c9757f2a337c_74.term = .yes)) :=
  conflict_iff check_c9757f2a337c_74 e
example : tests check_c9757f2a337c_74 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
