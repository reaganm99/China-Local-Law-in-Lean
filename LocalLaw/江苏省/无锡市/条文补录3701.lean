import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第十四条（节选）　协商代表空缺或者因故不能履行职责的，应当在协商开始十五日前按照本条例规定产生新的协商代表。
条件履责分支核对
-/
def check_6678eb062d16_14 : Rule := ⟨"协商代表空缺或者因故不能履行职责的", .caseFact, "", .duty, "在协商开始十五日前按照本条例规定产生新的协商代表"⟩
theorem rule_6678eb062d16_14 (e : Evidence) :
    favorable (review check_6678eb062d16_14 e) ↔ supported check_6678eb062d16_14 e :=
  review_iff check_6678eb062d16_14 e
example : tests check_6678eb062d16_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第三十七条（节选）　企业违反本条例规定的，地方总工会可以发出《劳动法律监督整改意见书》，要求企业予以改正；
条件授权分支核对
-/
def check_6678eb062d16_37 : Rule := ⟨"企业违反本条例规定的", .caseFact, "地方总工会", .permission, "发出《劳动法律监督整改意见书》，要求企业予以改正"⟩
theorem rule_6678eb062d16_37 (e : Evidence) :
    favorable (review check_6678eb062d16_37 e) ↔ supported check_6678eb062d16_37 e :=
  review_iff check_6678eb062d16_37 e
example : tests check_6678eb062d16_37 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第四十四条（节选）　工程建设项目竣工实施限时联合验收的，应当统一验收图纸和验收标准，统一出具验收意见。
条件履责分支核对
-/
def check_fdb5285a6d90_44 : Rule := ⟨"工程建设项目竣工实施限时联合验收的", .caseFact, "", .duty, "统一验收图纸和验收标准，统一出具验收意见"⟩
theorem rule_fdb5285a6d90_44 (e : Evidence) :
    favorable (review check_fdb5285a6d90_44 e) ↔ supported check_fdb5285a6d90_44 e :=
  review_iff check_fdb5285a6d90_44 e
example : tests check_fdb5285a6d90_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第十三条（节选）　分期开发、分期交付使用的建设项目，在公共交通设施建成前，应当根据需要设置过渡设施。
事前履责分支核对
-/
def check_2d1b19d5a5cd_13 : Rule := ⟨"分期开发、分期交付使用的建设项目，在公共交通设施建成前", .before, "", .duty, "根据需要设置过渡设施"⟩
theorem rule_2d1b19d5a5cd_13 (e : Evidence) :
    favorable (review check_2d1b19d5a5cd_13 e) ↔ supported check_2d1b19d5a5cd_13 e :=
  review_iff check_2d1b19d5a5cd_13 e
example : tests check_2d1b19d5a5cd_13 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第二十五条（节选）　因工程建设等活动需要拆除、迁移、改动城市照明设施，或者施工可能影响城市照明设施安全、正常运行的，建设单位应当于施工前征得城市照明管理机构同意。
条件履责分支核对
-/
def check_40e31bcb6950_25 : Rule := ⟨"因工程建设等活动需要拆除、迁移、改动城市照明设施，或者施工可能影响城市照明设施安全、正常运行的", .caseFact, "建设单位", .duty, "于施工前征得城市照明管理机构同意"⟩
theorem rule_40e31bcb6950_25 (e : Evidence) :
    favorable (review check_40e31bcb6950_25 e) ↔ supported check_40e31bcb6950_25 e :=
  review_iff check_40e31bcb6950_25 e
example : tests check_40e31bcb6950_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十七条（节选）　提供智能服务的，应当尊重老年人的习惯和选择权，保留并完善传统服务方式。
条件履责分支核对
-/
def check_61d4f2868fa2_27 : Rule := ⟨"提供智能服务的", .caseFact, "", .duty, "尊重老年人的习惯和选择权，保留并完善传统服务方式"⟩
theorem rule_61d4f2868fa2_27 (e : Evidence) :
    favorable (review check_61d4f2868fa2_27 e) ↔ supported check_61d4f2868fa2_27 e :=
  review_iff check_61d4f2868fa2_27 e
example : tests check_61d4f2868fa2_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
