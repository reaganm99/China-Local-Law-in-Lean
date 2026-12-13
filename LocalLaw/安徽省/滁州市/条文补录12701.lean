import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第三条（节选）　本条例所称的明中都城和明皇陵遗址，是指位于滁州市凤阳县行政区域内以全国重点文物保护单位明中都皇故城及皇陵石刻为核心的文物遗存、遗址。
本法规术语与完整定义的双向比对
-/
def check_71b5291fa827_3 : Rule :=
  ⟨"明中都城和明皇陵遗址", "位于滁州市凤阳县行政区域内以全国重点文物保护单位明中都皇故城及皇陵石刻为核心的文物遗存、遗址"⟩
theorem rule_71b5291fa827_3 (e : Review) :
    assess check_71b5291fa827_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_71b5291fa827_3.term = .yes ∧
      ((e.description check_71b5291fa827_3.meaning = .yes ∧ e.usage check_71b5291fa827_3.term = .no) ∨
       (e.description check_71b5291fa827_3.meaning = .no ∧ e.usage check_71b5291fa827_3.term = .yes)) :=
  conflict_iff check_71b5291fa827_3 e
example : tests check_71b5291fa827_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指在本市行政区域内世代相传并被公认为文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
本法规术语与完整定义的双向比对
-/
def check_a13211c19c37_3 : Rule :=
  ⟨"非物质文化遗产", "在本市行政区域内世代相传并被公认为文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_a13211c19c37_3 (e : Review) :
    assess check_a13211c19c37_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a13211c19c37_3.term = .yes ∧
      ((e.description check_a13211c19c37_3.meaning = .yes ∧ e.usage check_a13211c19c37_3.term = .no) ∨
       (e.description check_a13211c19c37_3.meaning = .no ∧ e.usage check_a13211c19c37_3.term = .yes)) :=
  conflict_iff check_a13211c19c37_3 e
example : tests check_a13211c19c37_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
