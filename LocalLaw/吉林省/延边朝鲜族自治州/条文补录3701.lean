import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第十四条（节选）　常务委员会确定年度立法工作计划后，应当成立起草小组，负责法规草案的起草、论证、征求意见等工作。
事后履责分支核对
-/
def check_820c4fada633_14 : Rule := ⟨"常务委员会确定年度立法工作计划后", .after, "", .duty, "成立起草小组，负责法规草案的起草、论证、征求意见等工作"⟩
theorem rule_820c4fada633_14 (e : Evidence) :
    favorable (review check_820c4fada633_14 e) ↔ supported check_820c4fada633_14 e :=
  review_iff check_820c4fada633_14 e
example : tests check_820c4fada633_14 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
