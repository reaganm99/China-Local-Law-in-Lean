import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十五条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_a8ca1805338b_35 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a8ca1805338b_35 (e : Evidence) :
    favorable (review check_a8ca1805338b_35 e) ↔ supported check_a8ca1805338b_35 e :=
  review_iff check_a8ca1805338b_35 e
example : tests check_a8ca1805338b_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a8ca1805338b_49 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a8ca1805338b_49 (e : Evidence) :
    favorable (review check_a8ca1805338b_49 e) ↔ supported check_a8ca1805338b_49 e :=
  review_iff check_a8ca1805338b_49 e
example : tests check_a8ca1805338b_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第九条（节选）　因城市基础设施、公共服务设施、公共安全设施建设或者国土空间规划修编等特殊需要调整城市绿地系统规划的，应当由城市园林绿化行政主管部门提出调整方案，按照原审批程序报批并备案。
条件履责分支核对
-/
def check_381d4f5ef043_9 : Rule := ⟨"因城市基础设施、公共服务设施、公共安全设施建设或者国土空间规划修编等特殊需要调整城市绿地系统规划的", .caseFact, "", .duty, "由城市园林绿化行政主管部门提出调整方案，按照原审批程序报批并备案"⟩
theorem rule_381d4f5ef043_9 (e : Evidence) :
    favorable (review check_381d4f5ef043_9 e) ↔ supported check_381d4f5ef043_9 e :=
  review_iff check_381d4f5ef043_9 e
example : tests check_381d4f5ef043_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十一条（节选）　城市绿地树木更换可能影响城市景观的，市、县（市、区）城市园林绿化行政主管部门应当组织论证会或者听证会对更换方案的必要性和可行性进行评估，并广泛征求公众意见。
条件履责分支核对
-/
def check_381d4f5ef043_11 : Rule := ⟨"城市绿地树木更换可能影响城市景观的", .caseFact, "市、县（市、区）城市园林绿化行政主管部门", .duty, "组织论证会或者听证会对更换方案的必要性和可行性进行评估，并广泛征求公众意见"⟩
theorem rule_381d4f5ef043_11 (e : Evidence) :
    favorable (review check_381d4f5ef043_11 e) ↔ supported check_381d4f5ef043_11 e :=
  review_iff check_381d4f5ef043_11 e
example : tests check_381d4f5ef043_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第十二条（节选）　政府收储的土地、分期施工建设项目用地，超过三个月仍未建设的，收储或者建设单位应当对建设用地进行临时绿化，防止水土流失、影响城市环境。
条件履责分支核对
-/
def check_381d4f5ef043_12 : Rule := ⟨"政府收储的土地、分期施工建设项目用地，超过三个月仍未建设的", .caseFact, "收储或者建设单位", .duty, "对建设用地进行临时绿化，防止水土流失、影响城市环境"⟩
theorem rule_381d4f5ef043_12 (e : Evidence) :
    favorable (review check_381d4f5ef043_12 e) ↔ supported check_381d4f5ef043_12 e :=
  review_iff check_381d4f5ef043_12 e
example : tests check_381d4f5ef043_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
