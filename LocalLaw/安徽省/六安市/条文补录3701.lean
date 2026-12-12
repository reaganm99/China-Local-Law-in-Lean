import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第五条（节选）　由政府法制工作机构或者政府有关部门组织起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_db41dffc243e_5 : Rule := ⟨"由政府法制工作机构或者政府有关部门组织起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_db41dffc243e_5 (e : Evidence) :
    favorable (review check_db41dffc243e_5 e) ↔ supported check_db41dffc243e_5 e :=
  review_iff check_db41dffc243e_5 e
example : tests check_db41dffc243e_5 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《六安市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc507b69534b
原文节选
第三十六条（节选）　城市管理行政执法部门及其工作人员行使职权，侵犯公民、法人或者其他组织合法权益，造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_dd412df72c76_36 : Rule := ⟨"城市管理行政执法部门及其工作人员行使职权，侵犯公民、法人或者其他组织合法权益，造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_dd412df72c76_36 (e : Evidence) :
    favorable (review check_dd412df72c76_36 e) ↔ supported check_dd412df72c76_36 e :=
  review_iff check_dd412df72c76_36 e
example : tests check_dd412df72c76_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第三十九条（节选）　新建物业交付时，建设单位委托物业服务企业办理交付手续的，物业服务企业不得以物业费收取为由拒绝业主验房。
条件禁令分支核对
-/
def check_f884e4c798b8_39 : Rule := ⟨"新建物业交付时，建设单位委托物业服务企业办理交付手续的", .caseFact, "物业服务企业", .ban, "以物业费收取为由拒绝业主验房"⟩
theorem rule_f884e4c798b8_39 (e : Evidence) :
    favorable (review check_f884e4c798b8_39 e) ↔ supported check_f884e4c798b8_39 e :=
  review_iff check_f884e4c798b8_39 e
example : tests check_f884e4c798b8_39 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
