import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第十八条（节选）　管理专利工作的部门在处理专利侵权纠纷过程中，可以根据当事人的申请或者案情的需要，依法委托鉴定机构进行鉴定。
期间授权分支核对
-/
def check_9e9baa383560_18 : Rule := ⟨"管理专利工作的部门在处理专利侵权纠纷过程中", .during, "", .permission, "根据当事人的申请或者案情的需要，依法委托鉴定机构进行鉴定"⟩
theorem rule_9e9baa383560_18 (e : Evidence) :
    favorable (review check_9e9baa383560_18 e) ↔ supported check_9e9baa383560_18 e :=
  review_iff check_9e9baa383560_18 e
example : tests check_9e9baa383560_18 =
    [.pending, .pending, .pending, .pending, .permitted, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8ee518d64e2
原文节选
第二十八条（节选）　学校教职员在履行职务中的故意或者重大过失造成的学生人身伤害事故，学校赔偿后，可以依法对该教职员追偿。
事后授权分支核对
-/
def check_5aca8cfa0025_28 : Rule := ⟨"学校教职员在履行职务中的故意或者重大过失造成的学生人身伤害事故，学校赔偿后", .after, "", .permission, "依法对该教职员追偿"⟩
theorem rule_5aca8cfa0025_28 (e : Evidence) :
    favorable (review check_5aca8cfa0025_28 e) ↔ supported check_5aca8cfa0025_28 e :=
  review_iff check_5aca8cfa0025_28 e
example : tests check_5aca8cfa0025_28 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第十二条（节选）　已建立劳动关系，未同时订立书面劳动合同的，用人单位应当自用工之日起一个月内与劳动者订立书面劳动合同。
条件履责分支核对
-/
def check_2dff372d98cb_12 : Rule := ⟨"已建立劳动关系，未同时订立书面劳动合同的", .caseFact, "用人单位", .duty, "自用工之日起一个月内与劳动者订立书面劳动合同"⟩
theorem rule_2dff372d98cb_12 (e : Evidence) :
    favorable (review check_2dff372d98cb_12 e) ↔ supported check_2dff372d98cb_12 e :=
  review_iff check_2dff372d98cb_12 e
example : tests check_2dff372d98cb_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十六条（节选）　用人单位确因经营困难等原因须延期支付工资的，应当事先征得本单位工会或者职工代表大会同意，并向市、县（市）、区人力资源社会保障行政部门报告延期支付工资的原因、时间、金额和涉及人数、单位财务状况、偿还工资计划以及解决措施等内容。
条件履责分支核对
-/
def check_2dff372d98cb_36 : Rule := ⟨"用人单位确因经营困难等原因须延期支付工资的", .caseFact, "", .duty, "事先征得本单位工会或者职工代表大会同意，并向市、县（市）、区人力资源社会保障行政部门报告延期支付工资的原因、时间、金额和涉及人数、单位财务状况、偿还工资计划以及解决措施等内容"⟩
theorem rule_2dff372d98cb_36 (e : Evidence) :
    favorable (review check_2dff372d98cb_36 e) ↔ supported check_2dff372d98cb_36 e :=
  review_iff check_2dff372d98cb_36 e
example : tests check_2dff372d98cb_36 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议修改情况的报告前，常务委员会法制工作机构可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_c00845561029_43 : Rule := ⟨"拟提请常务委员会会议审议通过的地方性法规案，在法制委员会提出审议修改情况的报告前", .before, "常务委员会法制工作机构", .permission, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_c00845561029_43 (e : Evidence) :
    favorable (review check_c00845561029_43 e) ↔ supported check_c00845561029_43 e :=
  review_iff check_c00845561029_43 e
example : tests check_c00845561029_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第四十三条（节选）　新建、改建、扩建的建设工程，用水水压、水量要求超过供水管网的供水能力时，应当设置二次供水设施。
当时履责分支核对
-/
def check_9ce0e58db64b_43 : Rule := ⟨"新建、改建、扩建的建设工程，用水水压、水量要求超过供水管网的供水能力时", .atEvent, "", .duty, "设置二次供水设施"⟩
theorem rule_9ce0e58db64b_43 (e : Evidence) :
    favorable (review check_9ce0e58db64b_43 e) ↔ supported check_9ce0e58db64b_43 e :=
  review_iff check_9ce0e58db64b_43 e
example : tests check_9ce0e58db64b_43 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第三十条（节选）　特许经营期限届满前，城市公共交通主管部门应当依法重新确定城市公共汽车客运经营者，在同等条件下优先选择原特许经营者。
事前履责分支核对
-/
def check_30f08d120002_30 : Rule := ⟨"特许经营期限届满前", .before, "城市公共交通主管部门", .duty, "依法重新确定城市公共汽车客运经营者，在同等条件下优先选择原特许经营者"⟩
theorem rule_30f08d120002_30 (e : Evidence) :
    favorable (review check_30f08d120002_30 e) ↔ supported check_30f08d120002_30 e :=
  review_iff check_30f08d120002_30 e
example : tests check_30f08d120002_30 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第二十条（节选）　机关、事业单位和文化、体育、教育等公共服务设施的建筑，适宜屋顶绿化的，应当实施屋顶绿化。
条件履责分支核对
-/
def check_69f5f8104f3f_20 : Rule := ⟨"机关、事业单位和文化、体育、教育等公共服务设施的建筑，适宜屋顶绿化的", .caseFact, "", .duty, "实施屋顶绿化"⟩
theorem rule_69f5f8104f3f_20 (e : Evidence) :
    favorable (review check_69f5f8104f3f_20 e) ↔ supported check_69f5f8104f3f_20 e :=
  review_iff check_69f5f8104f3f_20 e
example : tests check_69f5f8104f3f_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第十七条（节选）　因市政工程建设等原因经批准需要挖掘城市道路的，施工单位或者个人应当按照规定的时间和要求施工，并设立明显标志，公布施工期限。
条件履责分支核对
-/
def check_6c397e3ba8c3_17 : Rule := ⟨"因市政工程建设等原因经批准需要挖掘城市道路的", .caseFact, "施工单位或者个人", .duty, "按照规定的时间和要求施工，并设立明显标志，公布施工期限"⟩
theorem rule_6c397e3ba8c3_17 (e : Evidence) :
    favorable (review check_6c397e3ba8c3_17 e) ↔ supported check_6c397e3ba8c3_17 e :=
  review_iff check_6c397e3ba8c3_17 e
example : tests check_6c397e3ba8c3_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第十九条（节选）　举办节日庆典、商业宣传、文化娱乐等活动，经批准临时占用城市道路及其他公共场所的，应当保持周围环境卫生整洁，及时清除废弃物和临时设施。
条件履责分支核对
-/
def check_6c397e3ba8c3_19 : Rule := ⟨"举办节日庆典、商业宣传、文化娱乐等活动，经批准临时占用城市道路及其他公共场所的", .caseFact, "", .duty, "保持周围环境卫生整洁，及时清除废弃物和临时设施"⟩
theorem rule_6c397e3ba8c3_19 (e : Evidence) :
    favorable (review check_6c397e3ba8c3_19 e) ↔ supported check_6c397e3ba8c3_19 e :=
  review_iff check_6c397e3ba8c3_19 e
example : tests check_6c397e3ba8c3_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第二十四条（节选）　房屋交付使用前，房地产开发企业应当与其选聘的物业服务企业按照国家有关规定对托管项目及共享设施、设备进行查验交接，同时向物业服务企业移交该项目的有关资料。
事前履责分支核对
-/
def check_5ff23682b654_24 : Rule := ⟨"房屋交付使用前", .before, "房地产开发企业", .duty, "与其选聘的物业服务企业按照国家有关规定对托管项目及共享设施、设备进行查验交接，同时向物业服务企业移交该项目的有关资料"⟩
theorem rule_5ff23682b654_24 (e : Evidence) :
    favorable (review check_5ff23682b654_24 e) ↔ supported check_5ff23682b654_24 e :=
  review_iff check_5ff23682b654_24 e
example : tests check_5ff23682b654_24 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第二十八条（节选）　因使用不当或擅自改变、损毁房屋结构、设施等，造成房屋质量受损的，应当承担相应责任。
条件履责分支核对
-/
def check_5ff23682b654_28 : Rule := ⟨"因使用不当或擅自改变、损毁房屋结构、设施等，造成房屋质量受损的", .caseFact, "", .duty, "承担相应责任"⟩
theorem rule_5ff23682b654_28 (e : Evidence) :
    favorable (review check_5ff23682b654_28 e) ↔ supported check_5ff23682b654_28 e :=
  review_iff check_5ff23682b654_28 e
example : tests check_5ff23682b654_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十一条（节选）　在保障公共利益、符合更新目标的情况下，城市更新项目实施确需修改控制性详细规划中用地性质、容积率、建筑密度、绿地率、公共配套设施等强制性内容的，应当在实施方案编制前依法调整控制性详细规划。
条件履责分支核对
-/
def check_acfc08276f16_21 : Rule := ⟨"在保障公共利益、符合更新目标的情况下，城市更新项目实施确需修改控制性详细规划中用地性质、容积率、建筑密度、绿地率、公共配套设施等强制性内容的", .caseFact, "", .duty, "在实施方案编制前依法调整控制性详细规划"⟩
theorem rule_acfc08276f16_21 (e : Evidence) :
    favorable (review check_acfc08276f16_21 e) ↔ supported check_acfc08276f16_21 e :=
  review_iff check_acfc08276f16_21 e
example : tests check_acfc08276f16_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十五条（节选）　因确有实施困难，城市更新项目的建筑间距、建筑退线、日照时间、建筑密度、绿地率、机动车及非机动车停车位、公共服务设施配套等指标无法达到现行标准和规范的，在满足消防等安全要求并征得相关权利人同意后，可以按照改造后不低于现状的标准进行审批。
事后授权分支核对
-/
def check_acfc08276f16_25 : Rule := ⟨"因确有实施困难，城市更新项目的建筑间距、建筑退线、日照时间、建筑密度、绿地率、机动车及非机动车停车位、公共服务设施配套等指标无法达到现行标准和规范的，在满足消防等安全要求并征得相关权利人同意后", .after, "", .permission, "按照改造后不低于现状的标准进行审批"⟩
theorem rule_acfc08276f16_25 (e : Evidence) :
    favorable (review check_acfc08276f16_25 e) ↔ supported check_acfc08276f16_25 e :=
  review_iff check_acfc08276f16_25 e
example : tests check_acfc08276f16_25 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十条（节选）　采取招拍挂或者协议出让，附加有建设工程设计方案或者施工图设计文件配置国有建设用地使用权的，应当将控制性详细规划中确定的规划控制要素及产业条件等纳入国有建设用地使用权出让方案，相关内容载入国有建设用地使用权出让合同。
条件履责分支核对
-/
def check_acfc08276f16_30 : Rule := ⟨"采取招拍挂或者协议出让，附加有建设工程设计方案或者施工图设计文件配置国有建设用地使用权的", .caseFact, "", .duty, "将控制性详细规划中确定的规划控制要素及产业条件等纳入国有建设用地使用权出让方案，相关内容载入国有建设用地使用权出让合同"⟩
theorem rule_acfc08276f16_30 (e : Evidence) :
    favorable (review check_acfc08276f16_30 e) ↔ supported check_acfc08276f16_30 e :=
  review_iff check_acfc08276f16_30 e
example : tests check_acfc08276f16_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十七条（节选）　机动车、非道路移动机械经维修、采用污染控制技术后，大气污染物排放仍不符合国家排放标准的，应当依法强制报废。
条件履责分支核对
-/
def check_9879d3c21ec6_37 : Rule := ⟨"机动车、非道路移动机械经维修、采用污染控制技术后，大气污染物排放仍不符合国家排放标准的", .caseFact, "", .duty, "依法强制报废"⟩
theorem rule_9879d3c21ec6_37 (e : Evidence) :
    favorable (review check_9879d3c21ec6_37 e) ↔ supported check_9879d3c21ec6_37 e :=
  review_iff check_9879d3c21ec6_37 e
example : tests check_9879d3c21ec6_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第四十六条（节选）　在其他区域产生恶臭气体的，应当设置合理的防护距离，并安装净化装置或者采取其他有效措施，防止排放恶臭气体。
条件履责分支核对
-/
def check_9879d3c21ec6_46 : Rule := ⟨"在其他区域产生恶臭气体的", .caseFact, "", .duty, "设置合理的防护距离，并安装净化装置或者采取其他有效措施，防止排放恶臭气体"⟩
theorem rule_9879d3c21ec6_46 (e : Evidence) :
    favorable (review check_9879d3c21ec6_46 e) ↔ supported check_9879d3c21ec6_46 e :=
  review_iff check_9879d3c21ec6_46 e
example : tests check_9879d3c21ec6_46 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第五十条（节选）　客运出租汽车经营者或客运出租汽车驾驶员违反本条例的行为给他人造成损害的，应当依法承担赔偿责任。
条件履责分支核对
-/
def check_ab3eb89e0c19_50 : Rule := ⟨"客运出租汽车经营者或客运出租汽车驾驶员违反本条例的行为给他人造成损害的", .caseFact, "", .duty, "依法承担赔偿责任"⟩
theorem rule_ab3eb89e0c19_50 (e : Evidence) :
    favorable (review check_ab3eb89e0c19_50 e) ↔ supported check_ab3eb89e0c19_50 e :=
  review_iff check_ab3eb89e0c19_50 e
example : tests check_ab3eb89e0c19_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十一条（节选）　房屋实行物业服务等委托管理方式的，物业服务企业或者其他管理人应当按照合同约定，承担共有部分的检查、维修、养护等日常管理责任，并建立房屋安全档案。
条件履责分支核对
-/
def check_46296775661d_11 : Rule := ⟨"房屋实行物业服务等委托管理方式的", .caseFact, "物业服务企业或者其他管理人", .duty, "按照合同约定，承担共有部分的检查、维修、养护等日常管理责任，并建立房屋安全档案"⟩
theorem rule_46296775661d_11 (e : Evidence) :
    favorable (review check_46296775661d_11 e) ↔ supported check_46296775661d_11 e :=
  review_iff check_46296775661d_11 e
example : tests check_46296775661d_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第三十六条（节选）　机动车维修管理机构工作人员执行公务时，必须出示行政执法证件，文明执法，依法行政。
当时履责分支核对
-/
def check_cb80a7714523_36 : Rule := ⟨"机动车维修管理机构工作人员执行公务时", .atEvent, "", .duty, "出示行政执法证件，文明执法，依法行政"⟩
theorem rule_cb80a7714523_36 (e : Evidence) :
    favorable (review check_cb80a7714523_36 e) ↔ supported check_cb80a7714523_36 e :=
  review_iff check_cb80a7714523_36 e
example : tests check_cb80a7714523_36 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处、村（居）民委员会在接收到暴雨预警信号后，应当第一时间通知辖区内在建工地施工单位做好防范，同时对辖区内未开发景点、景区加强封控，防止外人进入。
事后履责分支核对
-/
def check_9eb365395497_24 : Rule := ⟨"乡镇人民政府、街道办事处、村（居）民委员会在接收到暴雨预警信号后", .after, "", .duty, "第一时间通知辖区内在建工地施工单位做好防范，同时对辖区内未开发景点、景区加强封控，防止外人进入"⟩
theorem rule_9eb365395497_24 (e : Evidence) :
    favorable (review check_9eb365395497_24 e) ↔ supported check_9eb365395497_24 e :=
  review_iff check_9eb365395497_24 e
example : tests check_9eb365395497_24 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十八条（节选）　市、县（市）、区人民政府及其有关部门实施的火灾风险评估、消防技术服务、消防安全宣传培训、特殊人群消防安全帮扶等消防安全服务事项，适合通过市场化方式提供的，可以按照政府购买服务有关规定实施。
条件授权分支核对
-/
def check_7c90de807578_28 : Rule := ⟨"市、县（市）、区人民政府及其有关部门实施的火灾风险评估、消防技术服务、消防安全宣传培训、特殊人群消防安全帮扶等消防安全服务事项，适合通过市场化方式提供的", .caseFact, "", .permission, "按照政府购买服务有关规定实施"⟩
theorem rule_7c90de807578_28 (e : Evidence) :
    favorable (review check_7c90de807578_28 e) ↔ supported check_7c90de807578_28 e :=
  review_iff check_7c90de807578_28 e
example : tests check_7c90de807578_28 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第九条（节选）　现有使用管道燃气的住宅，具备条件的，可以逐步将燃气计量装置改装在室外公用部位。
条件授权分支核对
-/
def check_c436ee3d9097_9 : Rule := ⟨"现有使用管道燃气的住宅，具备条件的", .caseFact, "", .permission, "逐步将燃气计量装置改装在室外公用部位"⟩
theorem rule_c436ee3d9097_9 (e : Evidence) :
    favorable (review check_c436ee3d9097_9 e) ↔ supported check_c436ee3d9097_9 e :=
  review_iff check_c436ee3d9097_9 e
example : tests check_c436ee3d9097_9 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十五条（节选）　业主委员会任期内拒不履行或者无法正常履行职责，或者逾期未完成换届选举的，街道办事处、乡镇人民政府应当组织召开业主大会临时会议，重新选举业主委员会。
条件履责分支核对
-/
def check_b41c2e8766ba_25 : Rule := ⟨"业主委员会任期内拒不履行或者无法正常履行职责，或者逾期未完成换届选举的", .caseFact, "街道办事处、乡镇人民政府", .duty, "组织召开业主大会临时会议，重新选举业主委员会"⟩
theorem rule_b41c2e8766ba_25 (e : Evidence) :
    favorable (review check_b41c2e8766ba_25 e) ↔ supported check_b41c2e8766ba_25 e :=
  review_iff check_b41c2e8766ba_25 e
example : tests check_b41c2e8766ba_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第四十五条（节选）　原物业服务人拒不交接，或者拒不退出物业服务区域的，业主委员会可以向街道办事处、乡镇人民政府、区县（市）物业管理主管部门报告，或者依法向人民法院提起诉讼，要求原物业服务人退出物业服务区域。
条件授权分支核对
-/
def check_b41c2e8766ba_45 : Rule := ⟨"原物业服务人拒不交接，或者拒不退出物业服务区域的", .caseFact, "业主委员会", .permission, "向街道办事处、乡镇人民政府、区县（市）物业管理主管部门报告，或者依法向人民法院提起诉讼，要求原物业服务人退出物业服务区域"⟩
theorem rule_b41c2e8766ba_45 (e : Evidence) :
    favorable (review check_b41c2e8766ba_45 e) ↔ supported check_b41c2e8766ba_45 e :=
  review_iff check_b41c2e8766ba_45 e
example : tests check_b41c2e8766ba_45 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第四十一条（节选）　市、县（市）、区林业行政主管部门在行政执法活动中，涉及林木价值认定的，应当委托具有相应森林资源资产评估资质的单位评估。
条件履责分支核对
-/
def check_ffd240a1b87f_41 : Rule := ⟨"市、县（市）、区林业行政主管部门在行政执法活动中，涉及林木价值认定的", .caseFact, "", .duty, "委托具有相应森林资源资产评估资质的单位评估"⟩
theorem rule_ffd240a1b87f_41 (e : Evidence) :
    favorable (review check_ffd240a1b87f_41 e) ↔ supported check_ffd240a1b87f_41 e :=
  review_iff check_ffd240a1b87f_41 e
example : tests check_ffd240a1b87f_41 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第十七条（节选）　采矿权人变更企业名称、开采方式、开采矿种、矿区范围或经依法批准转让采矿权的，应当在《采矿许可证》有效期内，到原发证机关办理变更登记手续，换领《采矿许可证》。
条件履责分支核对
-/
def check_6360480652f7_17 : Rule := ⟨"采矿权人变更企业名称、开采方式、开采矿种、矿区范围或经依法批准转让采矿权的", .caseFact, "", .duty, "在《采矿许可证》有效期内，到原发证机关办理变更登记手续，换领《采矿许可证》"⟩
theorem rule_6360480652f7_17 (e : Evidence) :
    favorable (review check_6360480652f7_17 e) ↔ supported check_6360480652f7_17 e :=
  review_iff check_6360480652f7_17 e
example : tests check_6360480652f7_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
