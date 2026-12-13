import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第三条（节选）　本条例所称古茶树资源，是指自治州行政区域内树龄100年以上的原生地天然生长和栽培型茶树植株本体及根、茎、叶、花、果、种子，或其部分组织，以及相应物种形成的野生茶树群落，具有历史文化内涵和研究利用价值的茶园，古茶树茶籽化石。
地方用语在完整释义下的个案归类
-/
def check_6ef9ae6f3ce0_3 : Rule :=
  ⟨"古茶树资源", "自治州行政区域内树龄100年以上的原生地天然生长和栽培型茶树植株本体及根、茎、叶、花、果、种子，或其部分组织，以及相应物种形成的野生茶树群落，具有历史文化内涵和研究利用价值的茶园，古茶树茶籽化石"⟩
theorem rule_6ef9ae6f3ce0_3 (e : Review) :
    assess check_6ef9ae6f3ce0_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6ef9ae6f3ce0_3.term = .yes ∧
      ((e.description check_6ef9ae6f3ce0_3.meaning = .yes ∧ e.usage check_6ef9ae6f3ce0_3.term = .no) ∨
       (e.description check_6ef9ae6f3ce0_3.meaning = .no ∧ e.usage check_6ef9ae6f3ce0_3.term = .yes)) :=
  conflict_iff check_6ef9ae6f3ce0_3 e
example : tests check_6ef9ae6f3ce0_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
