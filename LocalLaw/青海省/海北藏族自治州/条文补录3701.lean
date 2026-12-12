import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第三十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在州人民代表大会法制委员会提出审议结果报告前，常务委员会工作机构可以对地方性法规案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_8a2adb595eb6_36 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在州人民代表大会法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对地方性法规案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_8a2adb595eb6_36 (e : Evidence) :
    favorable (review check_8a2adb595eb6_36 e) ↔ supported check_8a2adb595eb6_36 e :=
  review_iff check_8a2adb595eb6_36 e
example : tests check_8a2adb595eb6_36 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《海北藏族自治州社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
原文节选
第十九条（节选）　自治州、县人民政府在、征地拆迁、宗教事务、工程建设、环境保护、教育卫生等领域作出重大行政决策前，应当进行社会稳定风险评估，制定防范和化解风险措施。
事前履责分支核对
-/
def check_70dc30a3bc9b_19 : Rule := ⟨"自治州、县人民政府在、征地拆迁、宗教事务、工程建设、环境保护、教育卫生等领域作出重大行政决策前", .before, "", .duty, "进行社会稳定风险评估，制定防范和化解风险措施"⟩
theorem rule_70dc30a3bc9b_19 (e : Evidence) :
    favorable (review check_70dc30a3bc9b_19 e) ↔ supported check_70dc30a3bc9b_19 e :=
  review_iff check_70dc30a3bc9b_19 e
example : tests check_70dc30a3bc9b_19 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
