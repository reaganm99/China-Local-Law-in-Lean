import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十三条（节选）　在符合安全、消防、环保、卫生等要求的前提下，绿地率、建筑退距、建筑间距、建筑密度、建筑面宽、日照标准、机动车停车位等无法达到现行标准和规范的，可以按照改造后不低于现状条件的标准进行更新。
条件授权分支核对
-/
def check_5c2b80da91fe_33 : Rule := ⟨"在符合安全、消防、环保、卫生等要求的前提下，绿地率、建筑退距、建筑间距、建筑密度、建筑面宽、日照标准、机动车停车位等无法达到现行标准和规范的", .caseFact, "", .permission, "按照改造后不低于现状条件的标准进行更新"⟩
theorem rule_5c2b80da91fe_33 (e : Evidence) :
    favorable (review check_5c2b80da91fe_33 e) ↔ supported check_5c2b80da91fe_33 e :=
  review_iff check_5c2b80da91fe_33 e
example : tests check_5c2b80da91fe_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第四十四条（节选）　城管执法部门及其执法人员违法行使职权，对公民、法人或者其他组织的合法权益造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_075d1a84ec31_44 : Rule := ⟨"城管执法部门及其执法人员违法行使职权，对公民、法人或者其他组织的合法权益造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_075d1a84ec31_44 (e : Evidence) :
    favorable (review check_075d1a84ec31_44 e) ↔ supported check_075d1a84ec31_44 e :=
  review_iff check_075d1a84ec31_44 e
example : tests check_075d1a84ec31_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第十一条（节选）　鼓励跨行政区域餐厨垃圾处理工作的合作，按照区域统筹、共建共享模式，对未建设餐厨垃圾集中处理设施的，可以就近纳入相邻行政区域内餐厨垃圾处理设施集中处理。
条件授权分支核对
-/
def check_e2ec6d5a174b_11 : Rule := ⟨"鼓励跨行政区域餐厨垃圾处理工作的合作，按照区域统筹、共建共享模式，对未建设餐厨垃圾集中处理设施的", .caseFact, "", .permission, "就近纳入相邻行政区域内餐厨垃圾处理设施集中处理"⟩
theorem rule_e2ec6d5a174b_11 (e : Evidence) :
    favorable (review check_e2ec6d5a174b_11 e) ↔ supported check_e2ec6d5a174b_11 e :=
  review_iff check_e2ec6d5a174b_11 e
example : tests check_e2ec6d5a174b_11 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
