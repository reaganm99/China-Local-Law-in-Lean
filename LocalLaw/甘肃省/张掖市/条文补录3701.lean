import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十四条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_0c81645cd16c_34 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_0c81645cd16c_34 (e : Evidence) :
    favorable (review check_0c81645cd16c_34 e) ↔ supported check_0c81645cd16c_34 e :=
  review_iff check_0c81645cd16c_34 e
example : tests check_0c81645cd16c_34 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第四十一条（节选）　拟提请常务委员会审议通过的法规案，在市人民代表大会法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要规范内容的可行性、法规出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_0c81645cd16c_41 : Rule := ⟨"拟提请常务委员会审议通过的法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要规范内容的可行性、法规出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_0c81645cd16c_41 (e : Evidence) :
    favorable (review check_0c81645cd16c_41 e) ↔ supported check_0c81645cd16c_41 e :=
  review_iff check_0c81645cd16c_41 e
example : tests check_0c81645cd16c_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
