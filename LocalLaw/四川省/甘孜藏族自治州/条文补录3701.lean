import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第三十一条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_a74a7de74706_31 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_a74a7de74706_31 (e : Evidence) :
    favorable (review check_a74a7de74706_31 e) ↔ supported check_a74a7de74706_31 e :=
  review_iff check_a74a7de74706_31 e
example : tests check_a74a7de74706_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文节选
第四十二条（节选）　在自治州人民代表大会或者常务委员会会议审议表决两个月前，应当将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作机构征询意见，将自治条例、单行条例草案送省人民代表大会民族宗教委员会征询意见。
事前履责分支核对
-/
def check_a74a7de74706_42 : Rule := ⟨"在自治州人民代表大会或者常务委员会会议审议表决两个月前", .before, "", .duty, "将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作机构征询意见，将自治条例、单行条例草案送省人民代表大会民族宗教委员会征询意见"⟩
theorem rule_a74a7de74706_42 (e : Evidence) :
    favorable (review check_a74a7de74706_42 e) ↔ supported check_a74a7de74706_42 e :=
  review_iff check_a74a7de74706_42 e
example : tests check_a74a7de74706_42 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
