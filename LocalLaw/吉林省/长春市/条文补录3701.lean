import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十一条（节选）　自行实施专利或者许可他人实施专利的，应当从该项专利所得税后利润中提取一定比例的资金，作为对发明人或者设计人的报酬；
条件履责分支核对
-/
def check_d78400280e99_11 : Rule := ⟨"自行实施专利或者许可他人实施专利的", .caseFact, "", .duty, "从该项专利所得税后利润中提取一定比例的资金，作为对发明人或者设计人的报酬"⟩
theorem rule_d78400280e99_11 (e : Evidence) :
    favorable (review check_d78400280e99_11 e) ↔ supported check_d78400280e99_11 e :=
  review_iff check_d78400280e99_11 e
example : tests check_d78400280e99_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第十七条（节选）　专利权人和被许可实施专利人，在专利产品、该产品的包装或者说明书上标明专利标记的，应当同时标注专利号，并且用中文标注专利类别。
条件履责分支核对
-/
def check_d78400280e99_17 : Rule := ⟨"专利权人和被许可实施专利人，在专利产品、该产品的包装或者说明书上标明专利标记的", .caseFact, "", .duty, "同时标注专利号，并且用中文标注专利类别"⟩
theorem rule_d78400280e99_17 (e : Evidence) :
    favorable (review check_d78400280e99_17 e) ↔ supported check_d78400280e99_17 e :=
  review_iff check_d78400280e99_17 e
example : tests check_d78400280e99_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140188243ee0bb74e1
原文节选
第十五条（节选）　主任会议讨论的重要问题和决定的事项，经常务委员会秘书长审定，报主任或者主持会议的副主任同意后，可以通过广播、电视、报刊、网络等媒体发布。
事后授权分支核对
-/
def check_9cd8f479527a_15 : Rule := ⟨"主任会议讨论的重要问题和决定的事项，经常务委员会秘书长审定，报主任或者主持会议的副主任同意后", .after, "", .permission, "通过广播、电视、报刊、网络等媒体发布"⟩
theorem rule_9cd8f479527a_15 (e : Evidence) :
    favorable (review check_9cd8f479527a_15 e) ↔ supported check_9cd8f479527a_15 e :=
  review_iff check_9cd8f479527a_15 e
example : tests check_9cd8f479527a_15 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十条（节选）　市人大常委会主任会议对拟任命的人选有不同意见时，提请机关或者有关部门认为人选不宜调整的，应当作出说明；
条件履责分支核对
-/
def check_ca8334b4bb06_20 : Rule := ⟨"市人大常委会主任会议对拟任命的人选有不同意见时，提请机关或者有关部门认为人选不宜调整的", .caseFact, "", .duty, "作出说明"⟩
theorem rule_ca8334b4bb06_20 (e : Evidence) :
    favorable (review check_ca8334b4bb06_20 e) ↔ supported check_ca8334b4bb06_20 e :=
  review_iff check_ca8334b4bb06_20 e
example : tests check_ca8334b4bb06_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十五条（节选）　对提请市人大常委会任命而未获得通过的国家机关工作人员，提请人或者提请机关认为有必要的，可以再次提请任命。
条件授权分支核对
-/
def check_ca8334b4bb06_25 : Rule := ⟨"对提请市人大常委会任命而未获得通过的国家机关工作人员，提请人或者提请机关认为有必要的", .caseFact, "", .permission, "再次提请任命"⟩
theorem rule_ca8334b4bb06_25 (e : Evidence) :
    favorable (review check_ca8334b4bb06_25 e) ↔ supported check_ca8334b4bb06_25 e :=
  review_iff check_ca8334b4bb06_25 e
example : tests check_ca8334b4bb06_25 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第三十五条（节选）　市人大常委会会议对国家机关同一职务的人员任免时，应当先进行免职表决，后进行任职表决。
当时履责分支核对
-/
def check_ca8334b4bb06_35 : Rule := ⟨"市人大常委会会议对国家机关同一职务的人员任免时", .atEvent, "", .duty, "先进行免职表决，后进行任职表决"⟩
theorem rule_ca8334b4bb06_35 (e : Evidence) :
    favorable (review check_ca8334b4bb06_35 e) ↔ supported check_ca8334b4bb06_35 e :=
  review_iff check_ca8334b4bb06_35 e
example : tests check_ca8334b4bb06_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第十一条（节选）　常务委员会会议对议案或者有关的工作报告进行审议时，应当通知有关部门负责人到会，听取意见，回答询问。
当时履责分支核对
-/
def check_9873515ea450_11 : Rule := ⟨"常务委员会会议对议案或者有关的工作报告进行审议时", .atEvent, "", .duty, "通知有关部门负责人到会，听取意见，回答询问"⟩
theorem rule_9873515ea450_11 (e : Evidence) :
    favorable (review check_9873515ea450_11 e) ↔ supported check_9873515ea450_11 e :=
  review_iff check_9873515ea450_11 e
example : tests check_9873515ea450_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第三十四条（节选）　经代表大会批准的国民经济和社会发展计划、预算，在执行过程中需要作部分调整的，以及国民经济和社会发展五年规划经中期评估需要调整的，市人民政府应当将调整方案提请常务委员会审查和批准。
条件履责分支核对
-/
def check_9873515ea450_34 : Rule := ⟨"经代表大会批准的国民经济和社会发展计划、预算，在执行过程中需要作部分调整的，以及国民经济和社会发展五年规划经中期评估需要调整的", .caseFact, "市人民政府", .duty, "将调整方案提请常务委员会审查和批准"⟩
theorem rule_9873515ea450_34 (e : Evidence) :
    favorable (review check_9873515ea450_34 e) ↔ supported check_9873515ea450_34 e :=
  review_iff check_9873515ea450_34 e
example : tests check_9873515ea450_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188243c0d955e3e
原文节选
第四十六条（节选）　常务委员会会议表决议案，采用无记名按电子表决器的，常务委员会组成人员应当按表决器。
条件履责分支核对
-/
def check_9873515ea450_46 : Rule := ⟨"常务委员会会议表决议案，采用无记名按电子表决器的", .caseFact, "常务委员会组成人员", .duty, "按表决器"⟩
theorem rule_9873515ea450_46 (e : Evidence) :
    favorable (review check_9873515ea450_46 e) ↔ supported check_9873515ea450_46 e :=
  review_iff check_9873515ea450_46 e
example : tests check_9873515ea450_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第三十八条（节选）　代表对所提建议、批评和意见的答复有异议，要求重新办理的，应当提出理由。
条件履责分支核对
-/
def check_ba56b5dabdff_38 : Rule := ⟨"代表对所提建议、批评和意见的答复有异议，要求重新办理的", .caseFact, "", .duty, "提出理由"⟩
theorem rule_ba56b5dabdff_38 (e : Evidence) :
    favorable (review check_ba56b5dabdff_38 e) ↔ supported check_ba56b5dabdff_38 e :=
  review_iff check_ba56b5dabdff_38 e
example : tests check_ba56b5dabdff_38 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十五条（节选）　全市国民经济和社会发展计划、财政预算经市人民代表大会批准后，在执行过程中需要作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
条件履责分支核对
-/
def check_ba56b5dabdff_45 : Rule := ⟨"全市国民经济和社会发展计划、财政预算经市人民代表大会批准后，在执行过程中需要作部分调整的", .caseFact, "市人民政府", .duty, "将调整方案提请市人民代表大会常务委员会审查和批准"⟩
theorem rule_ba56b5dabdff_45 (e : Evidence) :
    favorable (review check_ba56b5dabdff_45 e) ↔ supported check_ba56b5dabdff_45 e :=
  review_iff check_ba56b5dabdff_45 e
example : tests check_ba56b5dabdff_45 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892db30497b
原文节选
第六条（节选）　市、县（市）、区人民政府及其部门制定规范性文件，无法律、法规依据的，不得做出增加企业负担的规定。
条件禁令分支核对
-/
def check_b9d7096a1780_6 : Rule := ⟨"市、县（市）、区人民政府及其部门制定规范性文件，无法律、法规依据的", .caseFact, "", .ban, "做出增加企业负担的规定"⟩
theorem rule_b9d7096a1780_6 (e : Evidence) :
    favorable (review check_b9d7096a1780_6 e) ↔ supported check_b9d7096a1780_6 e :=
  review_iff check_b9d7096a1780_6 e
example : tests check_b9d7096a1780_6 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市伊通河城区段管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018829a330f12b4f
原文节选
第十二条（节选）　制定伊通河城区段水资源开发利用规划和调度水资源时，应当采取措施维持河道合理水位，维护水体的自然净化能力和景观功能需要。
当时履责分支核对
-/
def check_e9fe6c53d35b_12 : Rule := ⟨"制定伊通河城区段水资源开发利用规划和调度水资源时", .atEvent, "", .duty, "采取措施维持河道合理水位，维护水体的自然净化能力和景观功能需要"⟩
theorem rule_e9fe6c53d35b_12 (e : Evidence) :
    favorable (review check_e9fe6c53d35b_12 e) ↔ supported check_e9fe6c53d35b_12 e :=
  review_iff check_e9fe6c53d35b_12 e
example : tests check_e9fe6c53d35b_12 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e756091d82678
原文节选
第六十四条（节选）　城市供水企业、二次供水设施产权单位或者其委托的管理服务单位，对于因自身原因造成供水设施跑水、漏水给当事人造成经济损失的，应当依法予以赔偿。
条件履责分支核对
-/
def check_7b8391d0e3f8_64 : Rule := ⟨"城市供水企业、二次供水设施产权单位或者其委托的管理服务单位，对于因自身原因造成供水设施跑水、漏水给当事人造成经济损失的", .caseFact, "", .duty, "依法予以赔偿"⟩
theorem rule_7b8391d0e3f8_64 (e : Evidence) :
    favorable (review check_7b8391d0e3f8_64 e) ↔ supported check_7b8391d0e3f8_64 e :=
  review_iff check_7b8391d0e3f8_64 e
example : tests check_7b8391d0e3f8_64 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2809b1b5f13
原文节选
第十四条（节选）　学校、幼儿园选择校外供餐的，应当择优选择能够提供营养均衡、搭配合理、规格多样餐品的供餐单位，提高供餐质量。
条件履责分支核对
-/
def check_30883d445a01_14 : Rule := ⟨"学校、幼儿园选择校外供餐的", .caseFact, "", .duty, "择优选择能够提供营养均衡、搭配合理、规格多样餐品的供餐单位，提高供餐质量"⟩
theorem rule_30883d445a01_14 (e : Evidence) :
    favorable (review check_30883d445a01_14 e) ↔ supported check_30883d445a01_14 e :=
  review_iff check_30883d445a01_14 e
example : tests check_30883d445a01_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二十三条（节选）　房地产价格评估机构进行房屋评估时，应当综合考虑被征收房屋的区位、用途、建筑面积、占地面积、结构、楼层、朝向、新旧程度、配套设施、土地使用权等因素，作出评估报告。
当时履责分支核对
-/
def check_71d2fef7b361_23 : Rule := ⟨"房地产价格评估机构进行房屋评估时", .atEvent, "", .duty, "综合考虑被征收房屋的区位、用途、建筑面积、占地面积、结构、楼层、朝向、新旧程度、配套设施、土地使用权等因素，作出评估报告"⟩
theorem rule_71d2fef7b361_23 (e : Evidence) :
    favorable (review check_71d2fef7b361_23 e) ↔ supported check_71d2fef7b361_23 e :=
  review_iff check_71d2fef7b361_23 e
example : tests check_71d2fef7b361_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第十五条（节选）　市、县(市)人民政府组织编制的总体规划，报上一级人民政府审批前，应当先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理。
事前履责分支核对
-/
def check_5152916e18a2_15 : Rule := ⟨"市、县(市)人民政府组织编制的总体规划，报上一级人民政府审批前", .before, "", .duty, "先经本级人民代表大会常务委员会审议，常务委员会组成人员的审议意见交由本级人民政府研究处理"⟩
theorem rule_5152916e18a2_15 (e : Evidence) :
    favorable (review check_5152916e18a2_15 e) ↔ supported check_5152916e18a2_15 e :=
  review_iff check_5152916e18a2_15 e
example : tests check_5152916e18a2_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第三十九条（节选）　城乡基础设施和公共安全设施因节约土地、功能需要等原因，确需结合规划道路、河道、绿化等公共用地进行安排的，城乡规划主管部门应当报市、县（市）人民政府批准。
条件履责分支核对
-/
def check_5152916e18a2_39 : Rule := ⟨"城乡基础设施和公共安全设施因节约土地、功能需要等原因，确需结合规划道路、河道、绿化等公共用地进行安排的", .caseFact, "城乡规划主管部门", .duty, "报市、县（市）人民政府批准"⟩
theorem rule_5152916e18a2_39 (e : Evidence) :
    favorable (review check_5152916e18a2_39 e) ↔ supported check_5152916e18a2_39 e :=
  review_iff check_5152916e18a2_39 e
example : tests check_5152916e18a2_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第五十条（节选）　单独建设建筑小品、城市雕塑的，建设单位应当持土地使用权证书、现状地形图、施工图以及有关部门的批准文件等材料，向城乡规划主管部门申请办理建设工程规划许可证。
条件履责分支核对
-/
def check_5152916e18a2_50 : Rule := ⟨"单独建设建筑小品、城市雕塑的", .caseFact, "建设单位", .duty, "持土地使用权证书、现状地形图、施工图以及有关部门的批准文件等材料，向城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_5152916e18a2_50 (e : Evidence) :
    favorable (review check_5152916e18a2_50 e) ↔ supported check_5152916e18a2_50 e :=
  review_iff check_5152916e18a2_50 e
example : tests check_5152916e18a2_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第二十一条（节选）　经营企业取得线路经营许可超过一个月无正当理由未投入运营，以及投入运营后无正当理由连续三日或者年度内累计七日停止运营的，交通运输主管部门经过告知后，可以注销其线路经营许可。
事后授权分支核对
-/
def check_73c706626289_21 : Rule := ⟨"经营企业取得线路经营许可超过一个月无正当理由未投入运营，以及投入运营后无正当理由连续三日或者年度内累计七日停止运营的，交通运输主管部门经过告知后", .after, "", .permission, "注销其线路经营许可"⟩
theorem rule_73c706626289_21 (e : Evidence) :
    favorable (review check_73c706626289_21 e) ↔ supported check_73c706626289_21 e :=
  review_iff check_73c706626289_21 e
example : tests check_73c706626289_21 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第九条（节选）　因规划、设计变更，或者依法进行的房屋分割、合并、翻建、改建、扩建等导致房屋建筑面积变化的，建设单位或者权利人应当进行测绘成果备案变更。
条件履责分支核对
-/
def check_264a0976f5e9_9 : Rule := ⟨"因规划、设计变更，或者依法进行的房屋分割、合并、翻建、改建、扩建等导致房屋建筑面积变化的", .caseFact, "建设单位或者权利人", .duty, "进行测绘成果备案变更"⟩
theorem rule_264a0976f5e9_9 (e : Evidence) :
    favorable (review check_264a0976f5e9_9 e) ↔ supported check_264a0976f5e9_9 e :=
  review_iff check_264a0976f5e9_9 e
example : tests check_264a0976f5e9_9 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e8794c7020
原文节选
第十一条（节选）　房屋使用人发现房屋存在安全隐患的，应当告知房屋安全责任人或者报告房屋安全主管部门，并配合做好房屋安全相关工作。
条件履责分支核对
-/
def check_f9676546c285_11 : Rule := ⟨"房屋使用人发现房屋存在安全隐患的", .caseFact, "", .duty, "告知房屋安全责任人或者报告房屋安全主管部门，并配合做好房屋安全相关工作"⟩
theorem rule_f9676546c285_11 (e : Evidence) :
    favorable (review check_f9676546c285_11 e) ↔ supported check_f9676546c285_11 e :=
  review_iff check_f9676546c285_11 e
example : tests check_f9676546c285_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十条（节选）　市、县（市）区人民政府在规划和建设基础设施，实施城市更新时，应当按照相关规定配套建设保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施。
当时履责分支核对
-/
def check_9f45e7c83c59_20 : Rule := ⟨"市、县（市）区人民政府在规划和建设基础设施，实施城市更新时", .atEvent, "", .duty, "按照相关规定配套建设保护妇女隐私、满足妇女需要的公共厕所和母婴室等公共设施"⟩
theorem rule_9f45e7c83c59_20 (e : Evidence) :
    favorable (review check_9f45e7c83c59_20 e) ↔ supported check_9f45e7c83c59_20 e :=
  review_iff check_9f45e7c83c59_20 e
example : tests check_9f45e7c83c59_20 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第二十一条（节选）　网络预约出租汽车车辆终止运营的，车辆所有人应当到交通运输主管部门办理退出网络预约出租汽车经营手续，注销网络预约出租汽车车辆运营许可证件。
条件履责分支核对
-/
def check_b03e8c085231_21 : Rule := ⟨"网络预约出租汽车车辆终止运营的", .caseFact, "车辆所有人", .duty, "到交通运输主管部门办理退出网络预约出租汽车经营手续，注销网络预约出租汽车车辆运营许可证件"⟩
theorem rule_b03e8c085231_21 (e : Evidence) :
    favorable (review check_b03e8c085231_21 e) ↔ supported check_b03e8c085231_21 e :=
  review_iff check_b03e8c085231_21 e
example : tests check_b03e8c085231_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四十一条（节选）　新建、改建、扩建的建筑物、构筑物，按照城市照明专项规划需要设置景观照明的，规划和自然资源主管部门在办理规划许可手续时，应当明确规划条件。
当时履责分支核对
-/
def check_232aed0c9b24_41 : Rule := ⟨"新建、改建、扩建的建筑物、构筑物，按照城市照明专项规划需要设置景观照明的，规划和自然资源主管部门在办理规划许可手续时", .atEvent, "", .duty, "明确规划条件"⟩
theorem rule_232aed0c9b24_41 (e : Evidence) :
    favorable (review check_232aed0c9b24_41 e) ↔ supported check_232aed0c9b24_41 e :=
  review_iff check_232aed0c9b24_41 e
example : tests check_232aed0c9b24_41 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第四十七条（节选）　确需利用城市照明设施设置、悬挂宣传品和广告，或者在城市照明设施上架设线缆、设置其他设施的，应当征得城市照明设施所有人或者管理人同意。
条件履责分支核对
-/
def check_232aed0c9b24_47 : Rule := ⟨"确需利用城市照明设施设置、悬挂宣传品和广告，或者在城市照明设施上架设线缆、设置其他设施的", .caseFact, "", .duty, "征得城市照明设施所有人或者管理人同意"⟩
theorem rule_232aed0c9b24_47 (e : Evidence) :
    favorable (review check_232aed0c9b24_47 e) ↔ supported check_232aed0c9b24_47 e :=
  review_iff check_232aed0c9b24_47 e
example : tests check_232aed0c9b24_47 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第十三条（节选）　申请人提交的申请登记材料齐备的，登记机构应当受理并出具受理凭证，申请日为受理日。
条件履责分支核对
-/
def check_d00e61dcbfa1_13 : Rule := ⟨"申请人提交的申请登记材料齐备的", .caseFact, "登记机构", .duty, "受理并出具受理凭证，申请日为受理日"⟩
theorem rule_d00e61dcbfa1_13 (e : Evidence) :
    favorable (review check_d00e61dcbfa1_13 e) ↔ supported check_d00e61dcbfa1_13 e :=
  review_iff check_d00e61dcbfa1_13 e
example : tests check_d00e61dcbfa1_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第六十六条（节选）　异议登记期间，异议登记申请人提请诉讼、仲裁，人民法院、仲裁委员会不予受理或者驳回其诉讼、仲裁请求的，异议登记申请人或者房屋登记簿记载的权利人可以持申请书、申请人身份证明、相应的证明文件等材料申请注销异议登记。
条件授权分支核对
-/
def check_d00e61dcbfa1_66 : Rule := ⟨"异议登记期间，异议登记申请人提请诉讼、仲裁，人民法院、仲裁委员会不予受理或者驳回其诉讼、仲裁请求的", .caseFact, "异议登记申请人或者房屋登记簿记载的权利人", .permission, "持申请书、申请人身份证明、相应的证明文件等材料申请注销异议登记"⟩
theorem rule_d00e61dcbfa1_66 (e : Evidence) :
    favorable (review check_d00e61dcbfa1_66 e) ↔ supported check_d00e61dcbfa1_66 e :=
  review_iff check_d00e61dcbfa1_66 e
example : tests check_d00e61dcbfa1_66 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第十条（节选）　市、县（市）区人民政府或者有关部门在编制和调整与旅游业发展相关的规划时，应当征求旅游主管部门意见，在土地利用、基础设施、公共服务设施等方面，合理预留旅游业发展空间。
当时履责分支核对
-/
def check_a355a167776d_10 : Rule := ⟨"市、县（市）区人民政府或者有关部门在编制和调整与旅游业发展相关的规划时", .atEvent, "", .duty, "征求旅游主管部门意见，在土地利用、基础设施、公共服务设施等方面，合理预留旅游业发展空间"⟩
theorem rule_a355a167776d_10 (e : Evidence) :
    favorable (review check_a355a167776d_10 e) ↔ supported check_a355a167776d_10 e :=
  review_iff check_a355a167776d_10 e
example : tests check_a355a167776d_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第十六条（节选）　对于保管条件恶劣，又不采取有效措施，可能导致档案严重损毁和不安全的，档案行政管理部门可以责成同级档案馆依法予以代为保管或者征购。
条件授权分支核对
-/
def check_7edb59493f97_16 : Rule := ⟨"对于保管条件恶劣，又不采取有效措施，可能导致档案严重损毁和不安全的", .caseFact, "档案行政管理部门", .permission, "责成同级档案馆依法予以代为保管或者征购"⟩
theorem rule_7edb59493f97_16 (e : Evidence) :
    favorable (review check_7edb59493f97_16 e) ↔ supported check_7edb59493f97_16 e :=
  review_iff check_7edb59493f97_16 e
example : tests check_7edb59493f97_16 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文节选
第十九条（节选）　发生大面积暴发性或者危险性的森林病虫鼠害，森林经营单位或者个人确实无力负担全部防治费用的，各级人民政府应当给予补助。
条件履责分支核对
-/
def check_08b28a7c83e7_19 : Rule := ⟨"发生大面积暴发性或者危险性的森林病虫鼠害，森林经营单位或者个人确实无力负担全部防治费用的", .caseFact, "各级人民政府", .duty, "给予补助"⟩
theorem rule_08b28a7c83e7_19 (e : Evidence) :
    favorable (review check_08b28a7c83e7_19 e) ↔ supported check_08b28a7c83e7_19 e :=
  review_iff check_08b28a7c83e7_19 e
example : tests check_08b28a7c83e7_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第六条（节选）　有关基础设施建设、矿产资源开发、城镇建设、土地开发、公共服务设施建设、交通运输等方面的规划，在实施过程中涉及土石方开挖、填筑或者堆存、转运等行为可能造成水土流失的，规划的组织编制部门应当在规划中设立水土保持专门章节，提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水土保持主管部门的意见。
条件履责分支核对
-/
def check_1bdda1a1df97_6 : Rule := ⟨"有关基础设施建设、矿产资源开发、城镇建设、土地开发、公共服务设施建设、交通运输等方面的规划，在实施过程中涉及土石方开挖、填筑或者堆存、转运等行为可能造成水土流失的", .caseFact, "规划的组织编制部门", .duty, "在规划中设立水土保持专门章节，提出水土流失预防和治理的对策和措施，并在规划报请审批前征求本级人民政府水土保持主管部门的意见"⟩
theorem rule_1bdda1a1df97_6 (e : Evidence) :
    favorable (review check_1bdda1a1df97_6 e) ↔ supported check_1bdda1a1df97_6 e :=
  review_iff check_1bdda1a1df97_6 e
example : tests check_1bdda1a1df97_6 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第十条（节选）　开发利用水资源，用于农田灌溉、工业生产和城市生活供水的，应当采用先进的灌溉技术、先进的生产工艺和先进的用水设备，提高水的利用率。
条件履责分支核对
-/
def check_16ca5008cc00_10 : Rule := ⟨"开发利用水资源，用于农田灌溉、工业生产和城市生活供水的", .caseFact, "", .duty, "采用先进的灌溉技术、先进的生产工艺和先进的用水设备，提高水的利用率"⟩
theorem rule_16ca5008cc00_10 (e : Evidence) :
    favorable (review check_16ca5008cc00_10 e) ↔ supported check_16ca5008cc00_10 e :=
  review_iff check_16ca5008cc00_10 e
example : tests check_16ca5008cc00_10 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第十三条（节选）　开发利用地下水时，应当按照取水层位分层取水，严密封闭超污染指标的含水层，防止串层水质污染。
当时履责分支核对
-/
def check_16ca5008cc00_13 : Rule := ⟨"开发利用地下水时", .atEvent, "", .duty, "按照取水层位分层取水，严密封闭超污染指标的含水层，防止串层水质污染"⟩
theorem rule_16ca5008cc00_13 (e : Evidence) :
    favorable (review check_16ca5008cc00_13 e) ↔ supported check_16ca5008cc00_13 e :=
  review_iff check_16ca5008cc00_13 e
example : tests check_16ca5008cc00_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第三十五条（节选）　在燃气设施安全保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，应当与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施。
条件履责分支核对
-/
def check_efdbfeede6b7_35 : Rule := ⟨"在燃气设施安全保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的", .caseFact, "", .duty, "与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施"⟩
theorem rule_efdbfeede6b7_35 (e : Evidence) :
    favorable (review check_efdbfeede6b7_35 e) ↔ supported check_efdbfeede6b7_35 e :=
  review_iff check_efdbfeede6b7_35 e
example : tests check_efdbfeede6b7_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第六条（节选）　市、公主岭市人民政府在编制流域保护相关规划或者制定专项计划方案时，应当与四平市、辽源市同级人民政府沟通，实现规划、专项计划目标的协调统一和相互衔接。
当时履责分支核对
-/
def check_a5f58f2ad871_6 : Rule := ⟨"市、公主岭市人民政府在编制流域保护相关规划或者制定专项计划方案时", .atEvent, "", .duty, "与四平市、辽源市同级人民政府沟通，实现规划、专项计划目标的协调统一和相互衔接"⟩
theorem rule_a5f58f2ad871_6 (e : Evidence) :
    favorable (review check_a5f58f2ad871_6 e) ↔ supported check_a5f58f2ad871_6 e :=
  review_iff check_a5f58f2ad871_6 e
example : tests check_a5f58f2ad871_6 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三十五条（节选）　野生动物保护主管部门及其行政执法人员履行职责时，应当出示行政执法证件，依法行使职权。
当时履责分支核对
-/
def check_0c94c44f86b9_35 : Rule := ⟨"野生动物保护主管部门及其行政执法人员履行职责时", .atEvent, "", .duty, "出示行政执法证件，依法行使职权"⟩
theorem rule_0c94c44f86b9_35 (e : Evidence) :
    favorable (review check_0c94c44f86b9_35 e) ↔ supported check_0c94c44f86b9_35 e :=
  review_iff check_0c94c44f86b9_35 e
example : tests check_0c94c44f86b9_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第二十四条（节选）　预算年度执行终了后，市人民政府应当编制决算草案，提请市人大常委会审查批准。
事后履责分支核对
-/
def check_977e3322a93b_24 : Rule := ⟨"预算年度执行终了后", .after, "市人民政府", .duty, "编制决算草案，提请市人大常委会审查批准"⟩
theorem rule_977e3322a93b_24 (e : Evidence) :
    favorable (review check_977e3322a93b_24 e) ↔ supported check_977e3322a93b_24 e :=
  review_iff check_977e3322a93b_24 e
example : tests check_977e3322a93b_24 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十五条（节选）　在汽开区内设立汽车及零部件研发中心，经认定为国家、省、市级研发机构的，汽开区管委会应当给予扶持。
条件履责分支核对
-/
def check_9a4f77c01dfc_25 : Rule := ⟨"在汽开区内设立汽车及零部件研发中心，经认定为国家、省、市级研发机构的", .caseFact, "汽开区管委会", .duty, "给予扶持"⟩
theorem rule_9a4f77c01dfc_25 (e : Evidence) :
    favorable (review check_9a4f77c01dfc_25 e) ↔ supported check_9a4f77c01dfc_25 e :=
  review_iff check_9a4f77c01dfc_25 e
example : tests check_9a4f77c01dfc_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第二十八条（节选）　对汽开区内企业发展汽车及零部件自主品牌的，汽开区管委会应当按照有关规定，在产品的标准制定、质量认证、宣传推广等方面给予扶持。
条件履责分支核对
-/
def check_9a4f77c01dfc_28 : Rule := ⟨"对汽开区内企业发展汽车及零部件自主品牌的", .caseFact, "汽开区管委会", .duty, "按照有关规定，在产品的标准制定、质量认证、宣传推广等方面给予扶持"⟩
theorem rule_9a4f77c01dfc_28 (e : Evidence) :
    favorable (review check_9a4f77c01dfc_28 e) ↔ supported check_9a4f77c01dfc_28 e :=
  review_iff check_9a4f77c01dfc_28 e
example : tests check_9a4f77c01dfc_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《长春高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814342154d1
原文节选
第三十三条（节选）　对引荐并促成境内外组织和个人在高新区投资兴办高新技术企业或者从事相关其他活动的，可以按照实际引资额，根据高新区管委会的有关规定，予以奖励。
条件授权分支核对
-/
def check_4604e8b75234_33 : Rule := ⟨"对引荐并促成境内外组织和个人在高新区投资兴办高新技术企业或者从事相关其他活动的", .caseFact, "", .permission, "按照实际引资额，根据高新区管委会的有关规定，予以奖励"⟩
theorem rule_4604e8b75234_33 (e : Evidence) :
    favorable (review check_4604e8b75234_33 e) ↔ supported check_4604e8b75234_33 e :=
  review_iff check_4604e8b75234_33 e
example : tests check_4604e8b75234_33 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
