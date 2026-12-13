import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十五条（节选）　高速公路交通标志、标线应当按照国家标准和技术规范设置、变更、维护，高速公路经营者应当保持交通标志、标线清晰、准确、完好。
同句分段核对义务与义务
-/
def check_a940fc36abe8_35 : Rule :=
  ⟨⟨"高速公路交通标志、标线", .duty, "按照国家标准和技术规范设置、变更、维护"⟩, ⟨"高速公路经营者", .duty, "保持交通标志、标线清晰、准确、完好"⟩⟩
theorem rule_a940fc36abe8_35 (a b : Evidence) :
    review check_a940fc36abe8_35 a b =
      (interpret check_a940fc36abe8_35.first.mode .yes, interpret check_a940fc36abe8_35.second.mode .yes) ↔
      (a.applies check_a940fc36abe8_35.first = .yes ∧ a.occurrence check_a940fc36abe8_35.first = .yes) ∧
      (b.applies check_a940fc36abe8_35.second = .yes ∧ b.occurrence check_a940fc36abe8_35.second = .yes) :=
  review_iff check_a940fc36abe8_35 a b
example : tests check_a940fc36abe8_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
