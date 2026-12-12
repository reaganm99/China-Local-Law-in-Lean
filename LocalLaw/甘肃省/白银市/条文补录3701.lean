import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第三十六条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_e4ca6d605263_36 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_e4ca6d605263_36 (e : Evidence) :
    favorable (review check_e4ca6d605263_36 e) ↔ supported check_e4ca6d605263_36 e :=
  review_iff check_e4ca6d605263_36 e
example : tests check_e4ca6d605263_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_e4ca6d605263_45 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e4ca6d605263_45 (e : Evidence) :
    favorable (review check_e4ca6d605263_45 e) ↔ supported check_e4ca6d605263_45 e :=
  review_iff check_e4ca6d605263_45 e
example : tests check_e4ca6d605263_45 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十五条（节选）　对复杂疑难的诉求，承办单位未能限时办结的，应当向平台说明原因，并及时告知诉求人办理进度、解决措施及办理期限。
条件履责分支核对
-/
def check_6a8630801f77_15 : Rule := ⟨"对复杂疑难的诉求，承办单位未能限时办结的", .caseFact, "", .duty, "向平台说明原因，并及时告知诉求人办理进度、解决措施及办理期限"⟩
theorem rule_6a8630801f77_15 (e : Evidence) :
    favorable (review check_6a8630801f77_15 e) ↔ supported check_6a8630801f77_15 e :=
  review_iff check_6a8630801f77_15 e
example : tests check_6a8630801f77_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
