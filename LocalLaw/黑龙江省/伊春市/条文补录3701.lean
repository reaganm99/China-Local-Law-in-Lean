import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第五十四条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_b49fe23c210b_54 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_b49fe23c210b_54 (e : Evidence) :
    favorable (review check_b49fe23c210b_54 e) ↔ supported check_b49fe23c210b_54 e :=
  review_iff check_b49fe23c210b_54 e
example : tests check_b49fe23c210b_54 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第十一条（节选）　城市、镇总体规划在报上级人民政府审批前，应当先经本级人民代表大会常务委员会或者镇人民代表大会审议，审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_e661935c6fa3_11 : Rule := ⟨"城市、镇总体规划在报上级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会或者镇人民代表大会审议，审议意见交由本级人民政府研究处理"⟩
theorem rule_e661935c6fa3_11 (e : Evidence) :
    favorable (review check_e661935c6fa3_11 e) ↔ supported check_e661935c6fa3_11 e :=
  review_iff check_e661935c6fa3_11 e
example : tests check_e661935c6fa3_11 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
