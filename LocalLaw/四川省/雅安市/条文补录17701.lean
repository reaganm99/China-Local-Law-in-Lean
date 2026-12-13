import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第七十二条（节选）　市人民代表大会有关的专门委员会和常务委员会工作机构应当加强与提出审查要求或者审查建议的国家机关、社会团体、企业事业组织以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈，并可以向社会公开。
相邻行为分别核对义务与可选行为
-/
def check_6a796ffe9ec2_72 : Rule :=
  ⟨⟨"市人民代表大会有关的专门委员会和常务委员会工作机构", .duty, "加强与提出审查要求或者审查建议的国家机关、社会团体、企业事业组织以及公民沟通，增强审查研究的针对性、时效性，按照规定要求，将审查情况向其反馈"⟩, ⟨"并", .option, "向社会公开"⟩⟩
theorem rule_6a796ffe9ec2_72 (a b : Evidence) :
    review check_6a796ffe9ec2_72 a b =
      (interpret check_6a796ffe9ec2_72.first.mode .yes, interpret check_6a796ffe9ec2_72.second.mode .yes) ↔
      (a.applies check_6a796ffe9ec2_72.first = .yes ∧ a.occurrence check_6a796ffe9ec2_72.first = .yes) ∧
      (b.applies check_6a796ffe9ec2_72.second = .yes ∧ b.occurrence check_6a796ffe9ec2_72.second = .yes) :=
  review_iff check_6a796ffe9ec2_72 a b
example : tests check_6a796ffe9ec2_72 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
