import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第七十条（节选）　市人民代表大会法制委员会和有关的专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的，应当提出处理意见。
条件履责分支核对
-/
def check_de3dc0281809_70 : Rule := ⟨"市人民代表大会法制委员会和有关的专门委员会审议地方性法规案时，认为需要修改或者废止其他地方性法规相关规定的", .caseFact, "", .duty, "提出处理意见"⟩
theorem rule_de3dc0281809_70 (e : Evidence) :
    favorable (review check_de3dc0281809_70 e) ↔ supported check_de3dc0281809_70 e :=
  review_iff check_de3dc0281809_70 e
example : tests check_de3dc0281809_70 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《滨州市城区道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
原文节选
第三十二条（节选）　从事道路及附属设施养护维修和作业的专用车辆在城区道路行驶时，应当使用统一标志，停车作业时设置必要的警示标志，确保交通安全。
当时履责分支核对
-/
def check_ab4a4b09ee0a_32 : Rule := ⟨"从事道路及附属设施养护维修和作业的专用车辆在城区道路行驶时", .atEvent, "", .duty, "使用统一标志，停车作业时设置必要的警示标志，确保交通安全"⟩
theorem rule_ab4a4b09ee0a_32 (e : Evidence) :
    favorable (review check_ab4a4b09ee0a_32 e) ↔ supported check_ab4a4b09ee0a_32 e :=
  review_iff check_ab4a4b09ee0a_32 e
example : tests check_ab4a4b09ee0a_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第三十三条（节选）　既有建（构）筑物不符合城市景观风貌控制和引导要求的，市、县（市、区）人民政府应当结合城市更新，依法有序改造。
条件履责分支核对
-/
def check_6b1adc7dcc75_33 : Rule := ⟨"既有建（构）筑物不符合城市景观风貌控制和引导要求的", .caseFact, "市、县（市、区）人民政府", .duty, "结合城市更新，依法有序改造"⟩
theorem rule_6b1adc7dcc75_33 (e : Evidence) :
    favorable (review check_6b1adc7dcc75_33 e) ↔ supported check_6b1adc7dcc75_33 e :=
  review_iff check_6b1adc7dcc75_33 e
example : tests check_6b1adc7dcc75_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第二十五条（节选）　市、县（区）人民政府已经批准的建设项目，不符合海岸带生态保护与利用专项规划要求的，应当依法逐步迁出，并给予适当补偿。
条件履责分支核对
-/
def check_f21cdff5701b_25 : Rule := ⟨"市、县（区）人民政府已经批准的建设项目，不符合海岸带生态保护与利用专项规划要求的", .caseFact, "", .duty, "依法逐步迁出，并给予适当补偿"⟩
theorem rule_f21cdff5701b_25 (e : Evidence) :
    favorable (review check_f21cdff5701b_25 e) ↔ supported check_f21cdff5701b_25 e :=
  review_iff check_f21cdff5701b_25 e
example : tests check_f21cdff5701b_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
