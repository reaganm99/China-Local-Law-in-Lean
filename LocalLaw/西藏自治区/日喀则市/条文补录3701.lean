import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第十条（节选）　市、县（区）人民政府新建、改建、扩建工程，需要配套建设城镇供水设施的，应当将供水设施建设纳入主体工程设计方案，同步设计、同步建设、同步投入使用。
条件履责分支核对
-/
def check_ce05725505c1_10 : Rule := ⟨"市、县（区）人民政府新建、改建、扩建工程，需要配套建设城镇供水设施的", .caseFact, "", .duty, "将供水设施建设纳入主体工程设计方案，同步设计、同步建设、同步投入使用"⟩
theorem rule_ce05725505c1_10 (e : Evidence) :
    favorable (review check_ce05725505c1_10 e) ↔ supported check_ce05725505c1_10 e :=
  review_iff check_ce05725505c1_10 e
example : tests check_ce05725505c1_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第二十一条（节选）　市、县（区）人民政府在出让河道砂石开采权之前，应当组织本级水行政、自然资源、生态环境、交通运输、农业农村、林业草原、应急管理等部门依法办理有关手续，并组织相关部门及投标人或者竞买人到现场确认采砂范围、界限、运输路线、堆砂场和筛砂场及弃料场地等情况。
事前履责分支核对
-/
def check_014df20eb905_21 : Rule := ⟨"市、县（区）人民政府在出让河道砂石开采权之前", .before, "", .duty, "组织本级水行政、自然资源、生态环境、交通运输、农业农村、林业草原、应急管理等部门依法办理有关手续，并组织相关部门及投标人或者竞买人到现场确认采砂范围、界限、运输路线、堆砂场和筛砂场及弃料场地等情况"⟩
theorem rule_014df20eb905_21 (e : Evidence) :
    favorable (review check_014df20eb905_21 e) ↔ supported check_014df20eb905_21 e :=
  review_iff check_014df20eb905_21 e
example : tests check_014df20eb905_21 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第三十六条（节选）　河道采砂阻碍防汛抢险时，市、县（区）防汛指挥机构应当要求采砂单位或者个人在规定期限内停止生产、拆除采砂设备，清除行洪障碍物；
当时履责分支核对
-/
def check_014df20eb905_36 : Rule := ⟨"河道采砂阻碍防汛抢险时", .atEvent, "市、县（区）防汛指挥机构", .duty, "要求采砂单位或者个人在规定期限内停止生产、拆除采砂设备，清除行洪障碍物"⟩
theorem rule_014df20eb905_36 (e : Evidence) :
    favorable (review check_014df20eb905_36 e) ↔ supported check_014df20eb905_36 e :=
  review_iff check_014df20eb905_36 e
example : tests check_014df20eb905_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第三十六条（节选）　物业服务区域内业主专有部分以外的水、电、气、热以及通讯等专业设施设备发生故障、不能正常使用的，物业服务人应当及时联系相关专业运营单位采取措施，排除故障。
条件履责分支核对
-/
def check_b6f896f333dd_36 : Rule := ⟨"物业服务区域内业主专有部分以外的水、电、气、热以及通讯等专业设施设备发生故障、不能正常使用的", .caseFact, "物业服务人", .duty, "及时联系相关专业运营单位采取措施，排除故障"⟩
theorem rule_b6f896f333dd_36 (e : Evidence) :
    favorable (review check_b6f896f333dd_36 e) ↔ supported check_b6f896f333dd_36 e :=
  review_iff check_b6f896f333dd_36 e
example : tests check_b6f896f333dd_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
