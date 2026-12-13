import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第六十一条（节选）　本条例所称供热设施，是指入户阀门（含）以外的用于供热的各种设施设备，包括供热管网、换热站、泵站、阀门室（井）、计量器具及附件等。
本法规术语与完整定义的双向比对
-/
def check_43aa2e61ea56_61 : Rule :=
  ⟨"供热设施", "入户阀门（含）以外的用于供热的各种设施设备，包括供热管网、换热站、泵站、阀门室（井）、计量器具及附件等"⟩
theorem rule_43aa2e61ea56_61 (e : Review) :
    assess check_43aa2e61ea56_61 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_43aa2e61ea56_61.term = .yes ∧
      ((e.description check_43aa2e61ea56_61.meaning = .yes ∧ e.usage check_43aa2e61ea56_61.term = .no) ∨
       (e.description check_43aa2e61ea56_61.meaning = .no ∧ e.usage check_43aa2e61ea56_61.term = .yes)) :=
  conflict_iff check_43aa2e61ea56_61 e
example : tests check_43aa2e61ea56_61 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第七条（节选）　本条例所称吨半粮是指同一地块周年粮食亩产达到1500公斤以上。
本法规术语与完整定义的双向比对
-/
def check_26e356267ebd_7 : Rule :=
  ⟨"吨半粮", "同一地块周年粮食亩产达到1500公斤以上"⟩
theorem rule_26e356267ebd_7 (e : Review) :
    assess check_26e356267ebd_7 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_26e356267ebd_7.term = .yes ∧
      ((e.description check_26e356267ebd_7.meaning = .yes ∧ e.usage check_26e356267ebd_7.term = .no) ∨
       (e.description check_26e356267ebd_7.meaning = .no ∧ e.usage check_26e356267ebd_7.term = .yes)) :=
  conflict_iff check_26e356267ebd_7 e
example : tests check_26e356267ebd_7 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
