import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《清远市促进英德红茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce
原文节选
第十四条（节选）　英德红茶地理标志专用标志合法使用人不得在保护公告的产地范围外生产的产品上使用英德红茶地理标志专用标志，不得在保护公告的英德红茶产品品种以外的产品品种上使用英德红茶地理标志专用标志。
同句分段核对禁止与禁止
-/
def check_91177504fb57_14 : Rule :=
  ⟨⟨"英德红茶地理标志专用标志合法使用人", .ban, "在保护公告的产地范围外生产的产品上使用英德红茶地理标志专用标志"⟩, ⟨"", .ban, "在保护公告的英德红茶产品品种以外的产品品种上使用英德红茶地理标志专用标志"⟩⟩
theorem rule_91177504fb57_14 (a b : Evidence) :
    review check_91177504fb57_14 a b =
      (interpret check_91177504fb57_14.first.mode .yes, interpret check_91177504fb57_14.second.mode .yes) ↔
      (a.applies check_91177504fb57_14.first = .yes ∧ a.occurrence check_91177504fb57_14.first = .yes) ∧
      (b.applies check_91177504fb57_14.second = .yes ∧ b.occurrence check_91177504fb57_14.second = .yes) :=
  review_iff check_91177504fb57_14 a b
example : tests check_91177504fb57_14 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
