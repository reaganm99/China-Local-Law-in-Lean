import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第二十七条（节选）　向自治州人民代表大会提出的法规案，在自治州人民代表大会闭会期间，可以先向自治州人民代表大会常务委员会提出；
期间授权分支核对
-/
def check_ff1f610a09ca_27 : Rule := ⟨"向自治州人民代表大会提出的法规案，在自治州人民代表大会闭会期间", .during, "", .permission, "先向自治州人民代表大会常务委员会提出"⟩
theorem rule_ff1f610a09ca_27 (e : Evidence) :
    favorable (review check_ff1f610a09ca_27 e) ↔ supported check_ff1f610a09ca_27 e :=
  review_iff check_ff1f610a09ca_27 e
example : tests check_ff1f610a09ca_27 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第三十四条（节选）　自治州人民代表大会举行会议时，自治州人民代表大会常务委员会、自治州人民政府、自治州中级人民法院、自治州人民检察院向会议提出的工作报告，经会议审议后，应当作出相应的决议。
事后履责分支核对
-/
def check_ff1f610a09ca_34 : Rule := ⟨"自治州人民代表大会举行会议时，自治州人民代表大会常务委员会、自治州人民政府、自治州中级人民法院、自治州人民检察院向会议提出的工作报告，经会议审议后", .after, "", .duty, "作出相应的决议"⟩
theorem rule_ff1f610a09ca_34 (e : Evidence) :
    favorable (review check_ff1f610a09ca_34 e) ↔ supported check_ff1f610a09ca_34 e :=
  review_iff check_ff1f610a09ca_34 e
example : tests check_ff1f610a09ca_34 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第三十五条（节选）　自治州人民代表大会会议举行的三十日前，自治州人民政府有关部门应当将自治州国民经济和社会发展计划及计划执行情况、自治州预算及预算执行情况的主要内容提交自治州人民代表大会财政经济委员会进行初步审查。
事前履责分支核对
-/
def check_ff1f610a09ca_35 : Rule := ⟨"自治州人民代表大会会议举行的三十日前", .before, "自治州人民政府有关部门", .duty, "将自治州国民经济和社会发展计划及计划执行情况、自治州预算及预算执行情况的主要内容提交自治州人民代表大会财政经济委员会进行初步审查"⟩
theorem rule_ff1f610a09ca_35 (e : Evidence) :
    favorable (review check_ff1f610a09ca_35 e) ↔ supported check_ff1f610a09ca_35 e :=
  review_iff check_ff1f610a09ca_35 e
example : tests check_ff1f610a09ca_35 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
原文节选
第四十八条（节选）　各代表团全体会议审议议案和有关报告时，有关部门应当派负责人员到会，听取意见，对代表提出的询问作出说明。
当时履责分支核对
-/
def check_ff1f610a09ca_48 : Rule := ⟨"各代表团全体会议审议议案和有关报告时", .atEvent, "有关部门", .duty, "派负责人员到会，听取意见，对代表提出的询问作出说明"⟩
theorem rule_ff1f610a09ca_48 (e : Evidence) :
    favorable (review check_ff1f610a09ca_48 e) ↔ supported check_ff1f610a09ca_48 e :=
  review_iff check_ff1f610a09ca_48 e
example : tests check_ff1f610a09ca_48 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11
原文节选
第六条（节选）　自治州人民政府、铁门关市人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时，应当报告博斯腾湖水环境质量情况，依法接受监督。
当时履责分支核对
-/
def check_a6f8fc744702_6 : Rule := ⟨"自治州人民政府、铁门关市人民政府每年向本级人民代表大会或者人民代表大会常务委员会报告环境状况和环境保护目标完成情况时", .atEvent, "", .duty, "报告博斯腾湖水环境质量情况，依法接受监督"⟩
theorem rule_a6f8fc744702_6 (e : Evidence) :
    favorable (review check_a6f8fc744702_6 e) ↔ supported check_a6f8fc744702_6 e :=
  review_iff check_a6f8fc744702_6 e
example : tests check_a6f8fc744702_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
