import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第三十八条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_d7c735d0cee7_38 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_d7c735d0cee7_38 (e : Evidence) :
    favorable (review check_d7c735d0cee7_38 e) ↔ supported check_d7c735d0cee7_38 e :=
  review_iff check_d7c735d0cee7_38 e
example : tests check_d7c735d0cee7_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第十八条（节选）　任何单位、组织和个人采集文化景观保护区内种质资源，或者开展合作研究利用种质资源的，应当报有关行政主管部门批准。
条件履责分支核对
-/
def check_a29d372d04ca_18 : Rule := ⟨"任何单位、组织和个人采集文化景观保护区内种质资源，或者开展合作研究利用种质资源的", .caseFact, "", .duty, "报有关行政主管部门批准"⟩
theorem rule_a29d372d04ca_18 (e : Evidence) :
    favorable (review check_a29d372d04ca_18 e) ↔ supported check_a29d372d04ca_18 e :=
  review_iff check_a29d372d04ca_18 e
example : tests check_a29d372d04ca_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
