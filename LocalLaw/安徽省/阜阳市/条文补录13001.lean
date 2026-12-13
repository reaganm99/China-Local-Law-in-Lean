import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第十二条（节选）　城市新区绿化用地面积应当不低于总用地面积的百分之三十八，旧城区改建绿化用地面积应当不低于总用地面积的百分之二十五。
同句分段核对义务与义务
-/
def check_a46551985046_12 : Rule :=
  ⟨⟨"城市新区绿化用地面积", .duty, "不低于总用地面积的百分之三十八"⟩, ⟨"旧城区改建绿化用地面积", .duty, "不低于总用地面积的百分之二十五"⟩⟩
theorem rule_a46551985046_12 (a b : Evidence) :
    review check_a46551985046_12 a b =
      (interpret check_a46551985046_12.first.mode .yes, interpret check_a46551985046_12.second.mode .yes) ↔
      (a.applies check_a46551985046_12.first = .yes ∧ a.occurrence check_a46551985046_12.first = .yes) ∧
      (b.applies check_a46551985046_12.second = .yes ∧ b.occurrence check_a46551985046_12.second = .yes) :=
  review_iff check_a46551985046_12 a b
example : tests check_a46551985046_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
