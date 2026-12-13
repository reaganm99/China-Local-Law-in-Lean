import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第六十二条（节选）　（二）可回收物，是指适宜回收和资源利用的生活垃圾，包括废旧电器电子产品、废纸、废塑料、废金属、废包装物、废旧纺织物、废玻璃等；
地方文件明列术语与完整释义
-/
def check_9e42d22ba14c_62 : Rule :=
  ⟨"可回收物", "适宜回收和资源利用的生活垃圾，包括废旧电器电子产品、废纸、废塑料、废金属、废包装物、废旧纺织物、废玻璃等"⟩
theorem rule_9e42d22ba14c_62 (e : Review) :
    assess check_9e42d22ba14c_62 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9e42d22ba14c_62.term = .yes ∧
      ((e.description check_9e42d22ba14c_62.meaning = .yes ∧ e.usage check_9e42d22ba14c_62.term = .no) ∨
       (e.description check_9e42d22ba14c_62.meaning = .no ∧ e.usage check_9e42d22ba14c_62.term = .yes)) :=
  conflict_iff check_9e42d22ba14c_62 e
example : tests check_9e42d22ba14c_62 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
