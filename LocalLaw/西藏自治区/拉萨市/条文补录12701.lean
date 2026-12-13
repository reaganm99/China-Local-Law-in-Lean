import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二条（节选）　本条例所称水利工程，是指河道、堤防、水库（塘）、水电站、抽水站、沟渠、灌区等各类自然或者人工的水利工程及其设施。
本法规术语与完整定义的双向比对
-/
def check_f6f1d07f3e52_2 : Rule :=
  ⟨"水利工程", "河道、堤防、水库（塘）、水电站、抽水站、沟渠、灌区等各类自然或者人工的水利工程及其设施"⟩
theorem rule_f6f1d07f3e52_2 (e : Review) :
    assess check_f6f1d07f3e52_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f6f1d07f3e52_2.term = .yes ∧
      ((e.description check_f6f1d07f3e52_2.meaning = .yes ∧ e.usage check_f6f1d07f3e52_2.term = .no) ∨
       (e.description check_f6f1d07f3e52_2.meaning = .no ∧ e.usage check_f6f1d07f3e52_2.term = .yes)) :=
  conflict_iff check_f6f1d07f3e52_2 e
example : tests check_f6f1d07f3e52_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第二条（节选）　本条例所称老城区是指拉萨市市区林廓东路以西、江苏路以北、朵森格路以东、林廓北路以南，总面积1.33平方公里。
本法规术语与完整定义的双向比对
-/
def check_f03be32c6508_2 : Rule :=
  ⟨"老城区", "拉萨市市区林廓东路以西、江苏路以北、朵森格路以东、林廓北路以南，总面积1.33平方公里"⟩
theorem rule_f03be32c6508_2 (e : Review) :
    assess check_f03be32c6508_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f03be32c6508_2.term = .yes ∧
      ((e.description check_f03be32c6508_2.meaning = .yes ∧ e.usage check_f03be32c6508_2.term = .no) ∨
       (e.description check_f03be32c6508_2.meaning = .no ∧ e.usage check_f03be32c6508_2.term = .yes)) :=
  conflict_iff check_f03be32c6508_2 e
example : tests check_f03be32c6508_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
