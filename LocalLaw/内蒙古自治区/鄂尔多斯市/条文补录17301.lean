import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第四十条（节选）　本条例所称城市园林绿化，是指在建设用地上植树、种草、栽花、育苗以及兴建和管理保护园林绿地的活动。
地方用语在完整释义下的个案归类
-/
def check_0e45be31b32d_40 : Rule :=
  ⟨"城市园林绿化", "在建设用地上植树、种草、栽花、育苗以及兴建和管理保护园林绿地的活动"⟩
theorem rule_0e45be31b32d_40 (e : Review) :
    assess check_0e45be31b32d_40 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0e45be31b32d_40.term = .yes ∧
      ((e.description check_0e45be31b32d_40.meaning = .yes ∧ e.usage check_0e45be31b32d_40.term = .no) ∨
       (e.description check_0e45be31b32d_40.meaning = .no ∧ e.usage check_0e45be31b32d_40.term = .yes)) :=
  conflict_iff check_0e45be31b32d_40 e
example : tests check_0e45be31b32d_40 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
