import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十一条（节选）　公证机构依法不予办理公证的，应当及时作出不予办理公证决定，说明理由并书面告知当事人。
条件履责分支核对
-/
def check_84a55c1379d8_31 : Rule := ⟨"公证机构依法不予办理公证的", .caseFact, "", .duty, "及时作出不予办理公证决定，说明理由并书面告知当事人"⟩
theorem rule_84a55c1379d8_31 (e : Evidence) :
    favorable (review check_84a55c1379d8_31 e) ↔ supported check_84a55c1379d8_31 e :=
  review_iff check_84a55c1379d8_31 e
example : tests check_84a55c1379d8_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
