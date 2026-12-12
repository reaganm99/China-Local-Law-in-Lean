import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第四十八条（节选）　拟提请市人大常委会审议通过的地方性法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_79d7e9ae22cb_48 : Rule := ⟨"拟提请市人大常委会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_79d7e9ae22cb_48 (e : Evidence) :
    favorable (review check_79d7e9ae22cb_48 e) ↔ supported check_79d7e9ae22cb_48 e :=
  review_iff check_79d7e9ae22cb_48 e
example : tests check_79d7e9ae22cb_48 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第八条（节选）　市、县（市、区）人民政府在编制国土空间规划时，应当按照人均用地不少于0.1平方米的标准分区分级规划养老服务设施，并根据本地经济社会发展水平和养老服务需求等情况逐步提高标准。
当时履责分支核对
-/
def check_05e5cb713eb2_8 : Rule := ⟨"市、县（市、区）人民政府在编制国土空间规划时", .atEvent, "", .duty, "按照人均用地不少于0.1平方米的标准分区分级规划养老服务设施，并根据本地经济社会发展水平和养老服务需求等情况逐步提高标准"⟩
theorem rule_05e5cb713eb2_8 (e : Evidence) :
    favorable (review check_05e5cb713eb2_8 e) ↔ supported check_05e5cb713eb2_8 e :=
  review_iff check_05e5cb713eb2_8 e
example : tests check_05e5cb713eb2_8 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第二十八条（节选）　在开展城市管理综合行政执法专项行动时，城市综合管理部门与相关部门需要协助的，应当在职责范围内予以相互协助。
条件履责分支核对
-/
def check_41f9608dc501_28 : Rule := ⟨"在开展城市管理综合行政执法专项行动时，城市综合管理部门与相关部门需要协助的", .caseFact, "", .duty, "在职责范围内予以相互协助"⟩
theorem rule_41f9608dc501_28 (e : Evidence) :
    favorable (review check_41f9608dc501_28 e) ↔ supported check_41f9608dc501_28 e :=
  review_iff check_41f9608dc501_28 e
example : tests check_41f9608dc501_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第四十五条（节选）　城市综合管理部门及其工作人员违法行使职权，对公民、法人或者其他组织合法权益造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_41f9608dc501_45 : Rule := ⟨"城市综合管理部门及其工作人员违法行使职权，对公民、法人或者其他组织合法权益造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_41f9608dc501_45 (e : Evidence) :
    favorable (review check_41f9608dc501_45 e) ↔ supported check_41f9608dc501_45 e :=
  review_iff check_41f9608dc501_45 e
example : tests check_41f9608dc501_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
