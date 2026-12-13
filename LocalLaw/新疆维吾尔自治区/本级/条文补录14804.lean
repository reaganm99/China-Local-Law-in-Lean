import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第三十三条（节选）　人民检察院办理刑事案件、公益诉讼案件过程中，符合法定条件的，可以建议当事人通过和解或者向调解组织申请调解的方式化解矛盾纠纷。
条件授权分支核对
-/
def check_ddd6bba47abd_33 : Rule := ⟨"人民检察院办理刑事案件、公益诉讼案件过程中，符合法定条件的", .caseFact, "", .permission, "建议当事人通过和解或者向调解组织申请调解的方式化解矛盾纠纷"⟩
theorem rule_ddd6bba47abd_33 (e : Evidence) :
    favorable (review check_ddd6bba47abd_33 e) ↔ supported check_ddd6bba47abd_33 e :=
  review_iff check_ddd6bba47abd_33 e
example : tests check_ddd6bba47abd_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
