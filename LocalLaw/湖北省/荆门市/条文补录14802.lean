import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第二十五条（节选）　在苏家垄遗址保护区域内发现文物或者疑似文物的，应当保护好现场，并立即向京山市文物行政主管部门报告，不得隐匿不报或者拒不上交。
同句分段核对义务与禁止
-/
def check_4fc121543f21_25 : Rule :=
  ⟨⟨"在苏家垄遗址保护区域内发现文物或者疑似文物的，", .duty, "保护好现场，并立即向京山市文物行政主管部门报告"⟩, ⟨"", .ban, "隐匿不报或者拒不上交"⟩⟩
theorem rule_4fc121543f21_25 (a b : Evidence) :
    review check_4fc121543f21_25 a b =
      (interpret check_4fc121543f21_25.first.mode .yes, interpret check_4fc121543f21_25.second.mode .yes) ↔
      (a.applies check_4fc121543f21_25.first = .yes ∧ a.occurrence check_4fc121543f21_25.first = .yes) ∧
      (b.applies check_4fc121543f21_25.second = .yes ∧ b.occurrence check_4fc121543f21_25.second = .yes) :=
  review_iff check_4fc121543f21_25 a b
example : tests check_4fc121543f21_25 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
