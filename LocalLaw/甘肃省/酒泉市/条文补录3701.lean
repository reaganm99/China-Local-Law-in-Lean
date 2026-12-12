import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_c3732a083d8c_32 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_c3732a083d8c_32 (e : Evidence) :
    favorable (review check_c3732a083d8c_32 e) ↔ supported check_c3732a083d8c_32 e :=
  review_iff check_c3732a083d8c_32 e
example : tests check_c3732a083d8c_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_c3732a083d8c_40 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c3732a083d8c_40 (e : Evidence) :
    favorable (review check_c3732a083d8c_40 e) ↔ supported check_c3732a083d8c_40 e :=
  review_iff check_c3732a083d8c_40 e
example : tests check_c3732a083d8c_40 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六十一条（节选）　市人民代表大会专门委员会在审查中认为市人民政府规章同宪法或者法律相抵触，或者存在合法性问题的，可以向制定机关提出书面审查和研究意见；
条件授权分支核对
-/
def check_c3732a083d8c_61 : Rule := ⟨"市人民代表大会专门委员会在审查中认为市人民政府规章同宪法或者法律相抵触，或者存在合法性问题的", .caseFact, "", .permission, "向制定机关提出书面审查和研究意见"⟩
theorem rule_c3732a083d8c_61 (e : Evidence) :
    favorable (review check_c3732a083d8c_61 e) ↔ supported check_c3732a083d8c_61 e :=
  review_iff check_c3732a083d8c_61 e
example : tests check_c3732a083d8c_61 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第二十六条（节选）　夜间行驶或者在容易发生危险的路段行驶，以及遇有沙尘、冰雹、雨、雪、雾、结冰等气象条件时，应当降低行驶速度。
当时履责分支核对
-/
def check_dd769864939c_26 : Rule := ⟨"夜间行驶或者在容易发生危险的路段行驶，以及遇有沙尘、冰雹、雨、雪、雾、结冰等气象条件时", .atEvent, "", .duty, "降低行驶速度"⟩
theorem rule_dd769864939c_26 (e : Evidence) :
    favorable (review check_dd769864939c_26 e) ↔ supported check_dd769864939c_26 e :=
  review_iff check_dd769864939c_26 e
example : tests check_dd769864939c_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
