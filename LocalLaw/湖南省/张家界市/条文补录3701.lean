import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第二十二条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_97552dd6ac9a_22 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_97552dd6ac9a_22 (e : Evidence) :
    favorable (review check_97552dd6ac9a_22 e) ↔ supported check_97552dd6ac9a_22 e :=
  review_iff check_97552dd6ac9a_22 e
example : tests check_97552dd6ac9a_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第二十七条（节选）　地方性法规案中有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和人大代表等方面的意见。
条件履责分支核对
-/
def check_97552dd6ac9a_27 : Rule := ⟨"地方性法规案中有关问题专业性较强，需要进行可行性评价的", .caseFact, "", .duty, "召开论证会，听取有关专家、部门和人大代表等方面的意见"⟩
theorem rule_97552dd6ac9a_27 (e : Evidence) :
    favorable (review check_97552dd6ac9a_27 e) ↔ supported check_97552dd6ac9a_27 e :=
  review_iff check_97552dd6ac9a_27 e
example : tests check_97552dd6ac9a_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第二十九条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_97552dd6ac9a_29 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_97552dd6ac9a_29 (e : Evidence) :
    favorable (review check_97552dd6ac9a_29 e) ↔ supported check_97552dd6ac9a_29 e :=
  review_iff check_97552dd6ac9a_29 e
example : tests check_97552dd6ac9a_29 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中，市人民代表大会常务委员会或者其授权的主任会议可以根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改。
期间授权分支核对
-/
def check_97552dd6ac9a_46 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规，在报请省人民代表大会常务委员会批准过程中", .during, "市人民代表大会常务委员会或者其授权的主任会议", .permission, "根据省人民代表大会常务委员会的审查意见，对地方性法规个别条文进行修改"⟩
theorem rule_97552dd6ac9a_46 (e : Evidence) :
    favorable (review check_97552dd6ac9a_46 e) ↔ supported check_97552dd6ac9a_46 e :=
  review_iff check_97552dd6ac9a_46 e
example : tests check_97552dd6ac9a_46 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文节选
第十二条（节选）　在线旅游经营者通过互联网在线上直接提供或者通过第三方平台提供旅行社业务的，应当在网页显著位置公示业务经营者以及第三方平台的营业执照等与业务经营有关的行政许可信息，以及旅行社名称、地址及联系方式等其他重要信息。
条件履责分支核对
-/
def check_a99f6600d799_12 : Rule := ⟨"在线旅游经营者通过互联网在线上直接提供或者通过第三方平台提供旅行社业务的", .caseFact, "", .duty, "在网页显著位置公示业务经营者以及第三方平台的营业执照等与业务经营有关的行政许可信息，以及旅行社名称、地址及联系方式等其他重要信息"⟩
theorem rule_a99f6600d799_12 (e : Evidence) :
    favorable (review check_a99f6600d799_12 e) ↔ supported check_a99f6600d799_12 e :=
  review_iff check_a99f6600d799_12 e
example : tests check_a99f6600d799_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
