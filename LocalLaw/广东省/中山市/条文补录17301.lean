import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第四十六条（节选）　本条例所称供水设施，是指用于生产、输送、供应、计量供水和保障供水正常运行的各种建（构）筑物、设备和设施，包括公共供水设施、自建供水设施、用户共用用水设施。
地方用语在完整释义下的个案归类
-/
def check_16538e860a12_46 : Rule :=
  ⟨"供水设施", "用于生产、输送、供应、计量供水和保障供水正常运行的各种建（构）筑物、设备和设施，包括公共供水设施、自建供水设施、用户共用用水设施"⟩
theorem rule_16538e860a12_46 (e : Review) :
    assess check_16538e860a12_46 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16538e860a12_46.term = .yes ∧
      ((e.description check_16538e860a12_46.meaning = .yes ∧ e.usage check_16538e860a12_46.term = .no) ∨
       (e.description check_16538e860a12_46.meaning = .no ∧ e.usage check_16538e860a12_46.term = .yes)) :=
  conflict_iff check_16538e860a12_46 e
example : tests check_16538e860a12_46 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
