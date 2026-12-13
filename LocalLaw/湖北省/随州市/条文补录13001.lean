import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第三十条（节选）　任何单位和个人有权劝阻、举报、投诉不文明行为，有权举报、投诉不履行文明行为促进工作职责的单位及其工作人员，并对文明行为促进工作提出意见和建议。
同句分段核对权利与权利
-/
def check_33408a3b4faf_30 : Rule :=
  ⟨⟨"任何单位和个人", .right, "劝阻、举报、投诉不文明行为"⟩, ⟨"", .right, "举报、投诉不履行文明行为促进工作职责的单位及其工作人员，并对文明行为促进工作提出意见和建议"⟩⟩
theorem rule_33408a3b4faf_30 (a b : Evidence) :
    review check_33408a3b4faf_30 a b =
      (interpret check_33408a3b4faf_30.first.mode .yes, interpret check_33408a3b4faf_30.second.mode .yes) ↔
      (a.applies check_33408a3b4faf_30.first = .yes ∧ a.occurrence check_33408a3b4faf_30.first = .yes) ∧
      (b.applies check_33408a3b4faf_30.second = .yes ∧ b.occurrence check_33408a3b4faf_30.second = .yes) :=
  review_iff check_33408a3b4faf_30 a b
example : tests check_33408a3b4faf_30 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
