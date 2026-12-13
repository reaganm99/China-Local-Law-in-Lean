import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第三条（节选）　本条例所称扬尘污染主要是指施工扬尘污染、道路扬尘污染、堆场扬尘污染、工矿企业扬尘污染、土壤扬尘污染等扬尘污染。
本法规术语与完整定义的双向比对
-/
def check_8ae9c336785c_3 : Rule :=
  ⟨"扬尘污染主要", "施工扬尘污染、道路扬尘污染、堆场扬尘污染、工矿企业扬尘污染、土壤扬尘污染等扬尘污染"⟩
theorem rule_8ae9c336785c_3 (e : Review) :
    assess check_8ae9c336785c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_8ae9c336785c_3.term = .yes ∧
      ((e.description check_8ae9c336785c_3.meaning = .yes ∧ e.usage check_8ae9c336785c_3.term = .no) ∨
       (e.description check_8ae9c336785c_3.meaning = .no ∧ e.usage check_8ae9c336785c_3.term = .yes)) :=
  conflict_iff check_8ae9c336785c_3 e
example : tests check_8ae9c336785c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《晋中市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
原文节选
第三条（节选）　本条例所称电动自行车，是指以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能，符合强制性国家标准的两轮自行车。
本法规术语与完整定义的双向比对
-/
def check_3bd5ade0056f_3 : Rule :=
  ⟨"电动自行车", "以车载蓄电池作为辅助能源，具有脚踏骑行能力，能实现电助动、电驱动功能，符合强制性国家标准的两轮自行车"⟩
theorem rule_3bd5ade0056f_3 (e : Review) :
    assess check_3bd5ade0056f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3bd5ade0056f_3.term = .yes ∧
      ((e.description check_3bd5ade0056f_3.meaning = .yes ∧ e.usage check_3bd5ade0056f_3.term = .no) ∨
       (e.description check_3bd5ade0056f_3.meaning = .no ∧ e.usage check_3bd5ade0056f_3.term = .yes)) :=
  conflict_iff check_3bd5ade0056f_3 e
example : tests check_3bd5ade0056f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
