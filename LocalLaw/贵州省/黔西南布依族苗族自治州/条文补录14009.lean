import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黔西南布依族苗族自治州万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06648e098173a
原文节选
第二条（节选）　本条例所称万峰湖是指黔西南州行政区范围内万峰湖湖泊和干流、支流及其沿岸保护的区域。
本法规术语与完整定义的双向比对
-/
def check_aa39033faa96_2 : Rule :=
  ⟨"万峰湖", "黔西南州行政区范围内万峰湖湖泊和干流、支流及其沿岸保护的区域"⟩
theorem rule_aa39033faa96_2 (e : Review) :
    assess check_aa39033faa96_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_aa39033faa96_2.term = .yes ∧
      ((e.description check_aa39033faa96_2.meaning = .yes ∧ e.usage check_aa39033faa96_2.term = .no) ∨
       (e.description check_aa39033faa96_2.meaning = .no ∧ e.usage check_aa39033faa96_2.term = .yes)) :=
  conflict_iff check_aa39033faa96_2 e
example : tests check_aa39033faa96_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《黔西南布依族苗族自治州农民工人身损害救助服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf345a8a13f0
原文节选
第二条（节选）　本条例所称农民工人身损害救助服务，是指农民工在提供劳动或者劳务过程中遭受人身损害的，自治州各级人民政府及有关部门、单位依法为其维护合法权益提供的服务，以及对其造成生活困难或者陷入其他困境时提供的救助。
本法规术语与完整定义的双向比对
-/
def check_f4e25d1c64d6_2 : Rule :=
  ⟨"农民工人身损害救助服务", "农民工在提供劳动或者劳务过程中遭受人身损害的，自治州各级人民政府及有关部门、单位依法为其维护合法权益提供的服务，以及对其造成生活困难或者陷入其他困境时提供的救助"⟩
theorem rule_f4e25d1c64d6_2 (e : Review) :
    assess check_f4e25d1c64d6_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f4e25d1c64d6_2.term = .yes ∧
      ((e.description check_f4e25d1c64d6_2.meaning = .yes ∧ e.usage check_f4e25d1c64d6_2.term = .no) ∨
       (e.description check_f4e25d1c64d6_2.meaning = .no ∧ e.usage check_f4e25d1c64d6_2.term = .yes)) :=
  conflict_iff check_f4e25d1c64d6_2 e
example : tests check_f4e25d1c64d6_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
