import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四条（节选）　有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，符合规定条件的，可以予以免责或者减轻责任。
条件授权分支核对
-/
def check_5f37970b3d5d_4 : Rule := ⟨"有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免责或者减轻责任"⟩
theorem rule_5f37970b3d5d_4 (e : Evidence) :
    favorable (review check_5f37970b3d5d_4 e) ↔ supported check_5f37970b3d5d_4 e :=
  review_iff check_5f37970b3d5d_4 e
example : tests check_5f37970b3d5d_4 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四十七条（节选）　有关专门委员会审议或者常务委员会有关工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的，应当提出处理意见。
条件履责分支核对
-/
def check_8f14e4ea4198_47 : Rule := ⟨"有关专门委员会审议或者常务委员会有关工作机构初步审查地方性法规案时，认为需要修改或者废止本市其他地方性法规的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_8f14e4ea4198_47 (e : Evidence) :
    favorable (review check_8f14e4ea4198_47 e) ↔ supported check_8f14e4ea4198_47 e :=
  review_iff check_8f14e4ea4198_47 e
example : tests check_8f14e4ea4198_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四十九条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_8f14e4ea4198_49 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_8f14e4ea4198_49 (e : Evidence) :
    favorable (review check_8f14e4ea4198_49 e) ↔ supported check_8f14e4ea4198_49 e :=
  review_iff check_8f14e4ea4198_49 e
example : tests check_8f14e4ea4198_49 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估。
事前授权分支核对
-/
def check_8f14e4ea4198_63 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题等进行评估"⟩
theorem rule_8f14e4ea4198_63 (e : Evidence) :
    favorable (review check_8f14e4ea4198_63 e) ↔ supported check_8f14e4ea4198_63 e :=
  review_iff check_8f14e4ea4198_63 e
example : tests check_8f14e4ea4198_63 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第三十六条（节选）　单位和个人无法按照规定运送、投放的，可以通过物业服务单位或者社区居民委员会，委托环境卫生作业单位清理运送。
条件授权分支核对
-/
def check_da9342de2aa1_36 : Rule := ⟨"单位和个人无法按照规定运送、投放的", .caseFact, "", .permission, "通过物业服务单位或者社区居民委员会，委托环境卫生作业单位清理运送"⟩
theorem rule_da9342de2aa1_36 (e : Evidence) :
    favorable (review check_da9342de2aa1_36 e) ↔ supported check_da9342de2aa1_36 e :=
  review_iff check_da9342de2aa1_36 e
example : tests check_da9342de2aa1_36 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第十六条（节选）　各单位在开展经营活动过程中存在严重不文明行为，或者在大型活动中因发生不文明行为造成严重不良影响的，相关行政主管部门可以联合市精神文明建设委员会办事机构共同约谈该单位或者大型活动的主办、承办单位和相关负责人。
条件授权分支核对
-/
def check_ac42e859a8df_16 : Rule := ⟨"各单位在开展经营活动过程中存在严重不文明行为，或者在大型活动中因发生不文明行为造成严重不良影响的", .caseFact, "相关行政主管部门", .permission, "联合市精神文明建设委员会办事机构共同约谈该单位或者大型活动的主办、承办单位和相关负责人"⟩
theorem rule_ac42e859a8df_16 (e : Evidence) :
    favorable (review check_ac42e859a8df_16 e) ↔ supported check_ac42e859a8df_16 e :=
  review_iff check_ac42e859a8df_16 e
example : tests check_ac42e859a8df_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
