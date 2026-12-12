import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第十一条（节选）　改变建（构）筑物使用性质，导致原有配建的停车泊位达不到规定标准的，应当就近补建或者通过其他方式达到配建标准。
条件履责分支核对
-/
def check_834900aadf97_11 : Rule := ⟨"改变建（构）筑物使用性质，导致原有配建的停车泊位达不到规定标准的", .caseFact, "", .duty, "就近补建或者通过其他方式达到配建标准"⟩
theorem rule_834900aadf97_11 (e : Evidence) :
    favorable (review check_834900aadf97_11 e) ↔ supported check_834900aadf97_11 e :=
  review_iff check_834900aadf97_11 e
example : tests check_834900aadf97_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第二十九条（节选）　因海岸带保护需要，相关权利人的合法权益受到损失的，政府应当给予合理补偿。
条件履责分支核对
-/
def check_dde4cba85065_29 : Rule := ⟨"因海岸带保护需要，相关权利人的合法权益受到损失的", .caseFact, "政府", .duty, "给予合理补偿"⟩
theorem rule_dde4cba85065_29 (e : Evidence) :
    favorable (review check_dde4cba85065_29 e) ↔ supported check_dde4cba85065_29 e :=
  review_iff check_dde4cba85065_29 e
example : tests check_dde4cba85065_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第十六条（节选）　起草单位在起草法规草案时，应当深入调查研究，广泛听取各方面的意见，对法规草案规范的主要问题和涉及到的专业技术问题进行论证；
当时履责分支核对
-/
def check_738e59bdae18_16 : Rule := ⟨"起草单位在起草法规草案时", .atEvent, "", .duty, "深入调查研究，广泛听取各方面的意见，对法规草案规范的主要问题和涉及到的专业技术问题进行论证"⟩
theorem rule_738e59bdae18_16 (e : Evidence) :
    favorable (review check_738e59bdae18_16 e) ↔ supported check_738e59bdae18_16 e :=
  review_iff check_738e59bdae18_16 e
example : tests check_738e59bdae18_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第三十八条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经过两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_738e59bdae18_38 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经过两次常务委员会会议审议后交付表决"⟩
theorem rule_738e59bdae18_38 (e : Evidence) :
    favorable (review check_738e59bdae18_38 e) ↔ supported check_738e59bdae18_38 e :=
  review_iff check_738e59bdae18_38 e
example : tests check_738e59bdae18_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四十八条（节选）　拟提请常务委员会会议审议通过的法规案，在法制和监察司法委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_738e59bdae18_48 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制和监察司法委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_738e59bdae18_48 (e : Evidence) :
    favorable (review check_738e59bdae18_48 e) ↔ supported check_738e59bdae18_48 e :=
  review_iff check_738e59bdae18_48 e
example : tests check_738e59bdae18_48 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
