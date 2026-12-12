import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《晋中市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4
原文节选
第十七条（节选）　中小学校、幼儿园布局专项规划因公共利益或者其他原因确需变更的，应当安排不少于原规划中小学校、幼儿园建设用地有效面积的土地予以置换，并按照本条例第七条、第九条规定的程序重新公告、批准和备案。
条件履责分支核对
-/
def check_0515e26b9ec8_17 : Rule := ⟨"中小学校、幼儿园布局专项规划因公共利益或者其他原因确需变更的", .caseFact, "", .duty, "安排不少于原规划中小学校、幼儿园建设用地有效面积的土地予以置换，并按照本条例第七条、第九条规定的程序重新公告、批准和备案"⟩
theorem rule_0515e26b9ec8_17 (e : Evidence) :
    favorable (review check_0515e26b9ec8_17 e) ↔ supported check_0515e26b9ec8_17 e :=
  review_iff check_0515e26b9ec8_17 e
example : tests check_0515e26b9ec8_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《晋中市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7
原文节选
第十七条（节选）　建设项目规划选址、选线审批或者核准时，涉及国家湿地公园的，应当按照管理权限征求林业以及相关主管部门的意见。
条件履责分支核对
-/
def check_fab9b548bbe1_17 : Rule := ⟨"建设项目规划选址、选线审批或者核准时，涉及国家湿地公园的", .caseFact, "", .duty, "按照管理权限征求林业以及相关主管部门的意见"⟩
theorem rule_fab9b548bbe1_17 (e : Evidence) :
    favorable (review check_fab9b548bbe1_17 e) ↔ supported check_fab9b548bbe1_17 e :=
  review_iff check_fab9b548bbe1_17 e
example : tests check_fab9b548bbe1_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前，法制工作委员会可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f3155e3327e6_49 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果的报告前", .before, "法制工作委员会", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f3155e3327e6_49 (e : Evidence) :
    favorable (review check_f3155e3327e6_49 e) ↔ supported check_f3155e3327e6_49 e :=
  review_iff check_f3155e3327e6_49 e
example : tests check_f3155e3327e6_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《晋中市左权县红色文化遗址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6
原文节选
第十七条（节选）　非国有红色文化遗址有损毁危险，保护责任人不具备修缮能力的，市、县人民政府应当给予帮助，或者在自愿、平等协商的基础上通过购买、置换等方式对红色文化遗址进行保护。
条件履责分支核对
-/
def check_833689853cc3_17 : Rule := ⟨"非国有红色文化遗址有损毁危险，保护责任人不具备修缮能力的", .caseFact, "市、县人民政府", .duty, "给予帮助，或者在自愿、平等协商的基础上通过购买、置换等方式对红色文化遗址进行保护"⟩
theorem rule_833689853cc3_17 (e : Evidence) :
    favorable (review check_833689853cc3_17 e) ↔ supported check_833689853cc3_17 e :=
  review_iff check_833689853cc3_17 e
example : tests check_833689853cc3_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
