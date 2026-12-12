import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十二条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决或者决定提请自治州人民代表大会审议表决。
条件授权分支核对
-/
def check_73c48b1aaf1b_32 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决或者决定提请自治州人民代表大会审议表决"⟩
theorem rule_73c48b1aaf1b_32 (e : Evidence) :
    favorable (review check_73c48b1aaf1b_32 e) ↔ supported check_73c48b1aaf1b_32 e :=
  review_iff check_73c48b1aaf1b_32 e
example : tests check_73c48b1aaf1b_32 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第三十四条（节选）　常务委员会审议法规案时，提案人或者起草单位应当派人听取意见，回答询问。
当时履责分支核对
-/
def check_73c48b1aaf1b_34 : Rule := ⟨"常务委员会审议法规案时", .atEvent, "提案人或者起草单位", .duty, "派人听取意见，回答询问"⟩
theorem rule_73c48b1aaf1b_34 (e : Evidence) :
    favorable (review check_73c48b1aaf1b_34 e) ↔ supported check_73c48b1aaf1b_34 e :=
  review_iff check_73c48b1aaf1b_34 e
example : tests check_73c48b1aaf1b_34 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十八条（节选）　自治州各级国家机关、人民团体、企事业单位和其他组织，受理使用藏语言文字的公民来信来访、投诉建议、行政复议申请时，应当使用藏语言文字进行答复。
当时履责分支核对
-/
def check_13bff76714e9_18 : Rule := ⟨"自治州各级国家机关、人民团体、企事业单位和其他组织，受理使用藏语言文字的公民来信来访、投诉建议、行政复议申请时", .atEvent, "", .duty, "使用藏语言文字进行答复"⟩
theorem rule_13bff76714e9_18 (e : Evidence) :
    favorable (review check_13bff76714e9_18 e) ↔ supported check_13bff76714e9_18 e :=
  review_iff check_13bff76714e9_18 e
example : tests check_13bff76714e9_18 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
