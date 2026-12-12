import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第三十一条（节选）　列入常务委员会会议议程的法规案，调整事项较为单一或者部分修改的法规案、废止的法规案，各方面意见比较一致的，可以经一次常务委员会会议审议即交付表决。
条件授权分支核对
-/
def check_c1a3abfdb4f8_31 : Rule := ⟨"列入常务委员会会议议程的法规案，调整事项较为单一或者部分修改的法规案、废止的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经一次常务委员会会议审议即交付表决"⟩
theorem rule_c1a3abfdb4f8_31 (e : Evidence) :
    favorable (review check_c1a3abfdb4f8_31 e) ↔ supported check_c1a3abfdb4f8_31 e :=
  review_iff check_c1a3abfdb4f8_31 e
example : tests check_c1a3abfdb4f8_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台的时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_c1a3abfdb4f8_41 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台的时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c1a3abfdb4f8_41 (e : Evidence) :
    favorable (review check_c1a3abfdb4f8_41 e) ↔ supported check_c1a3abfdb4f8_41 e :=
  review_iff check_c1a3abfdb4f8_41 e
example : tests check_c1a3abfdb4f8_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《固原市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a239c2c1150
原文节选
第十八条（节选）　市人民政府和清水河流域县（区）人民政府及其有关部门在制定涉及清水河流域保护的政策、编制规划时，应当加强与吴忠市、中卫市同级人民政府及有关部门的沟通协调，协同推进清水河流域生态保护。
当时履责分支核对
-/
def check_d2570a9d85b9_18 : Rule := ⟨"市人民政府和清水河流域县（区）人民政府及其有关部门在制定涉及清水河流域保护的政策、编制规划时", .atEvent, "", .duty, "加强与吴忠市、中卫市同级人民政府及有关部门的沟通协调，协同推进清水河流域生态保护"⟩
theorem rule_d2570a9d85b9_18 (e : Evidence) :
    favorable (review check_d2570a9d85b9_18 e) ↔ supported check_d2570a9d85b9_18 e :=
  review_iff check_d2570a9d85b9_18 e
example : tests check_d2570a9d85b9_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第十二条（节选）　单位或者个人认为红色文化遗址未列入保护名录的，可以向当地文化行政主管部门提出建议，并提供相关依据。
条件授权分支核对
-/
def check_131dc940e8c6_12 : Rule := ⟨"单位或者个人认为红色文化遗址未列入保护名录的", .caseFact, "", .permission, "向当地文化行政主管部门提出建议，并提供相关依据"⟩
theorem rule_131dc940e8c6_12 (e : Evidence) :
    favorable (review check_131dc940e8c6_12 e) ↔ supported check_131dc940e8c6_12 e :=
  review_iff check_131dc940e8c6_12 e
example : tests check_131dc940e8c6_12 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《固原市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36d6f28a64f3
原文节选
第三十六条（节选）　制作电影、电视、广告以及其他使用红色文化遗址和史料的，应当征得红色文化遗址保护责任人同意，尊重历史事实。
条件履责分支核对
-/
def check_131dc940e8c6_36 : Rule := ⟨"制作电影、电视、广告以及其他使用红色文化遗址和史料的", .caseFact, "", .duty, "征得红色文化遗址保护责任人同意，尊重历史事实"⟩
theorem rule_131dc940e8c6_36 (e : Evidence) :
    favorable (review check_131dc940e8c6_36 e) ↔ supported check_131dc940e8c6_36 e :=
  review_iff check_131dc940e8c6_36 e
example : tests check_131dc940e8c6_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
