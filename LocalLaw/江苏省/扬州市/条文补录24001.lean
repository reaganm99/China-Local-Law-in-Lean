import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第三十条（节选）　（二）畜禽养殖废弃物，是指畜禽养殖过程中产生的废弃物，包括粪、尿、垫料、冲洗水和饲料残渣等。
地方文件明列术语与完整释义
-/
def check_71acaa7a4db3_30 : Rule :=
  ⟨"畜禽养殖废弃物", "畜禽养殖过程中产生的废弃物，包括粪、尿、垫料、冲洗水和饲料残渣等"⟩
theorem rule_71acaa7a4db3_30 (e : Review) :
    assess check_71acaa7a4db3_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_71acaa7a4db3_30.term = .yes ∧
      ((e.description check_71acaa7a4db3_30.meaning = .yes ∧ e.usage check_71acaa7a4db3_30.term = .no) ∨
       (e.description check_71acaa7a4db3_30.meaning = .no ∧ e.usage check_71acaa7a4db3_30.term = .yes)) :=
  conflict_iff check_71acaa7a4db3_30 e
example : tests check_71acaa7a4db3_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
