import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三条（节选）　本规定所称法规，是指代表大会和常务委员会制定，报经省人民代表大会常务委员会（以下简称省人大常委会）批准，在本行政区域内实施的具有法律效力的规范性文件。
地方用语在完整释义下的个案归类
-/
def check_820c4fada633_3 : Rule :=
  ⟨"法规", "代表大会和常务委员会制定，报经省人民代表大会常务委员会（以下简称省人大常委会）批准，在本行政区域内实施的具有法律效力的规范性文件"⟩
theorem rule_820c4fada633_3 (e : Review) :
    assess check_820c4fada633_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_820c4fada633_3.term = .yes ∧
      ((e.description check_820c4fada633_3.meaning = .yes ∧ e.usage check_820c4fada633_3.term = .no) ∨
       (e.description check_820c4fada633_3.meaning = .no ∧ e.usage check_820c4fada633_3.term = .yes)) :=
  conflict_iff check_820c4fada633_3 e
example : tests check_820c4fada633_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
