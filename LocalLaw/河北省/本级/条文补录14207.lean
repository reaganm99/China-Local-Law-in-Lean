import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第二十二条（节选）　农业技术推广专项资金应当专款专用，任何单位和个人不得截留、挪用。
同句分段核对义务与禁止
-/
def check_f2771b2e03d4_22 : Rule :=
  ⟨⟨"农业技术推广专项资金", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "截留、挪用"⟩⟩
theorem rule_f2771b2e03d4_22 (a b : Evidence) :
    review check_f2771b2e03d4_22 a b =
      (interpret check_f2771b2e03d4_22.first.mode .yes, interpret check_f2771b2e03d4_22.second.mode .yes) ↔
      (a.applies check_f2771b2e03d4_22.first = .yes ∧ a.occurrence check_f2771b2e03d4_22.first = .yes) ∧
      (b.applies check_f2771b2e03d4_22.second = .yes ∧ b.occurrence check_f2771b2e03d4_22.second = .yes) :=
  review_iff check_f2771b2e03d4_22 a b
example : tests check_f2771b2e03d4_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
