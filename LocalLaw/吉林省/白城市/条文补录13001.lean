import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第七条（节选）　市、县（市、区）人民政府应当确保对市政设施的财政投入，市政设施养护和维修经费应当纳入地方财政预算。
同句分段核对义务与义务
-/
def check_6e6f0c4a01d3_7 : Rule :=
  ⟨⟨"市、县（市、区）人民政府", .duty, "确保对市政设施的财政投入"⟩, ⟨"市政设施养护和维修经费", .duty, "纳入地方财政预算"⟩⟩
theorem rule_6e6f0c4a01d3_7 (a b : Evidence) :
    review check_6e6f0c4a01d3_7 a b =
      (interpret check_6e6f0c4a01d3_7.first.mode .yes, interpret check_6e6f0c4a01d3_7.second.mode .yes) ↔
      (a.applies check_6e6f0c4a01d3_7.first = .yes ∧ a.occurrence check_6e6f0c4a01d3_7.first = .yes) ∧
      (b.applies check_6e6f0c4a01d3_7.second = .yes ∧ b.occurrence check_6e6f0c4a01d3_7.second = .yes) :=
  review_iff check_6e6f0c4a01d3_7 a b
example : tests check_6e6f0c4a01d3_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
