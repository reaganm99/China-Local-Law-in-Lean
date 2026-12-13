import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四十四条（节选）　本条例所称精河枸杞生产经营主体，是指从事精河枸杞种植、加工、经营以及相关服务的组织和个人，包括农户、农民专业合作社、农业社会化服务组织、企业等。
本法规术语与完整定义的双向比对
-/
def check_f9c3cbbd5bd4_44 : Rule :=
  ⟨"精河枸杞生产经营主体", "从事精河枸杞种植、加工、经营以及相关服务的组织和个人，包括农户、农民专业合作社、农业社会化服务组织、企业等"⟩
theorem rule_f9c3cbbd5bd4_44 (e : Review) :
    assess check_f9c3cbbd5bd4_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f9c3cbbd5bd4_44.term = .yes ∧
      ((e.description check_f9c3cbbd5bd4_44.meaning = .yes ∧ e.usage check_f9c3cbbd5bd4_44.term = .no) ∨
       (e.description check_f9c3cbbd5bd4_44.meaning = .no ∧ e.usage check_f9c3cbbd5bd4_44.term = .yes)) :=
  conflict_iff check_f9c3cbbd5bd4_44 e
example : tests check_f9c3cbbd5bd4_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州精河枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6
原文节选
第四十五条（节选）　本条例所称精河枸杞，是指在新疆维吾尔自治区精河县行政区域内种植，包括托里镇、大河沿子镇、八家户农场、阿合其农场、茫丁乡、托托镇六个乡镇的五十六个中心村种植的枸杞。
本法规术语与完整定义的双向比对
-/
def check_f9c3cbbd5bd4_45 : Rule :=
  ⟨"精河枸杞", "在新疆维吾尔自治区精河县行政区域内种植，包括托里镇、大河沿子镇、八家户农场、阿合其农场、茫丁乡、托托镇六个乡镇的五十六个中心村种植的枸杞"⟩
theorem rule_f9c3cbbd5bd4_45 (e : Review) :
    assess check_f9c3cbbd5bd4_45 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f9c3cbbd5bd4_45.term = .yes ∧
      ((e.description check_f9c3cbbd5bd4_45.meaning = .yes ∧ e.usage check_f9c3cbbd5bd4_45.term = .no) ∨
       (e.description check_f9c3cbbd5bd4_45.meaning = .no ∧ e.usage check_f9c3cbbd5bd4_45.term = .yes)) :=
  conflict_iff check_f9c3cbbd5bd4_45 e
example : tests check_f9c3cbbd5bd4_45 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
