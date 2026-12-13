import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第七十四条（节选）　（三）供水设施，是指用于生产、输送、供应、计量供水和保障供水正常运行的各种建筑物、构筑物、设备和设施，包括公共供水设施和建设项目配建的供水设施；
地方文件明列术语与完整释义
-/
def check_4e2181b9fd90_74 : Rule :=
  ⟨"供水设施", "用于生产、输送、供应、计量供水和保障供水正常运行的各种建筑物、构筑物、设备和设施，包括公共供水设施和建设项目配建的供水设施"⟩
theorem rule_4e2181b9fd90_74 (e : Review) :
    assess check_4e2181b9fd90_74 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4e2181b9fd90_74.term = .yes ∧
      ((e.description check_4e2181b9fd90_74.meaning = .yes ∧ e.usage check_4e2181b9fd90_74.term = .no) ∨
       (e.description check_4e2181b9fd90_74.meaning = .no ∧ e.usage check_4e2181b9fd90_74.term = .yes)) :=
  conflict_iff check_4e2181b9fd90_74 e
example : tests check_4e2181b9fd90_74 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
