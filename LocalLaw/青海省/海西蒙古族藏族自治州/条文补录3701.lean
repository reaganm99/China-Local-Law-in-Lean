import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第三十条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见较多或者有重大意见分歧的，可以经两次常务委员会会议审议后交付下次常务委员会会议表决；
条件授权分支核对
-/
def check_8d757626c2e2_30 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见较多或者有重大意见分歧的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付下次常务委员会会议表决"⟩
theorem rule_8d757626c2e2_30 (e : Evidence) :
    favorable (review check_8d757626c2e2_30 e) ↔ supported check_8d757626c2e2_30 e :=
  review_iff check_8d757626c2e2_30 e
example : tests check_8d757626c2e2_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文节选
第三十八条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_8d757626c2e2_38 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_8d757626c2e2_38 (e : Evidence) :
    favorable (review check_8d757626c2e2_38 e) ↔ supported check_8d757626c2e2_38 e :=
  review_iff check_8d757626c2e2_38 e
example : tests check_8d757626c2e2_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
