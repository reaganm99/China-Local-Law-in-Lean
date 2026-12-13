import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十六条（节选）　本条例所称分散式饮用水水源，是指供水人口在一千人以下的饮用水水源。
本法规术语与完整定义的双向比对
-/
def check_6b618fdf92f3_16 : Rule :=
  ⟨"分散式饮用水水源", "供水人口在一千人以下的饮用水水源"⟩
theorem rule_6b618fdf92f3_16 (e : Review) :
    assess check_6b618fdf92f3_16 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6b618fdf92f3_16.term = .yes ∧
      ((e.description check_6b618fdf92f3_16.meaning = .yes ∧ e.usage check_6b618fdf92f3_16.term = .no) ∨
       (e.description check_6b618fdf92f3_16.meaning = .no ∧ e.usage check_6b618fdf92f3_16.term = .yes)) :=
  conflict_iff check_6b618fdf92f3_16 e
example : tests check_6b618fdf92f3_16 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第四十六条（节选）　本条例所称市辖区，是指涪城区、游仙区、安州区。
本法规术语与完整定义的双向比对
-/
def check_08d775fd3901_46 : Rule :=
  ⟨"市辖区", "涪城区、游仙区、安州区"⟩
theorem rule_08d775fd3901_46 (e : Review) :
    assess check_08d775fd3901_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_08d775fd3901_46.term = .yes ∧
      ((e.description check_08d775fd3901_46.meaning = .yes ∧ e.usage check_08d775fd3901_46.term = .no) ∨
       (e.description check_08d775fd3901_46.meaning = .no ∧ e.usage check_08d775fd3901_46.term = .yes)) :=
  conflict_iff check_08d775fd3901_46 e
example : tests check_08d775fd3901_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
