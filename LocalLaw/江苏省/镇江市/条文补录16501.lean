import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第二十三条（节选）　历史文化街区应当控制街区周边的景观环境建设，保持街区原有的空间格局与尺度，不得改变街巷肌理。
并列分句核对义务与禁止
-/
def check_cb9e1d1b3a21_23 : Rule :=
  ⟨⟨"历史文化街区", .duty, "控制街区周边的景观环境建设，保持街区原有的空间格局与尺度"⟩, ⟨"", .ban, "改变街巷肌理"⟩⟩
theorem rule_cb9e1d1b3a21_23 (a b : Evidence) :
    review check_cb9e1d1b3a21_23 a b =
      (interpret check_cb9e1d1b3a21_23.first.mode .yes, interpret check_cb9e1d1b3a21_23.second.mode .yes) ↔
      (a.applies check_cb9e1d1b3a21_23.first = .yes ∧ a.occurrence check_cb9e1d1b3a21_23.first = .yes) ∧
      (b.applies check_cb9e1d1b3a21_23.second = .yes ∧ b.occurrence check_cb9e1d1b3a21_23.second = .yes) :=
  review_iff check_cb9e1d1b3a21_23 a b
example : tests check_cb9e1d1b3a21_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
