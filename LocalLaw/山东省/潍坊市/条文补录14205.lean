import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第三十八条（节选）　本条例所称12345热线知识库，是指市12345热线工作机构组织建立的，包含与热线事项办理相关的法律法规、政策规定、案例解读、便民信息等数据的信息平台。
本法规术语与完整定义的双向比对
-/
def check_fd39b590c43e_38 : Rule :=
  ⟨"12345热线知识库", "市12345热线工作机构组织建立的，包含与热线事项办理相关的法律法规、政策规定、案例解读、便民信息等数据的信息平台"⟩
theorem rule_fd39b590c43e_38 (e : Review) :
    assess check_fd39b590c43e_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fd39b590c43e_38.term = .yes ∧
      ((e.description check_fd39b590c43e_38.meaning = .yes ∧ e.usage check_fd39b590c43e_38.term = .no) ∨
       (e.description check_fd39b590c43e_38.meaning = .no ∧ e.usage check_fd39b590c43e_38.term = .yes)) :=
  conflict_iff check_fd39b590c43e_38 e
example : tests check_fd39b590c43e_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
