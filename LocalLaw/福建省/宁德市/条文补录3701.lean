import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二十四条（节选）　毗邻三都澳海域的工业小区、宾馆、饭店、旅游场所产生的污水，其所在区域未建污水集中处理设施的，应当自行设置污水处理设施进行处理，达标排放。
条件履责分支核对
-/
def check_a22f20a4fa58_24 : Rule := ⟨"毗邻三都澳海域的工业小区、宾馆、饭店、旅游场所产生的污水，其所在区域未建污水集中处理设施的", .caseFact, "", .duty, "自行设置污水处理设施进行处理，达标排放"⟩
theorem rule_a22f20a4fa58_24 (e : Evidence) :
    favorable (review check_a22f20a4fa58_24 e) ↔ supported check_a22f20a4fa58_24 e :=
  review_iff check_a22f20a4fa58_24 e
example : tests check_a22f20a4fa58_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第三十条（节选）　列入常务委员会会议议程的法规案，各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件授权分支核对
-/
def check_be098a8d2e5b_30 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面意见比较一致的", .caseFact, "", .permission, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_be098a8d2e5b_30 (e : Evidence) :
    favorable (review check_be098a8d2e5b_30 e) ↔ supported check_be098a8d2e5b_30 e :=
  review_iff check_be098a8d2e5b_30 e
example : tests check_be098a8d2e5b_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十六条（节选）　在住宅楼内使用家用电器、乐器、娱乐设施、体育器械或者进行其他室内活动时，应当控制音量或者采取其他有效措施，防止噪声污染。
当时履责分支核对
-/
def check_b1ed619d3fc4_26 : Rule := ⟨"在住宅楼内使用家用电器、乐器、娱乐设施、体育器械或者进行其他室内活动时", .atEvent, "", .duty, "控制音量或者采取其他有效措施，防止噪声污染"⟩
theorem rule_b1ed619d3fc4_26 (e : Evidence) :
    favorable (review check_b1ed619d3fc4_26 e) ↔ supported check_b1ed619d3fc4_26 e :=
  review_iff check_b1ed619d3fc4_26 e
example : tests check_b1ed619d3fc4_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第二十七条（节选）　从事宠物经营活动或者家庭饲养宠物的，应当采取有效措施，防止产生噪声干扰他人正常生活。
条件履责分支核对
-/
def check_b1ed619d3fc4_27 : Rule := ⟨"从事宠物经营活动或者家庭饲养宠物的", .caseFact, "", .duty, "采取有效措施，防止产生噪声干扰他人正常生活"⟩
theorem rule_b1ed619d3fc4_27 (e : Evidence) :
    favorable (review check_b1ed619d3fc4_27 e) ↔ supported check_b1ed619d3fc4_27 e :=
  review_iff check_b1ed619d3fc4_27 e
example : tests check_b1ed619d3fc4_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第二十一条（节选）　幼儿园园内建筑因安全问题或者幼儿园发展需要拆除在原址重建，不超过原有高度或者超过原有高度但不影响周边合法建筑物采光、日照的，应当予以审批。
条件履责分支核对
-/
def check_aa29410bbfca_21 : Rule := ⟨"幼儿园园内建筑因安全问题或者幼儿园发展需要拆除在原址重建，不超过原有高度或者超过原有高度但不影响周边合法建筑物采光、日照的", .caseFact, "", .duty, "予以审批"⟩
theorem rule_aa29410bbfca_21 (e : Evidence) :
    favorable (review check_aa29410bbfca_21 e) ↔ supported check_aa29410bbfca_21 e :=
  review_iff check_aa29410bbfca_21 e
example : tests check_aa29410bbfca_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
