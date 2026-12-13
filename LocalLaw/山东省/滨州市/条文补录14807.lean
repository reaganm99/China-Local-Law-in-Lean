import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文节选
第四十条（节选）　市、县（市、区）人民政府有关部门对企业依法开展的行政检查，应当遵守有关规定，行政检查计划应当向司法行政部门备案。
同句分段核对义务与义务
-/
def check_fa8180bf238a_40 : Rule :=
  ⟨⟨"市、县（市、区）人民政府有关部门对企业依法开展的行政检查，", .duty, "遵守有关规定"⟩, ⟨"行政检查计划", .duty, "向司法行政部门备案"⟩⟩
theorem rule_fa8180bf238a_40 (a b : Evidence) :
    review check_fa8180bf238a_40 a b =
      (interpret check_fa8180bf238a_40.first.mode .yes, interpret check_fa8180bf238a_40.second.mode .yes) ↔
      (a.applies check_fa8180bf238a_40.first = .yes ∧ a.occurrence check_fa8180bf238a_40.first = .yes) ∧
      (b.applies check_fa8180bf238a_40.second = .yes ∧ b.occurrence check_fa8180bf238a_40.second = .yes) :=
  review_iff check_fa8180bf238a_40 a b
example : tests check_fa8180bf238a_40 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
