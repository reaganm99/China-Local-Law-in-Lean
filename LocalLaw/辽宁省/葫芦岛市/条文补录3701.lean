import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第三十九条（节选）　常务委员会收到提请审议的地方性法规案后，主任会议先交有关专门委员会审议的，有关专门委员会应当对立法的必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告。
条件履责分支核对
-/
def check_5d22049e413e_39 : Rule := ⟨"常务委员会收到提请审议的地方性法规案后，主任会议先交有关专门委员会审议的", .caseFact, "有关专门委员会", .duty, "对立法的必要性、主要内容和体例的可行性以及是否列入会议议程等进行审议，提出意见，向主任会议报告"⟩
theorem rule_5d22049e413e_39 (e : Evidence) :
    favorable (review check_5d22049e413e_39 e) ↔ supported check_5d22049e413e_39 e :=
  review_iff check_5d22049e413e_39 e
example : tests check_5d22049e413e_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第五十四条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_5d22049e413e_54 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_5d22049e413e_54 (e : Evidence) :
    favorable (review check_5d22049e413e_54 e) ↔ supported check_5d22049e413e_54 e :=
  review_iff check_5d22049e413e_54 e
example : tests check_5d22049e413e_54 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
