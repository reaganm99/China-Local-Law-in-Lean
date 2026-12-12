import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第三十四条（节选）　经核实，符合规划条件和许可内容的，城乡规划主管部门应当出具建设工程规划核实文件；
条件履责分支核对
-/
def check_751fefcb07a5_34 : Rule := ⟨"经核实，符合规划条件和许可内容的", .caseFact, "城乡规划主管部门", .duty, "出具建设工程规划核实文件"⟩
theorem rule_751fefcb07a5_34 (e : Evidence) :
    favorable (review check_751fefcb07a5_34 e) ↔ supported check_751fefcb07a5_34 e :=
  review_iff check_751fefcb07a5_34 e
example : tests check_751fefcb07a5_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第十九条（节选）　在其他时段和区域进行露天烧烤食品经营的，应当使用无烟烧烤炉具或者油烟净化设施，保持市容和环境卫生整洁。
条件履责分支核对
-/
def check_9835f3a0e0aa_19 : Rule := ⟨"在其他时段和区域进行露天烧烤食品经营的", .caseFact, "", .duty, "使用无烟烧烤炉具或者油烟净化设施，保持市容和环境卫生整洁"⟩
theorem rule_9835f3a0e0aa_19 (e : Evidence) :
    favorable (review check_9835f3a0e0aa_19 e) ↔ supported check_9835f3a0e0aa_19 e :=
  review_iff check_9835f3a0e0aa_19 e
example : tests check_9835f3a0e0aa_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
