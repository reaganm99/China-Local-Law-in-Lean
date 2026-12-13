import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第三十二条（节选）　公民献血的，所在单位应当给予支持，可以给予适当补贴或者补休。
同句分段核对义务与可选行为
-/
def check_ac1a5c626e46_32 : Rule :=
  ⟨⟨"公民献血的，所在单位", .duty, "给予支持"⟩, ⟨"", .option, "给予适当补贴或者补休"⟩⟩
theorem rule_ac1a5c626e46_32 (a b : Evidence) :
    review check_ac1a5c626e46_32 a b =
      (interpret check_ac1a5c626e46_32.first.mode .yes, interpret check_ac1a5c626e46_32.second.mode .yes) ↔
      (a.applies check_ac1a5c626e46_32.first = .yes ∧ a.occurrence check_ac1a5c626e46_32.first = .yes) ∧
      (b.applies check_ac1a5c626e46_32.second = .yes ∧ b.occurrence check_ac1a5c626e46_32.second = .yes) :=
  review_iff check_ac1a5c626e46_32 a b
example : tests check_ac1a5c626e46_32 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
