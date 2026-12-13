import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第四十四条（节选）　本条例所称库尔勒香梨产区，是指库尔勒香梨原产地域范围内的库尔勒市、尉犁县、轮台县和第二师铁门关市29团、30团、31团、33团、34团。
本法规术语与完整定义的双向比对
-/
def check_4649d597b744_44 : Rule :=
  ⟨"库尔勒香梨产区", "库尔勒香梨原产地域范围内的库尔勒市、尉犁县、轮台县和第二师铁门关市29团、30团、31团、33团、34团"⟩
theorem rule_4649d597b744_44 (e : Review) :
    assess check_4649d597b744_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4649d597b744_44.term = .yes ∧
      ((e.description check_4649d597b744_44.meaning = .yes ∧ e.usage check_4649d597b744_44.term = .no) ∨
       (e.description check_4649d597b744_44.meaning = .no ∧ e.usage check_4649d597b744_44.term = .yes)) :=
  conflict_iff check_4649d597b744_44 e
example : tests check_4649d597b744_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
