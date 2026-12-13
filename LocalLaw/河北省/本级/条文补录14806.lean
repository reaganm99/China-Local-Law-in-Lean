import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第二十八条（节选）　行政执法监督机关实施行政执法监督时，发现行政执法人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索的，应当依法移送监察机关处理。
条件履责分支核对
-/
def check_a9b7f9daf9b9_28 : Rule := ⟨"行政执法监督机关实施行政执法监督时，发现行政执法人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索的", .caseFact, "", .duty, "依法移送监察机关处理"⟩
theorem rule_a9b7f9daf9b9_28 (e : Evidence) :
    favorable (review check_a9b7f9daf9b9_28 e) ↔ supported check_a9b7f9daf9b9_28 e :=
  review_iff check_a9b7f9daf9b9_28 e
example : tests check_a9b7f9daf9b9_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
