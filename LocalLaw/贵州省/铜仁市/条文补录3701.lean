import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
原文节选
第二十二条（节选）　锦江流域污水处理设施服务范围内的单位和个人缴纳的污水处理费，不能维持污水处理设施正常运营的，市、县级人民政府应当给予补贴。
条件履责分支核对
-/
def check_93fc3bbf704f_22 : Rule := ⟨"锦江流域污水处理设施服务范围内的单位和个人缴纳的污水处理费，不能维持污水处理设施正常运营的", .caseFact, "市、县级人民政府", .duty, "给予补贴"⟩
theorem rule_93fc3bbf704f_22 (e : Evidence) :
    favorable (review check_93fc3bbf704f_22 e) ↔ supported check_93fc3bbf704f_22 e :=
  review_iff check_93fc3bbf704f_22 e
example : tests check_93fc3bbf704f_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
