import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宜宾市白酒历史文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5
原文节选
第二十二条（节选）　经申请列入名录的老窖池、老作坊、酿酒遗址和贮酒场所周边一百米内不得新建、改建、扩建污染环境的设施，不得进行化工、印染、喷涂、养殖等影响其安全及生态环境的生产、商业等活动。
同句分段核对禁止与禁止
-/
def check_bfd71880517c_22 : Rule :=
  ⟨⟨"经申请列入名录的老窖池、老作坊、酿酒遗址和贮酒场所周边一百米内", .ban, "新建、改建、扩建污染环境的设施"⟩, ⟨"", .ban, "进行化工、印染、喷涂、养殖等影响其安全及生态环境的生产、商业等活动"⟩⟩
theorem rule_bfd71880517c_22 (a b : Evidence) :
    review check_bfd71880517c_22 a b =
      (interpret check_bfd71880517c_22.first.mode .yes, interpret check_bfd71880517c_22.second.mode .yes) ↔
      (a.applies check_bfd71880517c_22.first = .yes ∧ a.occurrence check_bfd71880517c_22.first = .yes) ∧
      (b.applies check_bfd71880517c_22.second = .yes ∧ b.occurrence check_bfd71880517c_22.second = .yes) :=
  review_iff check_bfd71880517c_22 a b
example : tests check_bfd71880517c_22 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
