import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《昭通市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517
原文节选
第二十一条（节选）　长期由家庭成员居家照护的经济困难失能老年人，家庭成员提出临时照料申请的，民政部门应当安排失能老年人临时入住养老服务机构，或者安排养老服务机构上门提供照护服务。
条件履责分支核对
-/
def check_0acd04453aeb_21 : Rule := ⟨"长期由家庭成员居家照护的经济困难失能老年人，家庭成员提出临时照料申请的", .caseFact, "民政部门", .duty, "安排失能老年人临时入住养老服务机构，或者安排养老服务机构上门提供照护服务"⟩
theorem rule_0acd04453aeb_21 (e : Evidence) :
    favorable (review check_0acd04453aeb_21 e) ↔ supported check_0acd04453aeb_21 e :=
  review_iff check_0acd04453aeb_21 e
example : tests check_0acd04453aeb_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
