import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
原文节选
第二十三条（节选）　对常务委员会提出的审议意见不研究处理的，常务委员会应当责成其限期改正；
条件履责分支核对
-/
def check_0985764f5aa9_23 : Rule := ⟨"对常务委员会提出的审议意见不研究处理的", .caseFact, "常务委员会", .duty, "责成其限期改正"⟩
theorem rule_0985764f5aa9_23 (e : Evidence) :
    favorable (review check_0985764f5aa9_23 e) ↔ supported check_0985764f5aa9_23 e :=
  review_iff check_0985764f5aa9_23 e
example : tests check_0985764f5aa9_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第十四条（节选）　有固定标志界定四至，标界坐标能够在登记簿附图中以数据表明，并能独立使用的，可以根据各权利人的申请，分别办理房屋权属登记。
条件授权分支核对
-/
def check_9305dbd0e8f0_14 : Rule := ⟨"有固定标志界定四至，标界坐标能够在登记簿附图中以数据表明，并能独立使用的", .caseFact, "", .permission, "根据各权利人的申请，分别办理房屋权属登记"⟩
theorem rule_9305dbd0e8f0_14 (e : Evidence) :
    favorable (review check_9305dbd0e8f0_14 e) ↔ supported check_9305dbd0e8f0_14 e :=
  review_iff check_9305dbd0e8f0_14 e
example : tests check_9305dbd0e8f0_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
