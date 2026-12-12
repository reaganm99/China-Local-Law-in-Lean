import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第二十九条（节选）　确需移植或者砍伐古树名木的，应当由有关单位或个人提出申请，并附移植或者砍伐方案。
条件履责分支核对
-/
def check_a498fa4a2b5b_29 : Rule := ⟨"确需移植或者砍伐古树名木的", .caseFact, "", .duty, "由有关单位或个人提出申请，并附移植或者砍伐方案"⟩
theorem rule_a498fa4a2b5b_29 (e : Evidence) :
    favorable (review check_a498fa4a2b5b_29 e) ↔ supported check_a498fa4a2b5b_29 e :=
  review_iff check_a498fa4a2b5b_29 e
example : tests check_a498fa4a2b5b_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第二十五条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议即交付表决。
条件授权分支核对
-/
def check_3b295c1678ae_25 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议即交付表决"⟩
theorem rule_3b295c1678ae_25 (e : Evidence) :
    favorable (review check_3b295c1678ae_25 e) ↔ supported check_3b295c1678ae_25 e :=
  review_iff check_3b295c1678ae_25 e
example : tests check_3b295c1678ae_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第三十三条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_3b295c1678ae_33 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_3b295c1678ae_33 (e : Evidence) :
    favorable (review check_3b295c1678ae_33 e) ↔ supported check_3b295c1678ae_33 e :=
  review_iff check_3b295c1678ae_33 e
example : tests check_3b295c1678ae_33 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《平凉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
原文节选
第九条（节选）　一个物业管理区域内出售并交付使用物业建筑面积达到百分之五十以上的，或者达到百分之三十以上不足百分之五十的并且首套物业出售并交付满两年的，应当筹备召开首次业主大会会议。
条件履责分支核对
-/
def check_a9ee6ca36ba4_9 : Rule := ⟨"一个物业管理区域内出售并交付使用物业建筑面积达到百分之五十以上的，或者达到百分之三十以上不足百分之五十的并且首套物业出售并交付满两年的", .caseFact, "", .duty, "筹备召开首次业主大会会议"⟩
theorem rule_a9ee6ca36ba4_9 (e : Evidence) :
    favorable (review check_a9ee6ca36ba4_9 e) ↔ supported check_a9ee6ca36ba4_9 e :=
  review_iff check_a9ee6ca36ba4_9 e
example : tests check_a9ee6ca36ba4_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
