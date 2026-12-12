import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第五十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_ceb1fe453721_53 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ceb1fe453721_53 (e : Evidence) :
    favorable (review check_ceb1fe453721_53 e) ↔ supported check_ceb1fe453721_53 e :=
  review_iff check_ceb1fe453721_53 e
example : tests check_ceb1fe453721_53 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第二十一条（节选）　在城市、镇规划区内以出让方式提供国有土地使用权的，国有土地使用权出让前，市、县（市）城乡规划主管部门应当依据控制性详细规划提出拟出让地块的规划条件。
事前履责分支核对
-/
def check_afed4ad3c930_21 : Rule := ⟨"在城市、镇规划区内以出让方式提供国有土地使用权的，国有土地使用权出让前", .before, "市、县（市）城乡规划主管部门", .duty, "依据控制性详细规划提出拟出让地块的规划条件"⟩
theorem rule_afed4ad3c930_21 (e : Evidence) :
    favorable (review check_afed4ad3c930_21 e) ↔ supported check_afed4ad3c930_21 e :=
  review_iff check_afed4ad3c930_21 e
example : tests check_afed4ad3c930_21 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
