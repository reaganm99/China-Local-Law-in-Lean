import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二条（节选）　本办法所称燃气是指液化石油气(以下简称液化气)、天然气及其他用作燃料的气体。
地方用语在完整释义下的个案归类
-/
def check_101afdfa5aa6_2 : Rule :=
  ⟨"燃气", "液化石油气(以下简称液化气)、天然气及其他用作燃料的气体"⟩
theorem rule_101afdfa5aa6_2 (e : Review) :
    assess check_101afdfa5aa6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_101afdfa5aa6_2.term = .yes ∧
      ((e.description check_101afdfa5aa6_2.meaning = .yes ∧ e.usage check_101afdfa5aa6_2.term = .no) ∨
       (e.description check_101afdfa5aa6_2.meaning = .no ∧ e.usage check_101afdfa5aa6_2.term = .yes)) :=
  conflict_iff check_101afdfa5aa6_2 e
example : tests check_101afdfa5aa6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
