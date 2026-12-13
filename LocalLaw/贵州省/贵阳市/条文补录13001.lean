import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第八条（节选）　本市应当有计划地组织编制城乡规划，各类城乡规划应当依据上层次城乡规划编制。
同句分段核对义务与义务
-/
def check_134f0ac6503e_8 : Rule :=
  ⟨⟨"本市", .duty, "有计划地组织编制城乡规划"⟩, ⟨"各类城乡规划", .duty, "依据上层次城乡规划编制"⟩⟩
theorem rule_134f0ac6503e_8 (a b : Evidence) :
    review check_134f0ac6503e_8 a b =
      (interpret check_134f0ac6503e_8.first.mode .yes, interpret check_134f0ac6503e_8.second.mode .yes) ↔
      (a.applies check_134f0ac6503e_8.first = .yes ∧ a.occurrence check_134f0ac6503e_8.first = .yes) ∧
      (b.applies check_134f0ac6503e_8.second = .yes ∧ b.occurrence check_134f0ac6503e_8.second = .yes) :=
  review_iff check_134f0ac6503e_8 a b
example : tests check_134f0ac6503e_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
