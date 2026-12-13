import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第二十五条（节选）　本条例所称雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式，控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
本法规术语与完整定义的双向比对
-/
def check_0388459e1c40_25 : Rule :=
  ⟨"雨水年径流总量控制率", "通过自然与人工强化的渗透、滞蓄、净化等方式，控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值"⟩
theorem rule_0388459e1c40_25 (e : Review) :
    assess check_0388459e1c40_25 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0388459e1c40_25.term = .yes ∧
      ((e.description check_0388459e1c40_25.meaning = .yes ∧ e.usage check_0388459e1c40_25.term = .no) ∨
       (e.description check_0388459e1c40_25.meaning = .no ∧ e.usage check_0388459e1c40_25.term = .yes)) :=
  conflict_iff check_0388459e1c40_25 e
example : tests check_0388459e1c40_25 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
