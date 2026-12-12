import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第二十四条（节选）　农村公路部分路段，因国土空间规划或者城市建设需要调整为城市道路的，应当按照国家和省的有关规定移交城市道路管理部门管理。
条件履责分支核对
-/
def check_561d2a8daa56_24 : Rule := ⟨"农村公路部分路段，因国土空间规划或者城市建设需要调整为城市道路的", .caseFact, "", .duty, "按照国家和省的有关规定移交城市道路管理部门管理"⟩
theorem rule_561d2a8daa56_24 (e : Evidence) :
    favorable (review check_561d2a8daa56_24 e) ↔ supported check_561d2a8daa56_24 e :=
  review_iff check_561d2a8daa56_24 e
example : tests check_561d2a8daa56_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由。
条件履责分支核对
-/
def check_f014f29b09b3_41 : Rule := ⟨"列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的", .caseFact, "", .duty, "说明理由"⟩
theorem rule_f014f29b09b3_41 (e : Evidence) :
    favorable (review check_f014f29b09b3_41 e) ↔ supported check_f014f29b09b3_41 e :=
  review_iff check_f014f29b09b3_41 e
example : tests check_f014f29b09b3_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第五十三条（节选）　拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前，法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f014f29b09b3_53 : Rule := ⟨"拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前", .before, "法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f014f29b09b3_53 (e : Evidence) :
    favorable (review check_f014f29b09b3_53 e) ↔ supported check_f014f29b09b3_53 e :=
  review_iff check_f014f29b09b3_53 e
example : tests check_f014f29b09b3_53 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
