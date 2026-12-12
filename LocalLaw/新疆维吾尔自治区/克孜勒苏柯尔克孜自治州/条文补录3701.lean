import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十六条（节选）　拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_f8464127ec6a_36 : Rule := ⟨"拟提请常务委员会会议审议的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、出台时机、实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_f8464127ec6a_36 (e : Evidence) :
    favorable (review check_f8464127ec6a_36 e) ↔ supported check_f8464127ec6a_36 e :=
  review_iff check_f8464127ec6a_36 e
example : tests check_f8464127ec6a_36 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第三十二条（节选）　自治州人民代表大会举行会议时，自治州人民代表大会常务委员会、自治州人民政府、自治州中级人民法院、自治州人民检察院向会议提出的工作报告，经会议审议后，应当作出相应的决议。
事后履责分支核对
-/
def check_073362df1073_32 : Rule := ⟨"自治州人民代表大会举行会议时，自治州人民代表大会常务委员会、自治州人民政府、自治州中级人民法院、自治州人民检察院向会议提出的工作报告，经会议审议后", .after, "", .duty, "作出相应的决议"⟩
theorem rule_073362df1073_32 (e : Evidence) :
    favorable (review check_073362df1073_32 e) ↔ supported check_073362df1073_32 e :=
  review_iff check_073362df1073_32 e
example : tests check_073362df1073_32 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第三十三条（节选）　自治州人民代表大会会议举行的三十日前，自治州人民政府有关部门应当将自治州国民经济和社会发展计划及计划执行情况、自治州预算及预算执行情况的主要内容提交自治州人民代表大会财政经济委员会进行初步审查。
事前履责分支核对
-/
def check_073362df1073_33 : Rule := ⟨"自治州人民代表大会会议举行的三十日前", .before, "自治州人民政府有关部门", .duty, "将自治州国民经济和社会发展计划及计划执行情况、自治州预算及预算执行情况的主要内容提交自治州人民代表大会财政经济委员会进行初步审查"⟩
theorem rule_073362df1073_33 (e : Evidence) :
    favorable (review check_073362df1073_33 e) ↔ supported check_073362df1073_33 e :=
  review_iff check_073362df1073_33 e
example : tests check_073362df1073_33 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第四十七条（节选）　各代表团全体会议审议议案和有关报告时，有关部门应当派负责人员到会，听取意见，对代表提出的询问作出说明。
当时履责分支核对
-/
def check_073362df1073_47 : Rule := ⟨"各代表团全体会议审议议案和有关报告时", .atEvent, "有关部门", .duty, "派负责人员到会，听取意见，对代表提出的询问作出说明"⟩
theorem rule_073362df1073_47 (e : Evidence) :
    favorable (review check_073362df1073_47 e) ↔ supported check_073362df1073_47 e :=
  review_iff check_073362df1073_47 e
example : tests check_073362df1073_47 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
