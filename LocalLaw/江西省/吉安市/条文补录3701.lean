import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第五十四条（节选）　业主大会成立后，需要调整的，建设单位应当与业主大会或者业主大会授权的业主委员会按照公平、合理的原则协商后确定。
条件履责分支核对
-/
def check_a557d4ea7abe_54 : Rule := ⟨"业主大会成立后，需要调整的", .caseFact, "建设单位", .duty, "与业主大会或者业主大会授权的业主委员会按照公平、合理的原则协商后确定"⟩
theorem rule_a557d4ea7abe_54 (e : Evidence) :
    favorable (review check_a557d4ea7abe_54 e) ↔ supported check_a557d4ea7abe_54 e :=
  review_iff check_a557d4ea7abe_54 e
example : tests check_a557d4ea7abe_54 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第十五条（节选）　迁移坟墓的，应当迁入公墓、骨灰堂，或者采取生态安葬方式安置。
条件履责分支核对
-/
def check_2015f1aeed8e_15 : Rule := ⟨"迁移坟墓的", .caseFact, "", .duty, "迁入公墓、骨灰堂，或者采取生态安葬方式安置"⟩
theorem rule_2015f1aeed8e_15 (e : Evidence) :
    favorable (review check_2015f1aeed8e_15 e) ↔ supported check_2015f1aeed8e_15 e :=
  review_iff check_2015f1aeed8e_15 e
example : tests check_2015f1aeed8e_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉安市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f52c549ab5397
原文节选
第二十三条（节选）　享受国家丧葬费用补贴的人员死亡后，有关单位应当凭火化证明和骨灰安置证明，按有关规定发放丧葬费、一次性抚恤金等相关费用。
事后履责分支核对
-/
def check_2015f1aeed8e_23 : Rule := ⟨"享受国家丧葬费用补贴的人员死亡后", .after, "有关单位", .duty, "凭火化证明和骨灰安置证明，按有关规定发放丧葬费、一次性抚恤金等相关费用"⟩
theorem rule_2015f1aeed8e_23 (e : Evidence) :
    favorable (review check_2015f1aeed8e_23 e) ↔ supported check_2015f1aeed8e_23 e :=
  review_iff check_2015f1aeed8e_23 e
example : tests check_2015f1aeed8e_23 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三十五条（节选）　调整事项较为单一、部分修改或者废止的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_66c67b599b06_35 : Rule := ⟨"调整事项较为单一、部分修改或者废止的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议后交付表决"⟩
theorem rule_66c67b599b06_35 (e : Evidence) :
    favorable (review check_66c67b599b06_35 e) ↔ supported check_66c67b599b06_35 e :=
  review_iff check_66c67b599b06_35 e
example : tests check_66c67b599b06_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_66c67b599b06_44 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_66c67b599b06_44 (e : Evidence) :
    favorable (review check_66c67b599b06_44 e) ↔ supported check_66c67b599b06_44 e :=
  review_iff check_66c67b599b06_44 e
example : tests check_66c67b599b06_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
