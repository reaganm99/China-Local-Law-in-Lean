import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第二十条（节选）　法规案调整事项较为单一或者仅作部分修改的，各方面意见比较一致的，可以经过一次常务委员会会议审议后即交付表决。
条件授权分支核对
-/
def check_3315e9bdf69c_20 : Rule := ⟨"法规案调整事项较为单一或者仅作部分修改的，各方面意见比较一致的", .caseFact, "", .permission, "经过一次常务委员会会议审议后即交付表决"⟩
theorem rule_3315e9bdf69c_20 (e : Evidence) :
    favorable (review check_3315e9bdf69c_20 e) ↔ supported check_3315e9bdf69c_20 e :=
  review_iff check_3315e9bdf69c_20 e
example : tests check_3315e9bdf69c_20 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第十八条（节选）　国家机关工作人员在城乡规划监察工作中违反本条例有关规定，玩忽职守、滥用职权、徇私舞弊的，应当由有关机关依法依纪给予处理。
条件履责分支核对
-/
def check_238cbec332b4_18 : Rule := ⟨"国家机关工作人员在城乡规划监察工作中违反本条例有关规定，玩忽职守、滥用职权、徇私舞弊的", .caseFact, "", .duty, "由有关机关依法依纪给予处理"⟩
theorem rule_238cbec332b4_18 (e : Evidence) :
    favorable (review check_238cbec332b4_18 e) ↔ supported check_238cbec332b4_18 e :=
  review_iff check_238cbec332b4_18 e
example : tests check_238cbec332b4_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第十五条（节选）　违反法律法规规定，造成黑土地面积减少、质量下降、功能退化或者生态环境损害的，应当依法治理修复、赔偿损失。
条件履责分支核对
-/
def check_fb7463be5e37_15 : Rule := ⟨"违反法律法规规定，造成黑土地面积减少、质量下降、功能退化或者生态环境损害的", .caseFact, "", .duty, "依法治理修复、赔偿损失"⟩
theorem rule_fb7463be5e37_15 (e : Evidence) :
    favorable (review check_fb7463be5e37_15 e) ↔ supported check_fb7463be5e37_15 e :=
  review_iff check_fb7463be5e37_15 e
example : tests check_fb7463be5e37_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
