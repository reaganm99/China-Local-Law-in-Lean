import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第三十八条（节选）　本条例中浙西南科创中心是指在本市行政区域内，通过集聚集约布局创新资源，实施创新主体培育、创新平台打造、创新服务生态、绿色科技金融、创新人才引育、创新成果惠民等工程，所形成的“人才集聚、科研活跃、产业兴旺、绿色发展”的创新高地。
条内完整释义与用语一致性
-/
def check_c473d4a755b9_38 : Rule :=
  ⟨"本条例中浙西南科创中心", "在本市行政区域内，通过集聚集约布局创新资源，实施创新主体培育、创新平台打造、创新服务生态、绿色科技金融、创新人才引育、创新成果惠民等工程，所形成的“人才集聚、科研活跃、产业兴旺、绿色发展”的创新高地"⟩
theorem rule_c473d4a755b9_38 (e : Review) :
    assess check_c473d4a755b9_38 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c473d4a755b9_38.term = .yes ∧
      ((e.description check_c473d4a755b9_38.meaning = .yes ∧ e.usage check_c473d4a755b9_38.term = .no) ∨
       (e.description check_c473d4a755b9_38.meaning = .no ∧ e.usage check_c473d4a755b9_38.term = .yes)) :=
  conflict_iff check_c473d4a755b9_38 e
example : tests check_c473d4a755b9_38 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
