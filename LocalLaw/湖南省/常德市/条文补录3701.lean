import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
原文节选
第二十八条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，有关专门委员会、常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_5754e60f6ea6_28 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "有关专门委员会、常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_5754e60f6ea6_28 (e : Evidence) :
    favorable (review check_5754e60f6ea6_28 e) ↔ supported check_5754e60f6ea6_28 e :=
  review_iff check_5754e60f6ea6_28 e
example : tests check_5754e60f6ea6_28 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《常德市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610187031c7ea425ee
原文节选
第七条（节选）　因划定或者调整饮用水水源保护区，给保护区内的公民、法人或者其他组织合法权益造成损害的，应当依法给予补偿。
条件履责分支核对
-/
def check_e5d9c831fa02_7 : Rule := ⟨"因划定或者调整饮用水水源保护区，给保护区内的公民、法人或者其他组织合法权益造成损害的", .caseFact, "", .duty, "依法给予补偿"⟩
theorem rule_e5d9c831fa02_7 (e : Evidence) :
    favorable (review check_e5d9c831fa02_7 e) ↔ supported check_e5d9c831fa02_7 e :=
  review_iff check_e5d9c831fa02_7 e
example : tests check_e5d9c831fa02_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
