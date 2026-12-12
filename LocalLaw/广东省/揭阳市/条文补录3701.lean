import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十九条（节选）　拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前，市人民代表大会常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_7c8889f3aa24_59 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "市人民代表大会常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_7c8889f3aa24_59 (e : Evidence) :
    favorable (review check_7c8889f3aa24_59 e) ↔ supported check_7c8889f3aa24_59 e :=
  review_iff check_7c8889f3aa24_59 e
example : tests check_7c8889f3aa24_59 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《揭阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1
原文节选
第十七条（节选）　行道树栽植后，当天完成余土及其他物料清运，不能完成清运的，应当进行覆盖、洒水降尘。
条件履责分支核对
-/
def check_0657ce3964f6_17 : Rule := ⟨"行道树栽植后，当天完成余土及其他物料清运，不能完成清运的", .caseFact, "", .duty, "进行覆盖、洒水降尘"⟩
theorem rule_0657ce3964f6_17 (e : Evidence) :
    favorable (review check_0657ce3964f6_17 e) ↔ supported check_0657ce3964f6_17 e :=
  review_iff check_0657ce3964f6_17 e
example : tests check_0657ce3964f6_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
