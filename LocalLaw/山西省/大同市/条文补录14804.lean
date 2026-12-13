import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《大同市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744dadbff10c2d
原文节选
第十四条（节选）　抽检不得收取任何费用，不得妨碍交通安全和畅通。
同句分段核对禁止与禁止
-/
def check_cdff58aa8f4d_14 : Rule :=
  ⟨⟨"抽检", .ban, "收取任何费用"⟩, ⟨"", .ban, "妨碍交通安全和畅通"⟩⟩
theorem rule_cdff58aa8f4d_14 (a b : Evidence) :
    review check_cdff58aa8f4d_14 a b =
      (interpret check_cdff58aa8f4d_14.first.mode .yes, interpret check_cdff58aa8f4d_14.second.mode .yes) ↔
      (a.applies check_cdff58aa8f4d_14.first = .yes ∧ a.occurrence check_cdff58aa8f4d_14.first = .yes) ∧
      (b.applies check_cdff58aa8f4d_14.second = .yes ∧ b.occurrence check_cdff58aa8f4d_14.second = .yes) :=
  review_iff check_cdff58aa8f4d_14 a b
example : tests check_cdff58aa8f4d_14 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
