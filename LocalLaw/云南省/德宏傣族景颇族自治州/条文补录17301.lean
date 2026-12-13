import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《德宏傣族景颇族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802760b72372b0
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。
地方用语在完整释义下的个案归类
-/
def check_1e943acc02a0_3 : Rule :=
  ⟨"非物质文化遗产", "各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所"⟩
theorem rule_1e943acc02a0_3 (e : Review) :
    assess check_1e943acc02a0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1e943acc02a0_3.term = .yes ∧
      ((e.description check_1e943acc02a0_3.meaning = .yes ∧ e.usage check_1e943acc02a0_3.term = .no) ∨
       (e.description check_1e943acc02a0_3.meaning = .no ∧ e.usage check_1e943acc02a0_3.term = .yes)) :=
  conflict_iff check_1e943acc02a0_3 e
example : tests check_1e943acc02a0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
