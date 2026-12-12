import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第四十二条（节选）　列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_66e50e816a9c_42 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_66e50e816a9c_42 (e : Evidence) :
    favorable (review check_66e50e816a9c_42 e) ↔ supported check_66e50e816a9c_42 e :=
  review_iff check_66e50e816a9c_42 e
example : tests check_66e50e816a9c_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第五十一条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_66e50e816a9c_51 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_66e50e816a9c_51 (e : Evidence) :
    favorable (review check_66e50e816a9c_51 e) ↔ supported check_66e50e816a9c_51 e :=
  review_iff check_66e50e816a9c_51 e
example : tests check_66e50e816a9c_51 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十八条（节选）　森林火灾扑灭后，当地人民政府森林防火指挥机构应当组织火灾扑救队伍对火灾现场进行全面检查，清理余火，并留有足够人员24小时看守。
事后履责分支核对
-/
def check_05dff3cf953a_18 : Rule := ⟨"森林火灾扑灭后", .after, "当地人民政府森林防火指挥机构", .duty, "组织火灾扑救队伍对火灾现场进行全面检查，清理余火，并留有足够人员24小时看守"⟩
theorem rule_05dff3cf953a_18 (e : Evidence) :
    favorable (review check_05dff3cf953a_18 e) ↔ supported check_05dff3cf953a_18 e :=
  review_iff check_05dff3cf953a_18 e
example : tests check_05dff3cf953a_18 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
