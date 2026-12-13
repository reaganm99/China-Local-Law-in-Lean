import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《本溪市水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128023f6143d8
原文节选
第十一条（节选）　环境保护行政主管部门按照流域排污总量控制要求，可以责令排污单位暂停或减少排放污染物，排污单位应当服从调度。
同句分段核对可选行为与义务
-/
def check_cc71a3922a2c_11 : Rule :=
  ⟨⟨"环境保护行政主管部门按照流域排污总量控制要求，", .option, "责令排污单位暂停或减少排放污染物"⟩, ⟨"排污单位", .duty, "服从调度"⟩⟩
theorem rule_cc71a3922a2c_11 (a b : Evidence) :
    review check_cc71a3922a2c_11 a b =
      (interpret check_cc71a3922a2c_11.first.mode .yes, interpret check_cc71a3922a2c_11.second.mode .yes) ↔
      (a.applies check_cc71a3922a2c_11.first = .yes ∧ a.occurrence check_cc71a3922a2c_11.first = .yes) ∧
      (b.applies check_cc71a3922a2c_11.second = .yes ∧ b.occurrence check_cc71a3922a2c_11.second = .yes) :=
  review_iff check_cc71a3922a2c_11 a b
example : tests check_cc71a3922a2c_11 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
