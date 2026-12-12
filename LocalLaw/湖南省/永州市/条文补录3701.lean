import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第三十三条（节选）　法制委员会和有关专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的，应当提出处理意见。
条件履责分支核对
-/
def check_bb2df585d2b3_33 : Rule := ⟨"法制委员会和有关专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_bb2df585d2b3_33 (e : Evidence) :
    favorable (review check_bb2df585d2b3_33 e) ↔ supported check_bb2df585d2b3_33 e :=
  review_iff check_bb2df585d2b3_33 e
example : tests check_bb2df585d2b3_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
原文节选
第三十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_bb2df585d2b3_34 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_bb2df585d2b3_34 (e : Evidence) :
    favorable (review check_bb2df585d2b3_34 e) ↔ supported check_bb2df585d2b3_34 e :=
  review_iff check_bb2df585d2b3_34 e
example : tests check_bb2df585d2b3_34 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《永州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d
原文节选
第三条（节选）　摩崖石刻安全责任人负责摩崖石刻日常保护工作，发现安全隐患时，应当采取处置措施，并及时向文物行政主管部门报告。
当时履责分支核对
-/
def check_3ba2dc92127c_3 : Rule := ⟨"摩崖石刻安全责任人负责摩崖石刻日常保护工作，发现安全隐患时", .atEvent, "", .duty, "采取处置措施，并及时向文物行政主管部门报告"⟩
theorem rule_3ba2dc92127c_3 (e : Evidence) :
    favorable (review check_3ba2dc92127c_3 e) ↔ supported check_3ba2dc92127c_3 e :=
  review_iff check_3ba2dc92127c_3 e
example : tests check_3ba2dc92127c_3 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
