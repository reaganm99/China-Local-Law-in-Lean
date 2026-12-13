import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三条（节选）　本条例所称的博尔塔拉河流域（以下简称博河流域），是指在博尔塔拉蒙古自治州行政区域内，发源于阿拉套山和别珍套山汇合处的洪林达坂，流入艾比湖的博尔塔拉河干流和注入博尔塔拉河干流的鄂托克赛尔河、大库斯台河、阿尔夏提河、哈日图热格河、保尔德河、大河沿子河等支流的集水区。
地方用语在完整释义下的个案归类
-/
def check_eb6ce32262eb_3 : Rule :=
  ⟨"博尔塔拉河流域（以下简称博河流域）", "在博尔塔拉蒙古自治州行政区域内，发源于阿拉套山和别珍套山汇合处的洪林达坂，流入艾比湖的博尔塔拉河干流和注入博尔塔拉河干流的鄂托克赛尔河、大库斯台河、阿尔夏提河、哈日图热格河、保尔德河、大河沿子河等支流的集水区"⟩
theorem rule_eb6ce32262eb_3 (e : Review) :
    assess check_eb6ce32262eb_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_eb6ce32262eb_3.term = .yes ∧
      ((e.description check_eb6ce32262eb_3.meaning = .yes ∧ e.usage check_eb6ce32262eb_3.term = .no) ∨
       (e.description check_eb6ce32262eb_3.meaning = .no ∧ e.usage check_eb6ce32262eb_3.term = .yes)) :=
  conflict_iff check_eb6ce32262eb_3 e
example : tests check_eb6ce32262eb_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《博尔塔拉蒙古自治州康养旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480
原文节选
第三条（节选）　本条例所称康养旅游是指充分利用自然生态、人文景观及中医药文化、医疗科技等康养资源，推进相关产业深度融合的新型文旅发展模式。
地方用语在完整释义下的个案归类
-/
def check_326fc78b2464_3 : Rule :=
  ⟨"康养旅游", "充分利用自然生态、人文景观及中医药文化、医疗科技等康养资源，推进相关产业深度融合的新型文旅发展模式"⟩
theorem rule_326fc78b2464_3 (e : Review) :
    assess check_326fc78b2464_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_326fc78b2464_3.term = .yes ∧
      ((e.description check_326fc78b2464_3.meaning = .yes ∧ e.usage check_326fc78b2464_3.term = .no) ∨
       (e.description check_326fc78b2464_3.meaning = .no ∧ e.usage check_326fc78b2464_3.term = .yes)) :=
  conflict_iff check_326fc78b2464_3 e
example : tests check_326fc78b2464_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
