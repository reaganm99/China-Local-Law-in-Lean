import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第五十四条（节选）　本条例所称精神健康促进，是指通过普及精神卫生知识、处置心理问题和干预心理危机等方式，提高公民的心理健康水平。
本法规术语与完整定义的双向比对
-/
def check_20a816d10e6c_54 : Rule :=
  ⟨"精神健康促进", "通过普及精神卫生知识、处置心理问题和干预心理危机等方式，提高公民的心理健康水平"⟩
theorem rule_20a816d10e6c_54 (e : Review) :
    assess check_20a816d10e6c_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_20a816d10e6c_54.term = .yes ∧
      ((e.description check_20a816d10e6c_54.meaning = .yes ∧ e.usage check_20a816d10e6c_54.term = .no) ∨
       (e.description check_20a816d10e6c_54.meaning = .no ∧ e.usage check_20a816d10e6c_54.term = .yes)) :=
  conflict_iff check_20a816d10e6c_54 e
example : tests check_20a816d10e6c_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
