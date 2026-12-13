import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第二条（节选）　本条例所称沙苑，是指地处渭南市大荔县辖区内，介于渭河、洛河之间的沙土地，范围涉及韦林镇、苏村镇、官池镇、朝邑镇、羌白镇和下寨镇。
本法规术语与完整定义的双向比对
-/
def check_00025105e10a_2 : Rule :=
  ⟨"沙苑", "地处渭南市大荔县辖区内，介于渭河、洛河之间的沙土地，范围涉及韦林镇、苏村镇、官池镇、朝邑镇、羌白镇和下寨镇"⟩
theorem rule_00025105e10a_2 (e : Review) :
    assess check_00025105e10a_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_00025105e10a_2.term = .yes ∧
      ((e.description check_00025105e10a_2.meaning = .yes ∧ e.usage check_00025105e10a_2.term = .no) ∨
       (e.description check_00025105e10a_2.meaning = .no ∧ e.usage check_00025105e10a_2.term = .yes)) :=
  conflict_iff check_00025105e10a_2 e
example : tests check_00025105e10a_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
