import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第四十二条（节选）　自建设施供水，是指城市用水单位利用自行建设的供水管道及其附属设施主要向本单位提供用水。
条内完整释义与用语一致性
-/
def check_5dca7e863091_42 : Rule :=
  ⟨"自建设施供水", "城市用水单位利用自行建设的供水管道及其附属设施主要向本单位提供用水"⟩
theorem rule_5dca7e863091_42 (e : Review) :
    assess check_5dca7e863091_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5dca7e863091_42.term = .yes ∧
      ((e.description check_5dca7e863091_42.meaning = .yes ∧ e.usage check_5dca7e863091_42.term = .no) ∨
       (e.description check_5dca7e863091_42.meaning = .no ∧ e.usage check_5dca7e863091_42.term = .yes)) :=
  conflict_iff check_5dca7e863091_42 e
example : tests check_5dca7e863091_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第十四条（节选）　业主是指房屋的所有权人。
条内完整释义与用语一致性
-/
def check_6ce3c5d2fad8_14 : Rule :=
  ⟨"业主", "房屋的所有权人"⟩
theorem rule_6ce3c5d2fad8_14 (e : Review) :
    assess check_6ce3c5d2fad8_14 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6ce3c5d2fad8_14.term = .yes ∧
      ((e.description check_6ce3c5d2fad8_14.meaning = .yes ∧ e.usage check_6ce3c5d2fad8_14.term = .no) ∨
       (e.description check_6ce3c5d2fad8_14.meaning = .no ∧ e.usage check_6ce3c5d2fad8_14.term = .yes)) :=
  conflict_iff check_6ce3c5d2fad8_14 e
example : tests check_6ce3c5d2fad8_14 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
