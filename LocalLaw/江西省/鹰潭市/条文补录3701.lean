import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《鹰潭市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b
原文节选
第十二条（节选）　确需调整的，应当按照本条例规定的编制程序和要求办理。
条件履责分支核对
-/
def check_bc6261e59dc5_12 : Rule := ⟨"确需调整的", .caseFact, "", .duty, "按照本条例规定的编制程序和要求办理"⟩
theorem rule_bc6261e59dc5_12 (e : Evidence) :
    favorable (review check_bc6261e59dc5_12 e) ↔ supported check_bc6261e59dc5_12 e :=
  review_iff check_bc6261e59dc5_12 e
example : tests check_bc6261e59dc5_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_ac889c8e4b5b_34 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_ac889c8e4b5b_34 (e : Evidence) :
    favorable (review check_ac889c8e4b5b_34 e) ↔ supported check_ac889c8e4b5b_34 e :=
  review_iff check_ac889c8e4b5b_34 e
example : tests check_ac889c8e4b5b_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第四十二条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以组织相关政府部门、利益群体和第三方机构、专家学者、市人民代表大会代表等，对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题和可能影响法规实施的重大因素等进行评估。
事前授权分支核对
-/
def check_ac889c8e4b5b_42 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "组织相关政府部门、利益群体和第三方机构、专家学者、市人民代表大会代表等，对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题和可能影响法规实施的重大因素等进行评估"⟩
theorem rule_ac889c8e4b5b_42 (e : Evidence) :
    favorable (review check_ac889c8e4b5b_42 e) ↔ supported check_ac889c8e4b5b_42 e :=
  review_iff check_ac889c8e4b5b_42 e
example : tests check_ac889c8e4b5b_42 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
