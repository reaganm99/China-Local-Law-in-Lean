import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
原文节选
第二条（节选）　本条例所称电力设施，是指本市行政区域内已建和在建的发电设施、变电设施、电力线路设施以及其他电力设施（包括电力调度设施、电动汽车充电设施和电力交易设施等）。
本法规术语与完整定义的双向比对
-/
def check_c52397c7c526_2 : Rule :=
  ⟨"电力设施", "本市行政区域内已建和在建的发电设施、变电设施、电力线路设施以及其他电力设施（包括电力调度设施、电动汽车充电设施和电力交易设施等）"⟩
theorem rule_c52397c7c526_2 (e : Review) :
    assess check_c52397c7c526_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c52397c7c526_2.term = .yes ∧
      ((e.description check_c52397c7c526_2.meaning = .yes ∧ e.usage check_c52397c7c526_2.term = .no) ∨
       (e.description check_c52397c7c526_2.meaning = .no ∧ e.usage check_c52397c7c526_2.term = .yes)) :=
  conflict_iff check_c52397c7c526_2 e
example : tests check_c52397c7c526_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
原文节选
第三十条（节选）　本条例所称县（区）人民政府，是指长城所在地县（区）人民政府。
本法规术语与完整定义的双向比对
-/
def check_c9e49466a76d_30 : Rule :=
  ⟨"县（区）人民政府", "长城所在地县（区）人民政府"⟩
theorem rule_c9e49466a76d_30 (e : Review) :
    assess check_c9e49466a76d_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c9e49466a76d_30.term = .yes ∧
      ((e.description check_c9e49466a76d_30.meaning = .yes ∧ e.usage check_c9e49466a76d_30.term = .no) ∨
       (e.description check_c9e49466a76d_30.meaning = .no ∧ e.usage check_c9e49466a76d_30.term = .yes)) :=
  conflict_iff check_c9e49466a76d_30 e
example : tests check_c9e49466a76d_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
