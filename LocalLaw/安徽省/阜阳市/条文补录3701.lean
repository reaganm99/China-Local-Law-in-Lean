import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第六条（节选）　由政府法制工作机构或者政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_e41234da860d_6 : Rule := ⟨"由政府法制工作机构或者政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_e41234da860d_6 (e : Evidence) :
    favorable (review check_e41234da860d_6 e) ↔ supported check_e41234da860d_6 e :=
  review_iff check_e41234da860d_6 e
example : tests check_e41234da860d_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第三十二条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_e41234da860d_32 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_e41234da860d_32 (e : Evidence) :
    favorable (review check_e41234da860d_32 e) ↔ supported check_e41234da860d_32 e :=
  review_iff check_e41234da860d_32 e
example : tests check_e41234da860d_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阜阳市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e
原文节选
第九条（节选）　国民经济和社会发展规划以及城市总体规划的编制、重大建设项目布局涉及地下水开发利用的，应当进行水资源论证，保障经济社会发展与水资源承载能力相适应。
条件履责分支核对
-/
def check_399ec06182be_9 : Rule := ⟨"国民经济和社会发展规划以及城市总体规划的编制、重大建设项目布局涉及地下水开发利用的", .caseFact, "", .duty, "进行水资源论证，保障经济社会发展与水资源承载能力相适应"⟩
theorem rule_399ec06182be_9 (e : Evidence) :
    favorable (review check_399ec06182be_9 e) ↔ supported check_399ec06182be_9 e :=
  review_iff check_399ec06182be_9 e
example : tests check_399ec06182be_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阜阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c
原文节选
第十九条（节选）　建设项目绿化用地面积达不到本条例规定比例的，城乡规划行政主管部门不得审定建设工程项目修建性详细规划。
条件禁令分支核对
-/
def check_a46551985046_19 : Rule := ⟨"建设项目绿化用地面积达不到本条例规定比例的", .caseFact, "城乡规划行政主管部门", .ban, "审定建设工程项目修建性详细规划"⟩
theorem rule_a46551985046_19 (e : Evidence) :
    favorable (review check_a46551985046_19 e) ↔ supported check_a46551985046_19 e :=
  review_iff check_a46551985046_19 e
example : tests check_a46551985046_19 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第八条（节选）　旧城区已建成的瓶组站、小区气化站，燃气经营许可期满后，应当停止使用。
事后履责分支核对
-/
def check_20b1da958355_8 : Rule := ⟨"旧城区已建成的瓶组站、小区气化站，燃气经营许可期满后", .after, "", .duty, "停止使用"⟩
theorem rule_20b1da958355_8 (e : Evidence) :
    favorable (review check_20b1da958355_8 e) ↔ supported check_20b1da958355_8 e :=
  review_iff check_20b1da958355_8 e
example : tests check_20b1da958355_8 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
