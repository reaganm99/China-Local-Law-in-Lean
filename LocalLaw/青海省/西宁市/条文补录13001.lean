import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第九条（节选）　新建、改建、扩建的供水工程项目应当配套建设节水设施，节水设施应当与主体工程同时设计、同时施工、同时使用。
同句分段核对义务与义务
-/
def check_a9b90ffd6e59_9 : Rule :=
  ⟨⟨"新建、改建、扩建的供水工程项目", .duty, "配套建设节水设施"⟩, ⟨"节水设施", .duty, "与主体工程同时设计、同时施工、同时使用"⟩⟩
theorem rule_a9b90ffd6e59_9 (a b : Evidence) :
    review check_a9b90ffd6e59_9 a b =
      (interpret check_a9b90ffd6e59_9.first.mode .yes, interpret check_a9b90ffd6e59_9.second.mode .yes) ↔
      (a.applies check_a9b90ffd6e59_9.first = .yes ∧ a.occurrence check_a9b90ffd6e59_9.first = .yes) ∧
      (b.applies check_a9b90ffd6e59_9.second = .yes ∧ b.occurrence check_a9b90ffd6e59_9.second = .yes) :=
  review_iff check_a9b90ffd6e59_9 a b
example : tests check_a9b90ffd6e59_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
