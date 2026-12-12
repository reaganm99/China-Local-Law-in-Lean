import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第六条（节选）　由政府法制工作机构或者政府有关部门牵头起草法规的，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的调研、讨论、论证，提出意见和建议。
条件履责分支核对
-/
def check_abeffa6fad7c_6 : Rule := ⟨"由政府法制工作机构或者政府有关部门牵头起草法规的", .caseFact, "市人民代表大会有关专门委员会和常务委员会有关工作机构", .duty, "提前参与有关问题的调研、讨论、论证，提出意见和建议"⟩
theorem rule_abeffa6fad7c_6 (e : Evidence) :
    favorable (review check_abeffa6fad7c_6 e) ↔ supported check_abeffa6fad7c_6 e :=
  review_iff check_abeffa6fad7c_6 e
example : tests check_abeffa6fad7c_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第三十条（节选）　法规部分条文被修改或者废止的，应当公布修改或者废止的决定，并同时公布新的法规文本。
条件履责分支核对
-/
def check_abeffa6fad7c_30 : Rule := ⟨"法规部分条文被修改或者废止的", .caseFact, "", .duty, "公布修改或者废止的决定，并同时公布新的法规文本"⟩
theorem rule_abeffa6fad7c_30 (e : Evidence) :
    favorable (review check_abeffa6fad7c_30 e) ↔ supported check_abeffa6fad7c_30 e :=
  review_iff check_abeffa6fad7c_30 e
example : tests check_abeffa6fad7c_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第十三条（节选）　物业管理区域内业主人数较多的，可以以幢、单元或者楼层等为单位，推选业主代表参加业主大会会议。
条件授权分支核对
-/
def check_dab41733de86_13 : Rule := ⟨"物业管理区域内业主人数较多的", .caseFact, "", .permission, "以幢、单元或者楼层等为单位，推选业主代表参加业主大会会议"⟩
theorem rule_dab41733de86_13 (e : Evidence) :
    favorable (review check_dab41733de86_13 e) ↔ supported check_dab41733de86_13 e :=
  review_iff check_dab41733de86_13 e
example : tests check_dab41733de86_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第二十二条（节选）　业主委员会委员集体书面辞职的，应当协助乡镇人民政府、街道办事处和业主建立筹备组召开业主大会，重新选举产生新的业主委员会。
条件履责分支核对
-/
def check_dab41733de86_22 : Rule := ⟨"业主委员会委员集体书面辞职的", .caseFact, "", .duty, "协助乡镇人民政府、街道办事处和业主建立筹备组召开业主大会，重新选举产生新的业主委员会"⟩
theorem rule_dab41733de86_22 (e : Evidence) :
    favorable (review check_dab41733de86_22 e) ↔ supported check_dab41733de86_22 e :=
  review_iff check_dab41733de86_22 e
example : tests check_dab41733de86_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第四十条（节选）　因客观条件无法设置集中停放、充电场所的，物业服务企业或者其他管理人应当加强日常管理，做好巡查、检查工作。
条件履责分支核对
-/
def check_48202f8019e7_40 : Rule := ⟨"因客观条件无法设置集中停放、充电场所的", .caseFact, "物业服务企业或者其他管理人", .duty, "加强日常管理，做好巡查、检查工作"⟩
theorem rule_48202f8019e7_40 (e : Evidence) :
    favorable (review check_48202f8019e7_40 e) ↔ supported check_48202f8019e7_40 e :=
  review_iff check_48202f8019e7_40 e
example : tests check_48202f8019e7_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第十四条（节选）　住宅电梯维修养护费用，电梯使用单位是物业服务企业的，应当按照规定在物业服务费中列支。
条件履责分支核对
-/
def check_4bb4480c8135_14 : Rule := ⟨"住宅电梯维修养护费用，电梯使用单位是物业服务企业的", .caseFact, "", .duty, "按照规定在物业服务费中列支"⟩
theorem rule_4bb4480c8135_14 (e : Evidence) :
    favorable (review check_4bb4480c8135_14 e) ↔ supported check_4bb4480c8135_14 e :=
  review_iff check_4bb4480c8135_14 e
example : tests check_4bb4480c8135_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
