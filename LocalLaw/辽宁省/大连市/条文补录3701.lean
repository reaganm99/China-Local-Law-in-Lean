import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《大连市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8afb83951
原文节选
第十二条（节选）　申报单位属于申报核定国家或者省级文物保护单位的，文物保护单位核定机关在有效期内未就其是否核定为文物保护单位作出结论的，文物主管部门可以适当延长有效期。
条件授权分支核对
-/
def check_6d93b3acc809_12 : Rule := ⟨"申报单位属于申报核定国家或者省级文物保护单位的，文物保护单位核定机关在有效期内未就其是否核定为文物保护单位作出结论的", .caseFact, "文物主管部门", .permission, "适当延长有效期"⟩
theorem rule_6d93b3acc809_12 (e : Evidence) :
    favorable (review check_6d93b3acc809_12 e) ↔ supported check_6d93b3acc809_12 e :=
  review_iff check_6d93b3acc809_12 e
example : tests check_6d93b3acc809_12 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_36c6976a8d08_59 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议结果的报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_36c6976a8d08_59 (e : Evidence) :
    favorable (review check_36c6976a8d08_59 e) ↔ supported check_36c6976a8d08_59 e :=
  review_iff check_36c6976a8d08_59 e
example : tests check_36c6976a8d08_59 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十四条（节选）　各代表团审议议案和有关报告时，有关部门应当派负责人员到会，听取意见，回答代表提出的询问。
当时履责分支核对
-/
def check_212099df0f53_54 : Rule := ⟨"各代表团审议议案和有关报告时", .atEvent, "有关部门", .duty, "派负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_212099df0f53_54 (e : Evidence) :
    favorable (review check_212099df0f53_54 e) ↔ supported check_212099df0f53_54 e :=
  review_iff check_212099df0f53_54 e
example : tests check_212099df0f53_54 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六十三条（节选）　主席团成员、代表团团长或者代表团推选的代表在主席团每次会议上发言的，可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟。
条件授权分支核对
-/
def check_212099df0f53_63 : Rule := ⟨"主席团成员、代表团团长或者代表团推选的代表在主席团每次会议上发言的", .caseFact, "", .permission, "就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟"⟩
theorem rule_212099df0f53_63 (e : Evidence) :
    favorable (review check_212099df0f53_63 e) ↔ supported check_212099df0f53_63 e :=
  review_iff check_212099df0f53_63 e
example : tests check_212099df0f53_63 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第十九条（节选）　消费者在市场购买商品，其合法权益受到损害的，可以依法向场内经营者要求赔偿。
条件授权分支核对
-/
def check_ba7d9dd75abb_19 : Rule := ⟨"消费者在市场购买商品，其合法权益受到损害的", .caseFact, "", .permission, "依法向场内经营者要求赔偿"⟩
theorem rule_ba7d9dd75abb_19 (e : Evidence) :
    favorable (review check_ba7d9dd75abb_19 e) ↔ supported check_ba7d9dd75abb_19 e :=
  review_iff check_ba7d9dd75abb_19 e
example : tests check_ba7d9dd75abb_19 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四十七条（节选）　按照规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有建设用地使用权的，建设单位应当向市、县（市）人民政府自然资源主管部门申请核发建设项目用地预审与选址意见书。
条件履责分支核对
-/
def check_a10de80f26eb_47 : Rule := ⟨"按照规定需要有关部门批准或者核准的建设项目，以划拨方式提供国有建设用地使用权的", .caseFact, "建设单位", .duty, "向市、县（市）人民政府自然资源主管部门申请核发建设项目用地预审与选址意见书"⟩
theorem rule_a10de80f26eb_47 (e : Evidence) :
    favorable (review check_a10de80f26eb_47 e) ↔ supported check_a10de80f26eb_47 e :=
  review_iff check_a10de80f26eb_47 e
example : tests check_a10de80f26eb_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十七条（节选）　自来水、燃气、供热、电力、电讯等部门因紧急抢修未能事先办理审批手续的，应当在抢修的同时立即通知城市市政设施管理机构，并于开始挖掘道路的二十四小时内补办批准手续，补缴道路挖掘修复费。
条件履责分支核对
-/
def check_ab2ca66d99b5_27 : Rule := ⟨"自来水、燃气、供热、电力、电讯等部门因紧急抢修未能事先办理审批手续的", .caseFact, "", .duty, "在抢修的同时立即通知城市市政设施管理机构，并于开始挖掘道路的二十四小时内补办批准手续，补缴道路挖掘修复费"⟩
theorem rule_ab2ca66d99b5_27 (e : Evidence) :
    favorable (review check_ab2ca66d99b5_27 e) ↔ supported check_ab2ca66d99b5_27 e :=
  review_iff check_ab2ca66d99b5_27 e
example : tests check_ab2ca66d99b5_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第四十八条（节选）　因建设施工等原因需要拆迁城市照明设施的，应当由城市市政设施行政主管部门同意和组织拆迁，所发生的费用由申请单位承担。
条件履责分支核对
-/
def check_ab2ca66d99b5_48 : Rule := ⟨"因建设施工等原因需要拆迁城市照明设施的", .caseFact, "", .duty, "由城市市政设施行政主管部门同意和组织拆迁，所发生的费用由申请单位承担"⟩
theorem rule_ab2ca66d99b5_48 (e : Evidence) :
    favorable (review check_ab2ca66d99b5_48 e) ↔ supported check_ab2ca66d99b5_48 e :=
  review_iff check_ab2ca66d99b5_48 e
example : tests check_ab2ca66d99b5_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第十三条（节选）　市客运出租汽车管理机构在为经营者核发营运号牌和经营资格证时，应当与其签订经营协议，明确经营期限、服务质量要求、违约责任等内容。
当时履责分支核对
-/
def check_968474dd1085_13 : Rule := ⟨"市客运出租汽车管理机构在为经营者核发营运号牌和经营资格证时", .atEvent, "", .duty, "与其签订经营协议，明确经营期限、服务质量要求、违约责任等内容"⟩
theorem rule_968474dd1085_13 (e : Evidence) :
    favorable (review check_968474dd1085_13 e) ↔ supported check_968474dd1085_13 e :=
  review_iff check_968474dd1085_13 e
example : tests check_968474dd1085_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第九条（节选）　在引水供水工程设施保护范围内，拟进行建设活动的，必须经引水供水工程设施主管部门评估、同意，并按要求落实各项防范保护措施。
条件履责分支核对
-/
def check_f432d589e71f_9 : Rule := ⟨"在引水供水工程设施保护范围内，拟进行建设活动的", .caseFact, "", .duty, "经引水供水工程设施主管部门评估、同意，并按要求落实各项防范保护措施"⟩
theorem rule_f432d589e71f_9 (e : Evidence) :
    favorable (review check_f432d589e71f_9 e) ↔ supported check_f432d589e71f_9 e :=
  review_iff check_f432d589e71f_9 e
example : tests check_f432d589e71f_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第十二条（节选）　有关单位在对引水供水工程设施进行维修时，如对工程设施周边单位和个人财产造成损失的，应当给予合理补偿。
条件履责分支核对
-/
def check_f432d589e71f_12 : Rule := ⟨"有关单位在对引水供水工程设施进行维修时，如对工程设施周边单位和个人财产造成损失的", .caseFact, "", .duty, "给予合理补偿"⟩
theorem rule_f432d589e71f_12 (e : Evidence) :
    favorable (review check_f432d589e71f_12 e) ↔ supported check_f432d589e71f_12 e :=
  review_iff check_f432d589e71f_12 e
example : tests check_f432d589e71f_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十七条（节选）　不能综合利用，确需废弃的，应当堆放在水土保持方案确定的弃渣场或者专门存放地。
条件履责分支核对
-/
def check_fe93f5db987d_27 : Rule := ⟨"不能综合利用，确需废弃的", .caseFact, "", .duty, "堆放在水土保持方案确定的弃渣场或者专门存放地"⟩
theorem rule_fe93f5db987d_27 (e : Evidence) :
    favorable (review check_fe93f5db987d_27 e) ↔ supported check_fe93f5db987d_27 e :=
  review_iff check_fe93f5db987d_27 e
example : tests check_fe93f5db987d_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三十五条（节选）　开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌、植被，不能恢复原有水土保持功能的，应当依法缴纳水土保持补偿费，专项用于水土流失预防和治理。
条件履责分支核对
-/
def check_fe93f5db987d_35 : Rule := ⟨"开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌、植被，不能恢复原有水土保持功能的", .caseFact, "", .duty, "依法缴纳水土保持补偿费，专项用于水土流失预防和治理"⟩
theorem rule_fe93f5db987d_35 (e : Evidence) :
    favorable (review check_fe93f5db987d_35 e) ↔ supported check_fe93f5db987d_35 e :=
  review_iff check_fe93f5db987d_35 e
example : tests check_fe93f5db987d_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三十九条（节选）　发现可能发生水土流失危害情况的，生产建设单位应当根据水土保持监测成果，优化调整水土保持设计，及时采取有效措施控制新增水土流失。
条件履责分支核对
-/
def check_fe93f5db987d_39 : Rule := ⟨"发现可能发生水土流失危害情况的", .caseFact, "生产建设单位", .duty, "根据水土保持监测成果，优化调整水土保持设计，及时采取有效措施控制新增水土流失"⟩
theorem rule_fe93f5db987d_39 (e : Evidence) :
    favorable (review check_fe93f5db987d_39 e) ↔ supported check_fe93f5db987d_39 e :=
  review_iff check_fe93f5db987d_39 e
example : tests check_fe93f5db987d_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第二十一条（节选）　新建、改建或者扩大入河排污口的单位，在向环境保护主管部门报送建设项目环境影响报告书（表）之前，应当征得有管辖权的水行政主管部门同意。
事前履责分支核对
-/
def check_0e48293ea89e_21 : Rule := ⟨"新建、改建或者扩大入河排污口的单位，在向环境保护主管部门报送建设项目环境影响报告书（表）之前", .before, "", .duty, "征得有管辖权的水行政主管部门同意"⟩
theorem rule_0e48293ea89e_21 (e : Evidence) :
    favorable (review check_0e48293ea89e_21 e) ↔ supported check_0e48293ea89e_21 e :=
  review_iff check_0e48293ea89e_21 e
example : tests check_0e48293ea89e_21 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文节选
第二十一条（节选）　属于其他单位或者个人使用的，应当按照本条例第八条至第十三条的规定，办理海域使用审批手续。
条件履责分支核对
-/
def check_b0d9c219fc9c_21 : Rule := ⟨"属于其他单位或者个人使用的", .caseFact, "", .duty, "按照本条例第八条至第十三条的规定，办理海域使用审批手续"⟩
theorem rule_b0d9c219fc9c_21 (e : Evidence) :
    favorable (review check_b0d9c219fc9c_21 e) ↔ supported check_b0d9c219fc9c_21 e :=
  review_iff check_b0d9c219fc9c_21 e
example : tests check_b0d9c219fc9c_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第十九条（节选）　企业事业单位和其他生产经营者，为改善环境，依照有关规定转产、搬迁、关闭的，市及区（市）县人民政府应当制定财政、土地、金融等方面的政策和措施予以支持。
条件履责分支核对
-/
def check_320925f3caed_19 : Rule := ⟨"企业事业单位和其他生产经营者，为改善环境，依照有关规定转产、搬迁、关闭的", .caseFact, "市及区（市）县人民政府", .duty, "制定财政、土地、金融等方面的政策和措施予以支持"⟩
theorem rule_320925f3caed_19 (e : Evidence) :
    favorable (review check_320925f3caed_19 e) ↔ supported check_320925f3caed_19 e :=
  review_iff check_320925f3caed_19 e
example : tests check_320925f3caed_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第四十三条（节选）　经允许在轨道交通控制保护区内作业出现危及运营安全情况的，或者未经许可在轨道交通控制保护区内进行作业的，轨道交通运营单位应当通知其立即停止作业，并采取相应的安全保护措施，同时报告轨道交通运营管理机构。
条件履责分支核对
-/
def check_146540e08c10_43 : Rule := ⟨"经允许在轨道交通控制保护区内作业出现危及运营安全情况的，或者未经许可在轨道交通控制保护区内进行作业的", .caseFact, "轨道交通运营单位", .duty, "通知其立即停止作业，并采取相应的安全保护措施，同时报告轨道交通运营管理机构"⟩
theorem rule_146540e08c10_43 (e : Evidence) :
    favorable (review check_146540e08c10_43 e) ↔ supported check_146540e08c10_43 e :=
  review_iff check_146540e08c10_43 e
example : tests check_146540e08c10_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第二十六条（节选）　快递企业临时性停止经营快递业务的，应当至迟于停业前七日书面报告市邮政管理部门，同时通过企业营业场所、企业网站、新闻媒体等途径向社会公布。
条件履责分支核对
-/
def check_282d85aeb833_26 : Rule := ⟨"快递企业临时性停止经营快递业务的", .caseFact, "", .duty, "至迟于停业前七日书面报告市邮政管理部门，同时通过企业营业场所、企业网站、新闻媒体等途径向社会公布"⟩
theorem rule_282d85aeb833_26 (e : Evidence) :
    favorable (review check_282d85aeb833_26 e) ↔ supported check_282d85aeb833_26 e :=
  review_iff check_282d85aeb833_26 e
example : tests check_282d85aeb833_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第三十条（节选）　从事客运码头、散粮筒仓码头和其他非危险货物装卸码头经营的，应当对可能影响安全生产的因素进行安全现状评价，并根据评价结果制定、整改安全应对措施，消除事故隐患。
条件履责分支核对
-/
def check_073d63c669fb_30 : Rule := ⟨"从事客运码头、散粮筒仓码头和其他非危险货物装卸码头经营的", .caseFact, "", .duty, "对可能影响安全生产的因素进行安全现状评价，并根据评价结果制定、整改安全应对措施，消除事故隐患"⟩
theorem rule_073d63c669fb_30 (e : Evidence) :
    favorable (review check_073d63c669fb_30 e) ↔ supported check_073d63c669fb_30 e :=
  review_iff check_073d63c669fb_30 e
example : tests check_073d63c669fb_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
