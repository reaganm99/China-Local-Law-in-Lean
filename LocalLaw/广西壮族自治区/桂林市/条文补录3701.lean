import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第十六条（节选）　起草单位在起草地方性法规草案时，应当深入调查研究，广泛听取各方面的意见，对地方性法规草案规范的主要问题和涉及的专业技术问题进行论证。
当时履责分支核对
-/
def check_fdd75db03942_16 : Rule := ⟨"起草单位在起草地方性法规草案时", .atEvent, "", .duty, "深入调查研究，广泛听取各方面的意见，对地方性法规草案规范的主要问题和涉及的专业技术问题进行论证"⟩
theorem rule_fdd75db03942_16 (e : Evidence) :
    favorable (review check_fdd75db03942_16 e) ↔ supported check_fdd75db03942_16 e :=
  review_iff check_fdd75db03942_16 e
example : tests check_fdd75db03942_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_fdd75db03942_44 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_fdd75db03942_44 (e : Evidence) :
    favorable (review check_fdd75db03942_44 e) ↔ supported check_fdd75db03942_44 e :=
  review_iff check_fdd75db03942_44 e
example : tests check_fdd75db03942_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第十三条（节选）　非国有红军长征湘江战役红色资源有损毁危险，保护责任人不具备修缮能力的，市、县、乡级人民政府应当给予帮助。
条件履责分支核对
-/
def check_dc4a1faa0598_13 : Rule := ⟨"非国有红军长征湘江战役红色资源有损毁危险，保护责任人不具备修缮能力的", .caseFact, "市、县、乡级人民政府", .duty, "给予帮助"⟩
theorem rule_dc4a1faa0598_13 (e : Evidence) :
    favorable (review check_dc4a1faa0598_13 e) ↔ supported check_dc4a1faa0598_13 e :=
  review_iff check_dc4a1faa0598_13 e
example : tests check_dc4a1faa0598_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第十五条（节选）　城乡规划主管部门或者乡（镇）人民政府对违法建筑物、构筑物作出强制拆除决定的，应当予以公告，限期当事人自行拆除。
条件履责分支核对
-/
def check_7dd1fb7a5705_15 : Rule := ⟨"城乡规划主管部门或者乡（镇）人民政府对违法建筑物、构筑物作出强制拆除决定的", .caseFact, "", .duty, "予以公告，限期当事人自行拆除"⟩
theorem rule_7dd1fb7a5705_15 (e : Evidence) :
    favorable (review check_7dd1fb7a5705_15 e) ↔ supported check_7dd1fb7a5705_15 e :=
  review_iff check_7dd1fb7a5705_15 e
example : tests check_7dd1fb7a5705_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
