import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_1d541eeecafa_39 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_1d541eeecafa_39 (e : Evidence) :
    favorable (review check_1d541eeecafa_39 e) ↔ supported check_1d541eeecafa_39 e :=
  review_iff check_1d541eeecafa_39 e
example : tests check_1d541eeecafa_39 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第二条（节选）　自治州行政区域内公民、法人和其他组织在管理、使用各民族语言文字时，应当遵守本条例。
当时履责分支核对
-/
def check_31e098dac39d_2 : Rule := ⟨"自治州行政区域内公民、法人和其他组织在管理、使用各民族语言文字时", .atEvent, "", .duty, "遵守本条例"⟩
theorem rule_31e098dac39d_2 (e : Evidence) :
    favorable (review check_31e098dac39d_2 e) ↔ supported check_31e098dac39d_2 e :=
  review_iff check_31e098dac39d_2 e
example : tests check_31e098dac39d_2 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
