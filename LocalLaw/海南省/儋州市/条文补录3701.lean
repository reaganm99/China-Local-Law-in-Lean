import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四十三条（节选）　拟提请市人大常委会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，市人大常委会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_739ad2d3b121_43 : Rule := ⟨"拟提请市人大常委会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "市人大常委会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_739ad2d3b121_43 (e : Evidence) :
    favorable (review check_739ad2d3b121_43 e) ↔ supported check_739ad2d3b121_43 e :=
  review_iff check_739ad2d3b121_43 e
example : tests check_739ad2d3b121_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四十八条（节选）　市人大常委会认为审议的地方性法规案，需要提请市人民代表大会审议的，应当决定提请市人民代表大会审议。
条件履责分支核对
-/
def check_739ad2d3b121_48 : Rule := ⟨"市人大常委会认为审议的地方性法规案，需要提请市人民代表大会审议的", .caseFact, "", .duty, "决定提请市人民代表大会审议"⟩
theorem rule_739ad2d3b121_48 (e : Evidence) :
    favorable (review check_739ad2d3b121_48 e) ↔ supported check_739ad2d3b121_48 e :=
  review_iff check_739ad2d3b121_48 e
example : tests check_739ad2d3b121_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四十九条（节选）　地方性法规草案在市人民代表大会或者市人大常委会会议审议表决的三十日前，应当送省人大常委会法制工作机构征求意见，并附立法依据对照表等参阅资料。
事前履责分支核对
-/
def check_739ad2d3b121_49 : Rule := ⟨"地方性法规草案在市人民代表大会或者市人大常委会会议审议表决的三十日前", .before, "", .duty, "送省人大常委会法制工作机构征求意见，并附立法依据对照表等参阅资料"⟩
theorem rule_739ad2d3b121_49 (e : Evidence) :
    favorable (review check_739ad2d3b121_49 e) ↔ supported check_739ad2d3b121_49 e :=
  review_iff check_739ad2d3b121_49 e
example : tests check_739ad2d3b121_49 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
