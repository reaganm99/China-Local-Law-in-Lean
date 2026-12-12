import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十一条（节选）　省级以上历史文化名村、省级历史文化村落保护利用重点村在依照本条例第九条规定提交相关材料后，可以直接公布为市级传统村落。
事后授权分支核对
-/
def check_caf39de3900f_11 : Rule := ⟨"省级以上历史文化名村、省级历史文化村落保护利用重点村在依照本条例第九条规定提交相关材料后", .after, "", .permission, "直接公布为市级传统村落"⟩
theorem rule_caf39de3900f_11 (e : Evidence) :
    favorable (review check_caf39de3900f_11 e) ↔ supported check_caf39de3900f_11 e :=
  review_iff check_caf39de3900f_11 e
example : tests check_caf39de3900f_11 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_9b09218cc756_40 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_9b09218cc756_40 (e : Evidence) :
    favorable (review check_9b09218cc756_40 e) ↔ supported check_9b09218cc756_40 e :=
  review_iff check_9b09218cc756_40 e
example : tests check_9b09218cc756_40 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第十条（节选）　分期开发的物业符合本条例第九条规定的，可以在分期开发期间成立业主大会，选举产生业主委员会；
条件授权分支核对
-/
def check_9d30557dfcb1_10 : Rule := ⟨"分期开发的物业符合本条例第九条规定的", .caseFact, "", .permission, "在分期开发期间成立业主大会，选举产生业主委员会"⟩
theorem rule_9d30557dfcb1_10 (e : Evidence) :
    favorable (review check_9d30557dfcb1_10 e) ↔ supported check_9d30557dfcb1_10 e :=
  review_iff check_9d30557dfcb1_10 e
example : tests check_9d30557dfcb1_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三十一条（节选）　物业经营性收益由物业服务人代收代管的，应当单独列账，独立核算，接受业主委员会的监督。
条件履责分支核对
-/
def check_9d30557dfcb1_31 : Rule := ⟨"物业经营性收益由物业服务人代收代管的", .caseFact, "", .duty, "单独列账，独立核算，接受业主委员会的监督"⟩
theorem rule_9d30557dfcb1_31 (e : Evidence) :
    favorable (review check_9d30557dfcb1_31 e) ↔ supported check_9d30557dfcb1_31 e :=
  review_iff check_9d30557dfcb1_31 e
example : tests check_9d30557dfcb1_31 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
