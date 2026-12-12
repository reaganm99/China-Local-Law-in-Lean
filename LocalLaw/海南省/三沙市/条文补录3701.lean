import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十九条（节选）　由市人大常委会任命的国家机关工作人员，任职机构名称改变的，应当提请市人大常委会重新任命；
条件履责分支核对
-/
def check_6d38f7a3b3a0_19 : Rule := ⟨"由市人大常委会任命的国家机关工作人员，任职机构名称改变的", .caseFact, "", .duty, "提请市人大常委会重新任命"⟩
theorem rule_6d38f7a3b3a0_19 (e : Evidence) :
    favorable (review check_6d38f7a3b3a0_19 e) ↔ supported check_6d38f7a3b3a0_19 e :=
  review_iff check_6d38f7a3b3a0_19 e
example : tests check_6d38f7a3b3a0_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十五条（节选）　市人民代表大会有关专门委员会审议或者市人大常委会有关工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_31c058ae6067_35 : Rule := ⟨"市人民代表大会有关专门委员会审议或者市人大常委会有关工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_31c058ae6067_35 (e : Evidence) :
    favorable (review check_31c058ae6067_35 e) ↔ supported check_31c058ae6067_35 e :=
  review_iff check_31c058ae6067_35 e
example : tests check_31c058ae6067_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十六条（节选）　拟提请市人大常委会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，市人大常委会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_31c058ae6067_46 : Rule := ⟨"拟提请市人大常委会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "市人大常委会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_31c058ae6067_46 (e : Evidence) :
    favorable (review check_31c058ae6067_46 e) ↔ supported check_31c058ae6067_46 e :=
  review_iff check_31c058ae6067_46 e
example : tests check_31c058ae6067_46 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第四十八条（节选）　市人大常委会认为审议的地方性法规案，需要提请市人民代表大会审议的，应当决定提请市人民代表大会审议。
条件履责分支核对
-/
def check_31c058ae6067_48 : Rule := ⟨"市人大常委会认为审议的地方性法规案，需要提请市人民代表大会审议的", .caseFact, "", .duty, "决定提请市人民代表大会审议"⟩
theorem rule_31c058ae6067_48 (e : Evidence) :
    favorable (review check_31c058ae6067_48 e) ↔ supported check_31c058ae6067_48 e :=
  review_iff check_31c058ae6067_48 e
example : tests check_31c058ae6067_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第十五条（节选）　各管委会根据实际需要设置垃圾集中收集点，并指定专门的管理人员负责监督、指导单位或个人按生活垃圾分类要求投放，管理人员发现不按照分类标准投放的，应当要求其按规定投放；
条件履责分支核对
-/
def check_1ce80707bce2_15 : Rule := ⟨"各管委会根据实际需要设置垃圾集中收集点，并指定专门的管理人员负责监督、指导单位或个人按生活垃圾分类要求投放，管理人员发现不按照分类标准投放的", .caseFact, "", .duty, "要求其按规定投放"⟩
theorem rule_1ce80707bce2_15 (e : Evidence) :
    favorable (review check_1ce80707bce2_15 e) ↔ supported check_1ce80707bce2_15 e :=
  review_iff check_1ce80707bce2_15 e
example : tests check_1ce80707bce2_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
