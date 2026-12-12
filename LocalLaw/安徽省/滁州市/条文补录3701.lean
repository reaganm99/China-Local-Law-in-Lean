import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第六条（节选）　由政府法制工作机构或者政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_9138bc4f11fe_6 : Rule := ⟨"由政府法制工作机构或者政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_9138bc4f11fe_6 (e : Evidence) :
    favorable (review check_9138bc4f11fe_6 e) ↔ supported check_9138bc4f11fe_6 e :=
  review_iff check_9138bc4f11fe_6 e
example : tests check_9138bc4f11fe_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文节选
第三十条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_9138bc4f11fe_30 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_9138bc4f11fe_30 (e : Evidence) :
    favorable (review check_9138bc4f11fe_30 e) ↔ supported check_9138bc4f11fe_30 e :=
  review_iff check_9138bc4f11fe_30 e
example : tests check_9138bc4f11fe_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第四十条（节选）　确需实施行政强制的，应当限定在所必需的范围内，尽可能减少对市场主体正常生产经营活动的影响。
条件履责分支核对
-/
def check_3a4a2cfe2c46_40 : Rule := ⟨"确需实施行政强制的", .caseFact, "", .duty, "限定在所必需的范围内，尽可能减少对市场主体正常生产经营活动的影响"⟩
theorem rule_3a4a2cfe2c46_40 (e : Evidence) :
    favorable (review check_3a4a2cfe2c46_40 e) ↔ supported check_3a4a2cfe2c46_40 e :=
  review_iff check_3a4a2cfe2c46_40 e
example : tests check_3a4a2cfe2c46_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第十一条（节选）　验收合格后，县（市、区）人民政府农业农村主管部门应当对项目建档立册、上图入库，在项目区设立竣工验收项目公示标牌。
事后履责分支核对
-/
def check_3e5cfa2a25a7_11 : Rule := ⟨"验收合格后", .after, "县（市、区）人民政府农业农村主管部门", .duty, "对项目建档立册、上图入库，在项目区设立竣工验收项目公示标牌"⟩
theorem rule_3e5cfa2a25a7_11 (e : Evidence) :
    favorable (review check_3e5cfa2a25a7_11 e) ↔ supported check_3e5cfa2a25a7_11 e :=
  review_iff check_3e5cfa2a25a7_11 e
example : tests check_3e5cfa2a25a7_11 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
