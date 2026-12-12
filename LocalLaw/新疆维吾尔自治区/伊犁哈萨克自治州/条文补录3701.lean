import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十一条（节选）　拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_de809fdb6188_31 : Rule := ⟨"拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_de809fdb6188_31 (e : Evidence) :
    favorable (review check_de809fdb6188_31 e) ↔ supported check_de809fdb6188_31 e :=
  review_iff check_de809fdb6188_31 e
example : tests check_de809fdb6188_31 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第九条（节选）　自治州人民代表大会会议举行前，州人民代表大会常务委员会、州人民政府、自治区高级人民法院伊犁州分院、州人民检察院应当通过多种形式征求代表对工作报告的意见。
事前履责分支核对
-/
def check_e565cc57b887_9 : Rule := ⟨"自治州人民代表大会会议举行前", .before, "州人民代表大会常务委员会、州人民政府、自治区高级人民法院伊犁州分院、州人民检察院", .duty, "通过多种形式征求代表对工作报告的意见"⟩
theorem rule_e565cc57b887_9 (e : Evidence) :
    favorable (review check_e565cc57b887_9 e) ↔ supported check_e565cc57b887_9 e :=
  review_iff check_e565cc57b887_9 e
example : tests check_e565cc57b887_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第三十四条（节选）　自治州人民代表大会举行会议时，州人民代表大会常务委员会、州人民政府、自治区高级人民法院伊犁州分院、州人民检察院向会议提出的工作报告，经会议审议后，应当作出相应的决议。
事后履责分支核对
-/
def check_e565cc57b887_34 : Rule := ⟨"自治州人民代表大会举行会议时，州人民代表大会常务委员会、州人民政府、自治区高级人民法院伊犁州分院、州人民检察院向会议提出的工作报告，经会议审议后", .after, "", .duty, "作出相应的决议"⟩
theorem rule_e565cc57b887_34 (e : Evidence) :
    favorable (review check_e565cc57b887_34 e) ↔ supported check_e565cc57b887_34 e :=
  review_iff check_e565cc57b887_34 e
example : tests check_e565cc57b887_34 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
