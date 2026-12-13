import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七十条（节选）　市人民代表大会有关的专门委员会和常务委员会工作机构应当加强与提出审查建议的国家机关、社会组织、企业事业单位以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈，并可以向社会公开。
相邻行为分别核对义务与可选行为
-/
def check_27c17fb32b75_70 : Rule :=
  ⟨⟨"市人民代表大会有关的专门委员会和常务委员会工作机构", .duty, "加强与提出审查建议的国家机关、社会组织、企业事业单位以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_27c17fb32b75_70 (a b : Evidence) :
    review check_27c17fb32b75_70 a b =
      (interpret check_27c17fb32b75_70.first.mode .yes, interpret check_27c17fb32b75_70.second.mode .yes) ↔
      (a.applies check_27c17fb32b75_70.first = .yes ∧ a.occurrence check_27c17fb32b75_70.first = .yes) ∧
      (b.applies check_27c17fb32b75_70.second = .yes ∧ b.occurrence check_27c17fb32b75_70.second = .yes) :=
  review_iff check_27c17fb32b75_70 a b
example : tests check_27c17fb32b75_70 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
