import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十八条（节选）　市人民政府向市人民代表大会及其常务委员会提出地方性法规案，在提请审议前，应当对涉及地方性法规草案的不同意见协调一致。
事前履责分支核对
-/
def check_3cb1c0258161_18 : Rule := ⟨"市人民政府向市人民代表大会及其常务委员会提出地方性法规案，在提请审议前", .before, "", .duty, "对涉及地方性法规草案的不同意见协调一致"⟩
theorem rule_3cb1c0258161_18 (e : Evidence) :
    favorable (review check_3cb1c0258161_18 e) ↔ supported check_3cb1c0258161_18 e :=
  review_iff check_3cb1c0258161_18 e
example : tests check_3cb1c0258161_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十条（节选）　未按照规定时限提出地方性法规案的，常务委员会主任会议可以决定取消或者延期审议。
条件授权分支核对
-/
def check_3cb1c0258161_30 : Rule := ⟨"未按照规定时限提出地方性法规案的", .caseFact, "常务委员会主任会议", .permission, "决定取消或者延期审议"⟩
theorem rule_3cb1c0258161_30 (e : Evidence) :
    favorable (review check_3cb1c0258161_30 e) ↔ supported check_3cb1c0258161_30 e :=
  review_iff check_3cb1c0258161_30 e
example : tests check_3cb1c0258161_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_3cb1c0258161_43 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_3cb1c0258161_43 (e : Evidence) :
    favorable (review check_3cb1c0258161_43 e) ↔ supported check_3cb1c0258161_43 e :=
  review_iff check_3cb1c0258161_43 e
example : tests check_3cb1c0258161_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十一条（节选）　如果票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
当时履责分支核对
-/
def check_d46332588422_51 : Rule := ⟨"如果票数相等不能确定当选人时", .atEvent, "", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_d46332588422_51 (e : Evidence) :
    favorable (review check_d46332588422_51 e) ↔ supported check_d46332588422_51 e :=
  review_iff check_d46332588422_51 e
example : tests check_d46332588422_51 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十九条（节选）　市人民代表大会举行会议时，各代表团对议案和有关报告、计划、预算进行审议审查时，有关机关应当派负责人员到会，听取意见，回答询问。
当时履责分支核对
-/
def check_d46332588422_59 : Rule := ⟨"市人民代表大会举行会议时，各代表团对议案和有关报告、计划、预算进行审议审查时", .atEvent, "有关机关", .duty, "派负责人员到会，听取意见，回答询问"⟩
theorem rule_d46332588422_59 (e : Evidence) :
    favorable (review check_d46332588422_59 e) ↔ supported check_d46332588422_59 e :=
  review_iff check_d46332588422_59 e
example : tests check_d46332588422_59 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第二十三条（节选）　建设单位、施工总承包企业等单位违法将工程发包、分包或者转包给不具备用工主体资格或者不具备相应资质条件的组织或者个人，该组织或者个人拖欠劳动者工资的，发包单位应当向劳动者垫付拖欠工资。
条件履责分支核对
-/
def check_14d503fd401a_23 : Rule := ⟨"建设单位、施工总承包企业等单位违法将工程发包、分包或者转包给不具备用工主体资格或者不具备相应资质条件的组织或者个人，该组织或者个人拖欠劳动者工资的", .caseFact, "发包单位", .duty, "向劳动者垫付拖欠工资"⟩
theorem rule_14d503fd401a_23 (e : Evidence) :
    favorable (review check_14d503fd401a_23 e) ↔ supported check_14d503fd401a_23 e :=
  review_iff check_14d503fd401a_23 e
example : tests check_14d503fd401a_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第二十四条（节选）　工程项目业主违反合同约定拖欠工程款，致使承包单位拖欠劳动者工资的，工程项目业主应当以拖欠工程款数额为限，向承包单位的劳动者垫付所欠工资。
条件履责分支核对
-/
def check_14d503fd401a_24 : Rule := ⟨"工程项目业主违反合同约定拖欠工程款，致使承包单位拖欠劳动者工资的", .caseFact, "工程项目业主", .duty, "以拖欠工程款数额为限，向承包单位的劳动者垫付所欠工资"⟩
theorem rule_14d503fd401a_24 (e : Evidence) :
    favorable (review check_14d503fd401a_24 e) ↔ supported check_14d503fd401a_24 e :=
  review_iff check_14d503fd401a_24 e
example : tests check_14d503fd401a_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十六条（节选）　市和旗县区人民政府组织编制的总体规划，在报上一级人民政府审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_4bcc27febdad_16 : Rule := ⟨"市和旗县区人民政府组织编制的总体规划，在报上一级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_4bcc27febdad_16 (e : Evidence) :
    favorable (review check_4bcc27febdad_16 e) ↔ supported check_4bcc27febdad_16 e :=
  review_iff check_4bcc27febdad_16 e
example : tests check_4bcc27febdad_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第二十一条（节选）　不具备招投标条件的，城市公共交通主管部门可以在综合考查城市公共汽车客运企业的信用状况、运营方案、车辆设备状况、安全保障措施以及服务质量状况等因素的基础上，择优选择取得线路运营权的运营企业。
条件授权分支核对
-/
def check_843d252c2bb0_21 : Rule := ⟨"不具备招投标条件的", .caseFact, "城市公共交通主管部门", .permission, "在综合考查城市公共汽车客运企业的信用状况、运营方案、车辆设备状况、安全保障措施以及服务质量状况等因素的基础上，择优选择取得线路运营权的运营企业"⟩
theorem rule_843d252c2bb0_21 (e : Evidence) :
    favorable (review check_843d252c2bb0_21 e) ↔ supported check_843d252c2bb0_21 e :=
  review_iff check_843d252c2bb0_21 e
example : tests check_843d252c2bb0_21 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第二十七条（节选）　按照本条例第十三条规定，提供和接受定制公交服务的，可以由双方协商确定服务价格。
条件授权分支核对
-/
def check_843d252c2bb0_27 : Rule := ⟨"按照本条例第十三条规定，提供和接受定制公交服务的", .caseFact, "", .permission, "由双方协商确定服务价格"⟩
theorem rule_843d252c2bb0_27 (e : Evidence) :
    favorable (review check_843d252c2bb0_27 e) ↔ supported check_843d252c2bb0_27 e :=
  review_iff check_843d252c2bb0_27 e
example : tests check_843d252c2bb0_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十一条（节选）　实施老旧厂区更新改造的，应当注重工业遗产保护和活化利用，明确保留保护建筑，依法开展修缮、维护；
条件履责分支核对
-/
def check_ece0151f5db6_21 : Rule := ⟨"实施老旧厂区更新改造的", .caseFact, "", .duty, "注重工业遗产保护和活化利用，明确保留保护建筑，依法开展修缮、维护"⟩
theorem rule_ece0151f5db6_21 (e : Evidence) :
    favorable (review check_ece0151f5db6_21 e) ↔ supported check_ece0151f5db6_21 e :=
  review_iff check_ece0151f5db6_21 e
example : tests check_ece0151f5db6_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四十一条（节选）　城市更新项目中，对无法单独出具规划条件、难以独立开发利用的边角地、夹心地、插花地等零星国有建设用地，经市、旗县区人民政府自然资源主管部门组织论证且符合国土空间总体规划要求的，可以与相邻地块一并出具规划条件；
条件授权分支核对
-/
def check_ece0151f5db6_41 : Rule := ⟨"城市更新项目中，对无法单独出具规划条件、难以独立开发利用的边角地、夹心地、插花地等零星国有建设用地，经市、旗县区人民政府自然资源主管部门组织论证且符合国土空间总体规划要求的", .caseFact, "", .permission, "与相邻地块一并出具规划条件"⟩
theorem rule_ece0151f5db6_41 (e : Evidence) :
    favorable (review check_ece0151f5db6_41 e) ↔ supported check_ece0151f5db6_41 e :=
  review_iff check_ece0151f5db6_41 e
example : tests check_ece0151f5db6_41 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第十八条（节选）　修建城市道路或者敷设通讯、输电、燃气、热力、上下水管道等市政公用设施影响城市绿地及其设施的，在设计中和施工前，有关单位应当会同市、区人民政府城市绿化主管部门确定绿化保护措施。
事前履责分支核对
-/
def check_fb6ea4ccd338_18 : Rule := ⟨"修建城市道路或者敷设通讯、输电、燃气、热力、上下水管道等市政公用设施影响城市绿地及其设施的，在设计中和施工前", .before, "有关单位", .duty, "会同市、区人民政府城市绿化主管部门确定绿化保护措施"⟩
theorem rule_fb6ea4ccd338_18 (e : Evidence) :
    favorable (review check_fb6ea4ccd338_18 e) ↔ supported check_fb6ea4ccd338_18 e :=
  review_iff check_fb6ea4ccd338_18 e
example : tests check_fb6ea4ccd338_18 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第三十七条（节选）　使用城市道路地下综合管廊的，应当缴纳城市道路地下综合管廊使用费用，专款用于城市道路地下综合管廊建设、养护、维修。
条件履责分支核对
-/
def check_2adbdcce9b70_37 : Rule := ⟨"使用城市道路地下综合管廊的", .caseFact, "", .duty, "缴纳城市道路地下综合管廊使用费用，专款用于城市道路地下综合管廊建设、养护、维修"⟩
theorem rule_2adbdcce9b70_37 (e : Evidence) :
    favorable (review check_2adbdcce9b70_37 e) ↔ supported check_2adbdcce9b70_37 e :=
  review_iff check_2adbdcce9b70_37 e
example : tests check_2adbdcce9b70_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第十五条（节选）　未成年人的父母或者其他监护人不依法履行监护职责或者严重侵犯被监护的未成年人合法权益的，人民法院可以根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格。
条件授权分支核对
-/
def check_99d6c6655cee_15 : Rule := ⟨"未成年人的父母或者其他监护人不依法履行监护职责或者严重侵犯被监护的未成年人合法权益的", .caseFact, "人民法院", .permission, "根据有关人员或者单位的申请，依法作出人身安全保护令或者撤销监护人资格"⟩
theorem rule_99d6c6655cee_15 (e : Evidence) :
    favorable (review check_99d6c6655cee_15 e) ↔ supported check_99d6c6655cee_15 e :=
  review_iff check_99d6c6655cee_15 e
example : tests check_99d6c6655cee_15 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第二十二条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的，应当缴纳水土保持补偿费，专项用于水土流失预防和治理。
条件履责分支核对
-/
def check_c36a0377ffda_22 : Rule := ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的", .caseFact, "", .duty, "缴纳水土保持补偿费，专项用于水土流失预防和治理"⟩
theorem rule_c36a0377ffda_22 (e : Evidence) :
    favorable (review check_c36a0377ffda_22 e) ↔ supported check_c36a0377ffda_22 e :=
  review_iff check_c36a0377ffda_22 e
example : tests check_c36a0377ffda_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十七条（节选）　建设项目竣工后，建设单位应当在竣工验收前按照河道管理要求清除临时设施、施工残渣、引道、围堰，平整河床，恢复原貌。
事后履责分支核对
-/
def check_882f73f9d970_27 : Rule := ⟨"建设项目竣工后", .after, "建设单位", .duty, "在竣工验收前按照河道管理要求清除临时设施、施工残渣、引道、围堰，平整河床，恢复原貌"⟩
theorem rule_882f73f9d970_27 (e : Evidence) :
    favorable (review check_882f73f9d970_27 e) ↔ supported check_882f73f9d970_27 e :=
  review_iff check_882f73f9d970_27 e
example : tests check_882f73f9d970_27 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
