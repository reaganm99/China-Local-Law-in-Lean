import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五条（节选）　市、县（市、区）人民政府及其有关部门为了开展优化营商环境创新，需要依法取得国家、省授权改革或者试点改革的，应当结合本地实际积极争取，及时总结并复制推广成功的改革成果，转化为优化营商环境实效。
条件履责分支核对
-/
def check_51c0390a6eaf_5 : Rule := ⟨"市、县（市、区）人民政府及其有关部门为了开展优化营商环境创新，需要依法取得国家、省授权改革或者试点改革的", .caseFact, "", .duty, "结合本地实际积极争取，及时总结并复制推广成功的改革成果，转化为优化营商环境实效"⟩
theorem rule_51c0390a6eaf_5 (e : Evidence) :
    favorable (review check_51c0390a6eaf_5 e) ↔ supported check_51c0390a6eaf_5 e :=
  review_iff check_51c0390a6eaf_5 e
example : tests check_51c0390a6eaf_5 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第四十七条（节选）　已饲养的超过限养数量的非禁养犬只，养犬人自本条例施行之日起一个月内办理养犬登记的，可以继续饲养。
条件授权分支核对
-/
def check_1d38b14489e8_47 : Rule := ⟨"已饲养的超过限养数量的非禁养犬只，养犬人自本条例施行之日起一个月内办理养犬登记的", .caseFact, "", .permission, "继续饲养"⟩
theorem rule_1d38b14489e8_47 (e : Evidence) :
    favorable (review check_1d38b14489e8_47 e) ↔ supported check_1d38b14489e8_47 e :=
  review_iff check_1d38b14489e8_47 e
example : tests check_1d38b14489e8_47 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第二十七条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决；
条件授权分支核对
-/
def check_0d01e7fd8e81_27 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_0d01e7fd8e81_27 (e : Evidence) :
    favorable (review check_0d01e7fd8e81_27 e) ↔ supported check_0d01e7fd8e81_27 e :=
  review_iff check_0d01e7fd8e81_27 e
example : tests check_0d01e7fd8e81_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第三十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_0d01e7fd8e81_36 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0d01e7fd8e81_36 (e : Evidence) :
    favorable (review check_0d01e7fd8e81_36 e) ↔ supported check_0d01e7fd8e81_36 e :=
  review_iff check_0d01e7fd8e81_36 e
example : tests check_0d01e7fd8e81_36 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济宁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710
原文节选
第四十一条（节选）　地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的，应当提请市人民代表大会审议。
条件履责分支核对
-/
def check_0d01e7fd8e81_41 : Rule := ⟨"地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的", .caseFact, "", .duty, "提请市人民代表大会审议"⟩
theorem rule_0d01e7fd8e81_41 (e : Evidence) :
    favorable (review check_0d01e7fd8e81_41 e) ↔ supported check_0d01e7fd8e81_41 e :=
  review_iff check_0d01e7fd8e81_41 e
example : tests check_0d01e7fd8e81_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济宁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
原文节选
第二十三条（节选）　古树名木主管部门组织实施古树名木保护措施，影响单位和个人生产、生活并造成直接经济损失的，应当给予相应补偿。
条件履责分支核对
-/
def check_e692d64eda79_23 : Rule := ⟨"古树名木主管部门组织实施古树名木保护措施，影响单位和个人生产、生活并造成直接经济损失的", .caseFact, "", .duty, "给予相应补偿"⟩
theorem rule_e692d64eda79_23 (e : Evidence) :
    favorable (review check_e692d64eda79_23 e) ↔ supported check_e692d64eda79_23 e :=
  review_iff check_e692d64eda79_23 e
example : tests check_e692d64eda79_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第十一条（节选）　确需调整的，应当按照本条例规定程序报经批准、审核。
条件履责分支核对
-/
def check_9749cb09df81_11 : Rule := ⟨"确需调整的", .caseFact, "", .duty, "按照本条例规定程序报经批准、审核"⟩
theorem rule_9749cb09df81_11 (e : Evidence) :
    favorable (review check_9749cb09df81_11 e) ↔ supported check_9749cb09df81_11 e :=
  review_iff check_9749cb09df81_11 e
example : tests check_9749cb09df81_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
