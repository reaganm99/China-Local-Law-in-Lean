import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第三十九条（节选）　茶叶生产经营主体，是指从事茶叶生产经营的个体种植户、家庭农场、农民专业合作社、农业社会化服务组织和企业等。
条内完整释义与用语一致性
-/
def check_11821b26a3c3_39 : Rule :=
  ⟨"茶叶生产经营主体", "从事茶叶生产经营的个体种植户、家庭农场、农民专业合作社、农业社会化服务组织和企业等"⟩
theorem rule_11821b26a3c3_39 (e : Review) :
    assess check_11821b26a3c3_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_11821b26a3c3_39.term = .yes ∧
      ((e.description check_11821b26a3c3_39.meaning = .yes ∧ e.usage check_11821b26a3c3_39.term = .no) ∨
       (e.description check_11821b26a3c3_39.meaning = .no ∧ e.usage check_11821b26a3c3_39.term = .yes)) :=
  conflict_iff check_11821b26a3c3_39 e
example : tests check_11821b26a3c3_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
