import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第五十六条（节选）　公路建设、养护资金，应当专款专用，任何单位和个人不得截留、挤占和挪用，并接受审计、财政部门的监督检查。
同句分段核对义务与禁止
-/
def check_7a7bb120f123_56 : Rule :=
  ⟨⟨"公路建设、养护资金，", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "截留、挤占和挪用，并接受审计、财政部门的监督检查"⟩⟩
theorem rule_7a7bb120f123_56 (a b : Evidence) :
    review check_7a7bb120f123_56 a b =
      (interpret check_7a7bb120f123_56.first.mode .yes, interpret check_7a7bb120f123_56.second.mode .yes) ↔
      (a.applies check_7a7bb120f123_56.first = .yes ∧ a.occurrence check_7a7bb120f123_56.first = .yes) ∧
      (b.applies check_7a7bb120f123_56.second = .yes ∧ b.occurrence check_7a7bb120f123_56.second = .yes) :=
  review_iff check_7a7bb120f123_56 a b
example : tests check_7a7bb120f123_56 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
