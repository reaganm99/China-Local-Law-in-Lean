import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第二十条（节选）　市场主体申请办理政务服务事项，需要补正相关材料、手续的，行政机关应当当场或者五日内一次性告知申请人需要补正的内容。
条件履责分支核对
-/
def check_29b4573f3cc0_20 : Rule := ⟨"市场主体申请办理政务服务事项，需要补正相关材料、手续的", .caseFact, "行政机关", .duty, "当场或者五日内一次性告知申请人需要补正的内容"⟩
theorem rule_29b4573f3cc0_20 (e : Evidence) :
    favorable (review check_29b4573f3cc0_20 e) ↔ supported check_29b4573f3cc0_20 e :=
  review_iff check_29b4573f3cc0_20 e
example : tests check_29b4573f3cc0_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十五条（节选）　市人民代表大会有关的专门委员会审议或者常委会有关的工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_b88b5d80b6ad_35 : Rule := ⟨"市人民代表大会有关的专门委员会审议或者常委会有关的工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_b88b5d80b6ad_35 (e : Evidence) :
    favorable (review check_b88b5d80b6ad_35 e) ↔ supported check_b88b5d80b6ad_35 e :=
  review_iff check_b88b5d80b6ad_35 e
example : tests check_b88b5d80b6ad_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三十八条（节选）　列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_b88b5d80b6ad_38 : Rule := ⟨"列入市人民代表大会常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_b88b5d80b6ad_38 (e : Evidence) :
    favorable (review check_b88b5d80b6ad_38 e) ↔ supported check_b88b5d80b6ad_38 e :=
  review_iff check_b88b5d80b6ad_38 e
example : tests check_b88b5d80b6ad_38 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第五十条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_b88b5d80b6ad_50 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_b88b5d80b6ad_50 (e : Evidence) :
    favorable (review check_b88b5d80b6ad_50 e) ↔ supported check_b88b5d80b6ad_50 e :=
  review_iff check_b88b5d80b6ad_50 e
example : tests check_b88b5d80b6ad_50 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第七条（节选）　本市在编制有关专项规划时，涉及与珠海市、江门市市际交界地区固体废物环境治理基础设施建设的，应当加强与珠海市、江门市的沟通和协商。
条件履责分支核对
-/
def check_aaae104b5097_7 : Rule := ⟨"本市在编制有关专项规划时，涉及与珠海市、江门市市际交界地区固体废物环境治理基础设施建设的", .caseFact, "", .duty, "加强与珠海市、江门市的沟通和协商"⟩
theorem rule_aaae104b5097_7 (e : Evidence) :
    favorable (review check_aaae104b5097_7 e) ↔ supported check_aaae104b5097_7 e :=
  review_iff check_aaae104b5097_7 e
example : tests check_aaae104b5097_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第十六条（节选）　建设用地出让、划拨前，市人民政府以及镇人民政府、街道办事处应当按照排水规划配套建成或者同步计划建设公共排水设施。
事前履责分支核对
-/
def check_90f6773ccffc_16 : Rule := ⟨"建设用地出让、划拨前", .before, "市人民政府以及镇人民政府、街道办事处", .duty, "按照排水规划配套建成或者同步计划建设公共排水设施"⟩
theorem rule_90f6773ccffc_16 (e : Evidence) :
    favorable (review check_90f6773ccffc_16 e) ↔ supported check_90f6773ccffc_16 e :=
  review_iff check_90f6773ccffc_16 e
example : tests check_90f6773ccffc_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第三十条（节选）　各单位在开展经营活动过程中存在严重不文明行为，或者在大型活动中因发生不文明行为造成严重不良影响的，相关行政主管部门可以联合市精神文明建设委员会办事机构共同约谈该单位或者大型活动的主办、承办单位和相关负责人。
条件授权分支核对
-/
def check_26b1e29f03cf_30 : Rule := ⟨"各单位在开展经营活动过程中存在严重不文明行为，或者在大型活动中因发生不文明行为造成严重不良影响的", .caseFact, "相关行政主管部门", .permission, "联合市精神文明建设委员会办事机构共同约谈该单位或者大型活动的主办、承办单位和相关负责人"⟩
theorem rule_26b1e29f03cf_30 (e : Evidence) :
    favorable (review check_26b1e29f03cf_30 e) ↔ supported check_26b1e29f03cf_30 e :=
  review_iff check_26b1e29f03cf_30 e
example : tests check_26b1e29f03cf_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
