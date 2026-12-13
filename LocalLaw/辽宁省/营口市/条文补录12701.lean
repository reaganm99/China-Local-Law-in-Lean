import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《营口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc
原文节选
第三条（节选）　本条例所称物业，是指已经建成并投入使用的各类建筑物及其附属设施、设备和场地。
本法规术语与完整定义的双向比对
-/
def check_c3e7ee6c0924_3 : Rule :=
  ⟨"物业", "已经建成并投入使用的各类建筑物及其附属设施、设备和场地"⟩
theorem rule_c3e7ee6c0924_3 (e : Review) :
    assess check_c3e7ee6c0924_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c3e7ee6c0924_3.term = .yes ∧
      ((e.description check_c3e7ee6c0924_3.meaning = .yes ∧ e.usage check_c3e7ee6c0924_3.term = .no) ∨
       (e.description check_c3e7ee6c0924_3.meaning = .no ∧ e.usage check_c3e7ee6c0924_3.term = .yes)) :=
  conflict_iff check_c3e7ee6c0924_3 e
example : tests check_c3e7ee6c0924_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第三条（节选）　本条例所称饮用水水源保护区，是指市和县（市）区人民政府为了保护饮用水水源，保证水源地环境质量，根据法律、法规和国家有关规定，经批准划定并加以特殊保护的一定面积的水域和陆域。
本法规术语与完整定义的双向比对
-/
def check_eb769f1df913_3 : Rule :=
  ⟨"饮用水水源保护区", "市和县（市）区人民政府为了保护饮用水水源，保证水源地环境质量，根据法律、法规和国家有关规定，经批准划定并加以特殊保护的一定面积的水域和陆域"⟩
theorem rule_eb769f1df913_3 (e : Review) :
    assess check_eb769f1df913_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb769f1df913_3.term = .yes ∧
      ((e.description check_eb769f1df913_3.meaning = .yes ∧ e.usage check_eb769f1df913_3.term = .no) ∨
       (e.description check_eb769f1df913_3.meaning = .no ∧ e.usage check_eb769f1df913_3.term = .yes)) :=
  conflict_iff check_eb769f1df913_3 e
example : tests check_eb769f1df913_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
