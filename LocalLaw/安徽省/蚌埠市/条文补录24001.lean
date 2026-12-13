import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第四十五条（节选）　（一）可回收物，是指适宜回收和资源利用的生活垃圾。
地方文件明列术语与完整释义
-/
def check_d3ef94b8b963_45 : Rule :=
  ⟨"可回收物", "适宜回收和资源利用的生活垃圾"⟩
theorem rule_d3ef94b8b963_45 (e : Review) :
    assess check_d3ef94b8b963_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d3ef94b8b963_45.term = .yes ∧
      ((e.description check_d3ef94b8b963_45.meaning = .yes ∧ e.usage check_d3ef94b8b963_45.term = .no) ∨
       (e.description check_d3ef94b8b963_45.meaning = .no ∧ e.usage check_d3ef94b8b963_45.term = .yes)) :=
  conflict_iff check_d3ef94b8b963_45 e
example : tests check_d3ef94b8b963_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
