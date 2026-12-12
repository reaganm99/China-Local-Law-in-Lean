import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第三十八条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_d830d133f043_38 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_d830d133f043_38 (e : Evidence) :
    favorable (review check_d830d133f043_38 e) ↔ supported check_d830d133f043_38 e :=
  review_iff check_d830d133f043_38 e
example : tests check_d830d133f043_38 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衢州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f9b6e5009
原文节选
第五十四条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的，可以向市人民代表大会常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_d830d133f043_54 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与宪法、法律、行政法规和省的地方性法规相抵触，或者与本市其他地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向市人民代表大会常务委员会提出修改和废止的意见、建议"⟩
theorem rule_d830d133f043_54 (e : Evidence) :
    favorable (review check_d830d133f043_54 e) ↔ supported check_d830d133f043_54 e :=
  review_iff check_d830d133f043_54 e
example : tests check_d830d133f043_54 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第十八条（节选）　修缮涉及主体结构和历史风貌的，应当事先向县（市、区）文化旅游主管部门报告，接受其指导和监督。
条件履责分支核对
-/
def check_a7216d840af1_18 : Rule := ⟨"修缮涉及主体结构和历史风貌的", .caseFact, "", .duty, "事先向县（市、区）文化旅游主管部门报告，接受其指导和监督"⟩
theorem rule_a7216d840af1_18 (e : Evidence) :
    favorable (review check_a7216d840af1_18 e) ↔ supported check_a7216d840af1_18 e :=
  review_iff check_a7216d840af1_18 e
example : tests check_a7216d840af1_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十条（节选）　本行政区域内的组织或者个人参加省部级以上围棋赛事，符合相关规定的，可以给予补贴。
条件授权分支核对
-/
def check_1c458dddcc82_30 : Rule := ⟨"本行政区域内的组织或者个人参加省部级以上围棋赛事，符合相关规定的", .caseFact, "", .permission, "给予补贴"⟩
theorem rule_1c458dddcc82_30 (e : Evidence) :
    favorable (review check_1c458dddcc82_30 e) ↔ supported check_1c458dddcc82_30 e :=
  review_iff check_1c458dddcc82_30 e
example : tests check_1c458dddcc82_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十七条（节选）　因城乡建设需要，经依法批准改变用途的，应当按照不少于原建筑面积原地重建或者就近建设、置换。
条件履责分支核对
-/
def check_e7d352b9b692_17 : Rule := ⟨"因城乡建设需要，经依法批准改变用途的", .caseFact, "", .duty, "按照不少于原建筑面积原地重建或者就近建设、置换"⟩
theorem rule_e7d352b9b692_17 (e : Evidence) :
    favorable (review check_e7d352b9b692_17 e) ↔ supported check_e7d352b9b692_17 e :=
  review_iff check_e7d352b9b692_17 e
example : tests check_e7d352b9b692_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
