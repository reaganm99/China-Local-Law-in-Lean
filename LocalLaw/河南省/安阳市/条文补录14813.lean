import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当对中小学校、幼儿园建设资金进行严格监管，任何单位和个人不得侵占、截留或者挪用。
同句分段核对义务与禁止
-/
def check_1854fdbb75aa_22 : Rule :=
  ⟨⟨"市、县（市、区）人民政府", .duty, "对中小学校、幼儿园建设资金进行严格监管"⟩, ⟨"任何单位和个人", .ban, "侵占、截留或者挪用"⟩⟩
theorem rule_1854fdbb75aa_22 (a b : Evidence) :
    review check_1854fdbb75aa_22 a b =
      (interpret check_1854fdbb75aa_22.first.mode .yes, interpret check_1854fdbb75aa_22.second.mode .yes) ↔
      (a.applies check_1854fdbb75aa_22.first = .yes ∧ a.occurrence check_1854fdbb75aa_22.first = .yes) ∧
      (b.applies check_1854fdbb75aa_22.second = .yes ∧ b.occurrence check_1854fdbb75aa_22.second = .yes) :=
  review_iff check_1854fdbb75aa_22 a b
example : tests check_1854fdbb75aa_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
