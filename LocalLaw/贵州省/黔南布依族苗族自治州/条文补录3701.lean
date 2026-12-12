import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第九条（节选）　对于调整事项较为单一或者作部分修改，各方面意见比较一致的，可以只经一次常务委员会会议审议后提请代表大会审议和交付表决。
条件授权分支核对
-/
def check_e6983cc7edef_9 : Rule := ⟨"对于调整事项较为单一或者作部分修改，各方面意见比较一致的", .caseFact, "", .permission, "只经一次常务委员会会议审议后提请代表大会审议和交付表决"⟩
theorem rule_e6983cc7edef_9 (e : Evidence) :
    favorable (review check_e6983cc7edef_9 e) ↔ supported check_e6983cc7edef_9 e :=
  review_iff check_e6983cc7edef_9 e
example : tests check_e6983cc7edef_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第二十九条（节选）　拟提请常务委员会会议审议的地方性法规案，法制委员会在提出审议结果报告前，可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_e6983cc7edef_29 : Rule := ⟨"拟提请常务委员会会议审议的地方性法规案，法制委员会在提出审议结果报告前", .before, "", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e6983cc7edef_29 (e : Evidence) :
    favorable (review check_e6983cc7edef_29 e) ↔ supported check_e6983cc7edef_29 e :=
  review_iff check_e6983cc7edef_29 e
example : tests check_e6983cc7edef_29 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
