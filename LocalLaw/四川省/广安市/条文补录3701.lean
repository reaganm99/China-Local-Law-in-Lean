import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第四十六条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_a86f31bf00d7_46 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_a86f31bf00d7_46 (e : Evidence) :
    favorable (review check_a86f31bf00d7_46 e) ↔ supported check_a86f31bf00d7_46 e :=
  review_iff check_a86f31bf00d7_46 e
example : tests check_a86f31bf00d7_46 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十七条（节选）　海绵城市建设内容纳入竣工验收范围，未经验收或者验收不合格的，不得交付使用。
条件禁令分支核对
-/
def check_5e4999fb96d6_17 : Rule := ⟨"海绵城市建设内容纳入竣工验收范围，未经验收或者验收不合格的", .caseFact, "", .ban, "交付使用"⟩
theorem rule_5e4999fb96d6_17 (e : Evidence) :
    favorable (review check_5e4999fb96d6_17 e) ↔ supported check_5e4999fb96d6_17 e :=
  review_iff check_5e4999fb96d6_17 e
example : tests check_5e4999fb96d6_17 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第十七条（节选）　集中式饮用水水源上游不在本市的，市、县级人民政府及环境保护、水行政等部门应当加强与水源上游城市的联系和沟通，建立集中式饮用水水源污染防治协调、合作机制。
条件履责分支核对
-/
def check_6d672fd32cbf_17 : Rule := ⟨"集中式饮用水水源上游不在本市的", .caseFact, "市、县级人民政府及环境保护、水行政等部门", .duty, "加强与水源上游城市的联系和沟通，建立集中式饮用水水源污染防治协调、合作机制"⟩
theorem rule_6d672fd32cbf_17 (e : Evidence) :
    favorable (review check_6d672fd32cbf_17 e) ↔ supported check_6d672fd32cbf_17 e :=
  review_iff check_6d672fd32cbf_17 e
example : tests check_6d672fd32cbf_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
