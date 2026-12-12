import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第六条（节选）　有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，符合规定条件的，可以予以免责或者减轻责任。
条件授权分支核对
-/
def check_04431e27f7f3_6 : Rule := ⟨"有关单位和个人在营商环境改革创新、先行先试工作中出现失误或者偏差，符合规定条件的", .caseFact, "", .permission, "予以免责或者减轻责任"⟩
theorem rule_04431e27f7f3_6 (e : Evidence) :
    favorable (review check_04431e27f7f3_6 e) ↔ supported check_04431e27f7f3_6 e :=
  review_iff check_04431e27f7f3_6 e
example : tests check_04431e27f7f3_6 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第四十条（节选）　列入常务委员会会议议程的地方性法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_39c4f781ddd1_40 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_39c4f781ddd1_40 (e : Evidence) :
    favorable (review check_39c4f781ddd1_40 e) ↔ supported check_39c4f781ddd1_40 e :=
  review_iff check_39c4f781ddd1_40 e
example : tests check_39c4f781ddd1_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第五十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_39c4f781ddd1_51 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_39c4f781ddd1_51 (e : Evidence) :
    favorable (review check_39c4f781ddd1_51 e) ↔ supported check_39c4f781ddd1_51 e :=
  review_iff check_39c4f781ddd1_51 e
example : tests check_39c4f781ddd1_51 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
