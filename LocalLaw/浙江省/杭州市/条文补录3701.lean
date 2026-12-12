import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第十七条（节选）　交通建设工程的桩基础、隧道初期支护、交通附属设施的主体结构、路基等影响结构安全的关键工序或者隐蔽工程完工，经施工单位自检和工程监理单位抽检合格后，建设单位应当委托具有相应资质的试验检测单位进行中间交工质量检测。
事后履责分支核对
-/
def check_80fadcb6927e_17 : Rule := ⟨"交通建设工程的桩基础、隧道初期支护、交通附属设施的主体结构、路基等影响结构安全的关键工序或者隐蔽工程完工，经施工单位自检和工程监理单位抽检合格后", .after, "建设单位", .duty, "委托具有相应资质的试验检测单位进行中间交工质量检测"⟩
theorem rule_80fadcb6927e_17 (e : Evidence) :
    favorable (review check_80fadcb6927e_17 e) ↔ supported check_80fadcb6927e_17 e :=
  review_iff check_80fadcb6927e_17 e
example : tests check_80fadcb6927e_17 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第四十二条（节选）　经人民调解委员会调解解决的民间纠纷，有民事权利义务内容而不能即时履行的，或者纠纷当事人要求订立书面人民调解协议的，应当订立书面人民调解协议。
条件履责分支核对
-/
def check_dffff1f9936f_42 : Rule := ⟨"经人民调解委员会调解解决的民间纠纷，有民事权利义务内容而不能即时履行的，或者纠纷当事人要求订立书面人民调解协议的", .caseFact, "", .duty, "订立书面人民调解协议"⟩
theorem rule_dffff1f9936f_42 (e : Evidence) :
    favorable (review check_dffff1f9936f_42 e) ↔ supported check_dffff1f9936f_42 e :=
  review_iff check_dffff1f9936f_42 e
example : tests check_dffff1f9936f_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第三十九条（节选）　变更或者解除工资专项集体合同的，应当按照本条例规定的集体协商程序办理。
条件履责分支核对
-/
def check_e54f0ca5cc62_39 : Rule := ⟨"变更或者解除工资专项集体合同的", .caseFact, "", .duty, "按照本条例规定的集体协商程序办理"⟩
theorem rule_e54f0ca5cc62_39 (e : Evidence) :
    favorable (review check_e54f0ca5cc62_39 e) ↔ supported check_e54f0ca5cc62_39 e :=
  review_iff check_e54f0ca5cc62_39 e
example : tests check_e54f0ca5cc62_39 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第四十三条（节选）　企业违反本条例规定的，工会应当向企业发出工会劳动法律监督意见书，要求予以整改。
条件履责分支核对
-/
def check_e54f0ca5cc62_43 : Rule := ⟨"企业违反本条例规定的", .caseFact, "工会", .duty, "向企业发出工会劳动法律监督意见书，要求予以整改"⟩
theorem rule_e54f0ca5cc62_43 (e : Evidence) :
    favorable (review check_e54f0ca5cc62_43 e) ↔ supported check_e54f0ca5cc62_43 e :=
  review_iff check_e54f0ca5cc62_43 e
example : tests check_e54f0ca5cc62_43 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第三十五条（节选）　公共汽车客运经营者被依法注销线路营运权，或者经批准停业、歇业或者暂停、终止营运，以及出现其他无法保障线路正常营运情况时，道路运输管理机构应当依法重新确定经营者，保证线路正常营运，或者采取必要的措施保证公众的正常出行。
当时履责分支核对
-/
def check_817154cf3755_35 : Rule := ⟨"公共汽车客运经营者被依法注销线路营运权，或者经批准停业、歇业或者暂停、终止营运，以及出现其他无法保障线路正常营运情况时", .atEvent, "道路运输管理机构", .duty, "依法重新确定经营者，保证线路正常营运，或者采取必要的措施保证公众的正常出行"⟩
theorem rule_817154cf3755_35 (e : Evidence) :
    favorable (review check_817154cf3755_35 e) ↔ supported check_817154cf3755_35 e :=
  review_iff check_817154cf3755_35 e
example : tests check_817154cf3755_35 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第三十条（节选）　公路管理机构、收费公路经营企业发现非公路设施损坏，可能影响公路安全、畅通的，应当采取临时安全措施，并通知其所有人或者管理人限期修复。
条件履责分支核对
-/
def check_a731c7e7d414_30 : Rule := ⟨"公路管理机构、收费公路经营企业发现非公路设施损坏，可能影响公路安全、畅通的", .caseFact, "", .duty, "采取临时安全措施，并通知其所有人或者管理人限期修复"⟩
theorem rule_a731c7e7d414_30 (e : Evidence) :
    favorable (review check_a731c7e7d414_30 e) ↔ supported check_a731c7e7d414_30 e :=
  review_iff check_a731c7e7d414_30 e
example : tests check_a731c7e7d414_30 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第十二条（节选）　因旧城区改建需要征收房屋的，房屋征收范围确定后，房屋征收部门应当组织征询被征收人的改建意愿；
事后履责分支核对
-/
def check_054605e2efb7_12 : Rule := ⟨"因旧城区改建需要征收房屋的，房屋征收范围确定后", .after, "房屋征收部门", .duty, "组织征询被征收人的改建意愿"⟩
theorem rule_054605e2efb7_12 (e : Evidence) :
    favorable (review check_054605e2efb7_12 e) ↔ supported check_054605e2efb7_12 e :=
  review_iff check_054605e2efb7_12 e
example : tests check_054605e2efb7_12 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第十九条（节选）　因旧城区改建需要征收房屋，半数以上的被征收人认为征收补偿方案不符合法律、行政法规、省的地方性法规和本条例规定的，市和区、县（市）人民政府应当依照《浙江省国有土地上房屋征收与补偿条例》规定的有关程序，组织由被征收人代表和公众代表参加的听证会。
条件履责分支核对
-/
def check_054605e2efb7_19 : Rule := ⟨"因旧城区改建需要征收房屋，半数以上的被征收人认为征收补偿方案不符合法律、行政法规、省的地方性法规和本条例规定的", .caseFact, "市和区、县（市）人民政府", .duty, "依照《浙江省国有土地上房屋征收与补偿条例》规定的有关程序，组织由被征收人代表和公众代表参加的听证会"⟩
theorem rule_054605e2efb7_19 (e : Evidence) :
    favorable (review check_054605e2efb7_19 e) ↔ supported check_054605e2efb7_19 e :=
  review_iff check_054605e2efb7_19 e
example : tests check_054605e2efb7_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第二十六条（节选）　以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后，建设单位应当持建设项目的批准、核准、备案文件和国有土地使用权出让合同，向市、县（市）人民政府城乡规划主管部门领取建设用地规划许可证。
事后履责分支核对
-/
def check_6e1d1f706004_26 : Rule := ⟨"以出让方式取得国有土地使用权的建设项目，在签订国有土地使用权出让合同后", .after, "建设单位", .duty, "持建设项目的批准、核准、备案文件和国有土地使用权出让合同，向市、县（市）人民政府城乡规划主管部门领取建设用地规划许可证"⟩
theorem rule_6e1d1f706004_26 (e : Evidence) :
    favorable (review check_6e1d1f706004_26 e) ↔ supported check_6e1d1f706004_26 e :=
  review_iff check_6e1d1f706004_26 e
example : tests check_6e1d1f706004_26 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第十四条（节选）　因公共利益需要，确需改变已建成市政设施使用功能或者超过原设计标准使用市政设施的，有关单位或者部门应当按照规定进行检测、评估和鉴定，并经市政设施主管部门批准。
条件履责分支核对
-/
def check_8afb9d0ad596_14 : Rule := ⟨"因公共利益需要，确需改变已建成市政设施使用功能或者超过原设计标准使用市政设施的", .caseFact, "有关单位或者部门", .duty, "按照规定进行检测、评估和鉴定，并经市政设施主管部门批准"⟩
theorem rule_8afb9d0ad596_14 (e : Evidence) :
    favorable (review check_8afb9d0ad596_14 e) ↔ supported check_8afb9d0ad596_14 e :=
  review_iff check_8afb9d0ad596_14 e
example : tests check_8afb9d0ad596_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第十条（节选）　市和县（市）人民政府组织规划和自然资源等部门根据城乡建设需要和国家相关标准、规范，编制城乡建设用地竖向规划时，应当通过优化城市建设规划标高，为减少建筑垃圾排放、促进建筑垃圾直接利用创造条件。
当时履责分支核对
-/
def check_e93747391600_10 : Rule := ⟨"市和县（市）人民政府组织规划和自然资源等部门根据城乡建设需要和国家相关标准、规范，编制城乡建设用地竖向规划时", .atEvent, "", .duty, "通过优化城市建设规划标高，为减少建筑垃圾排放、促进建筑垃圾直接利用创造条件"⟩
theorem rule_e93747391600_10 (e : Evidence) :
    favorable (review check_e93747391600_10 e) ↔ supported check_e93747391600_10 e :=
  review_iff check_e93747391600_10 e
example : tests check_e93747391600_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第三十七条（节选）　房屋遭受地震、洪水、台风等自然灾害或者其他突发事件的，区、县（市）住房城乡建设主管部门、乡镇人民政府、街道办事处应当组织进行应急检查。
条件履责分支核对
-/
def check_f55caa1537d5_37 : Rule := ⟨"房屋遭受地震、洪水、台风等自然灾害或者其他突发事件的", .caseFact, "区、县（市）住房城乡建设主管部门、乡镇人民政府、街道办事处", .duty, "组织进行应急检查"⟩
theorem rule_f55caa1537d5_37 (e : Evidence) :
    favorable (review check_f55caa1537d5_37 e) ↔ supported check_f55caa1537d5_37 e :=
  review_iff check_f55caa1537d5_37 e
example : tests check_f55caa1537d5_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文节选
第二十三条（节选）　经市人民代表大会常务委员会审议通过的政府重大投资项目，需要增减项目或者调增项目投资概算超过经批准的可行性研究报告提出的投资估算百分之十五的，市人民政府应当按照规定提交市人民代表大会常务委员会审议通过。
条件履责分支核对
-/
def check_97a4c46834ed_23 : Rule := ⟨"经市人民代表大会常务委员会审议通过的政府重大投资项目，需要增减项目或者调增项目投资概算超过经批准的可行性研究报告提出的投资估算百分之十五的", .caseFact, "市人民政府", .duty, "按照规定提交市人民代表大会常务委员会审议通过"⟩
theorem rule_97a4c46834ed_23 (e : Evidence) :
    favorable (review check_97a4c46834ed_23 e) ↔ supported check_97a4c46834ed_23 e :=
  review_iff check_97a4c46834ed_23 e
example : tests check_97a4c46834ed_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第十九条（节选）　河湖管理范围内建设项目占用河湖水域的，建设单位应当建设符合水利相关技术标准、技术规范的等效替代工程或者功能补救工程，并与主体工程同步建设。
条件履责分支核对
-/
def check_71edcb100373_19 : Rule := ⟨"河湖管理范围内建设项目占用河湖水域的", .caseFact, "建设单位", .duty, "建设符合水利相关技术标准、技术规范的等效替代工程或者功能补救工程，并与主体工程同步建设"⟩
theorem rule_71edcb100373_19 (e : Evidence) :
    favorable (review check_71edcb100373_19 e) ↔ supported check_71edcb100373_19 e :=
  review_iff check_71edcb100373_19 e
example : tests check_71edcb100373_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第十四条（节选）　公诉案件中的被害人及其法定代理人或者近亲属，自诉案件中的自诉人及其法定代理人，因经济困难没有委托诉讼代理人的，可以向法律援助机构申请法律援助。
条件授权分支核对
-/
def check_d8f27f9cc890_14 : Rule := ⟨"公诉案件中的被害人及其法定代理人或者近亲属，自诉案件中的自诉人及其法定代理人，因经济困难没有委托诉讼代理人的", .caseFact, "", .permission, "向法律援助机构申请法律援助"⟩
theorem rule_d8f27f9cc890_14 (e : Evidence) :
    favorable (review check_d8f27f9cc890_14 e) ↔ supported check_d8f27f9cc890_14 e :=
  review_iff check_d8f27f9cc890_14 e
example : tests check_d8f27f9cc890_14 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第五十八条（节选）　因物业服务人不履行或者不能履行物业服务合同，影响业主基本生活的，街道办事处、乡镇人民政府应当组织有关单位确定临时物业服务人，提供清洁卫生、秩序维护等维持业主基本生活的服务事项。
条件履责分支核对
-/
def check_2b7f3803d975_58 : Rule := ⟨"因物业服务人不履行或者不能履行物业服务合同，影响业主基本生活的", .caseFact, "街道办事处、乡镇人民政府", .duty, "组织有关单位确定临时物业服务人，提供清洁卫生、秩序维护等维持业主基本生活的服务事项"⟩
theorem rule_2b7f3803d975_58 (e : Evidence) :
    favorable (review check_2b7f3803d975_58 e) ↔ supported check_2b7f3803d975_58 e :=
  review_iff check_2b7f3803d975_58 e
example : tests check_2b7f3803d975_58 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十二条（节选）　建设项目在投入生产或者使用之前，建设单位应当按照国家规定，对配套建设的噪声污染防治设施进行验收。
事前履责分支核对
-/
def check_3c3f403e91cb_12 : Rule := ⟨"建设项目在投入生产或者使用之前", .before, "建设单位", .duty, "按照国家规定，对配套建设的噪声污染防治设施进行验收"⟩
theorem rule_3c3f403e91cb_12 (e : Evidence) :
    favorable (review check_3c3f403e91cb_12 e) ↔ supported check_3c3f403e91cb_12 e :=
  review_iff check_3c3f403e91cb_12 e
example : tests check_3c3f403e91cb_12 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十五条（节选）　设置机动车辆停车场、停车位、候车站，或者设置地面机动车辆减速装置的，应当合理选择位置或者采取其他有效措施，减轻机动车辆产生的噪声对周围生活环境的影响。
条件履责分支核对
-/
def check_3c3f403e91cb_15 : Rule := ⟨"设置机动车辆停车场、停车位、候车站，或者设置地面机动车辆减速装置的", .caseFact, "", .duty, "合理选择位置或者采取其他有效措施，减轻机动车辆产生的噪声对周围生活环境的影响"⟩
theorem rule_3c3f403e91cb_15 (e : Evidence) :
    favorable (review check_3c3f403e91cb_15 e) ↔ supported check_3c3f403e91cb_15 e :=
  review_iff check_3c3f403e91cb_15 e
example : tests check_3c3f403e91cb_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十九条（节选）　车站、码头及其他货物装卸站（场），因指挥作业确需使用喇叭的，应当控制音量，减轻噪声污染。
条件履责分支核对
-/
def check_3c3f403e91cb_19 : Rule := ⟨"车站、码头及其他货物装卸站（场），因指挥作业确需使用喇叭的", .caseFact, "", .duty, "控制音量，减轻噪声污染"⟩
theorem rule_3c3f403e91cb_19 (e : Evidence) :
    favorable (review check_3c3f403e91cb_19 e) ↔ supported check_3c3f403e91cb_19 e :=
  review_iff check_3c3f403e91cb_19 e
example : tests check_3c3f403e91cb_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四十一条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_5a09125f22fb_41 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_5a09125f22fb_41 (e : Evidence) :
    favorable (review check_5a09125f22fb_41 e) ↔ supported check_5a09125f22fb_41 e :=
  review_iff check_5a09125f22fb_41 e
example : tests check_5a09125f22fb_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五十七条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的，可以向常务委员会提出修改和废止的意见、建议。
条件授权分支核对
-/
def check_5a09125f22fb_57 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向常务委员会提出修改和废止的意见、建议"⟩
theorem rule_5a09125f22fb_57 (e : Evidence) :
    favorable (review check_5a09125f22fb_57 e) ↔ supported check_5a09125f22fb_57 e :=
  review_iff check_5a09125f22fb_57 e
example : tests check_5a09125f22fb_57 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第五条（节选）　有关部门在制定千岛湖水资源开发、利用规划和调度水资源时，应当注意保持千岛湖的合理水位，维护水体的自然净化能力和自然景观的风貌特征。
当时履责分支核对
-/
def check_85b8c9d86de7_5 : Rule := ⟨"有关部门在制定千岛湖水资源开发、利用规划和调度水资源时", .atEvent, "", .duty, "注意保持千岛湖的合理水位，维护水体的自然净化能力和自然景观的风貌特征"⟩
theorem rule_85b8c9d86de7_5 (e : Evidence) :
    favorable (review check_85b8c9d86de7_5 e) ↔ supported check_85b8c9d86de7_5 e :=
  review_iff check_85b8c9d86de7_5 e
example : tests check_85b8c9d86de7_5 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第二十八条（节选）　因实施千岛湖配水供水工程管理和保护行为，造成利害关系人合法权益受到损害的，应当依法予以补偿或者赔偿。
条件履责分支核对
-/
def check_85b8c9d86de7_28 : Rule := ⟨"因实施千岛湖配水供水工程管理和保护行为，造成利害关系人合法权益受到损害的", .caseFact, "", .duty, "依法予以补偿或者赔偿"⟩
theorem rule_85b8c9d86de7_28 (e : Evidence) :
    favorable (review check_85b8c9d86de7_28 e) ↔ supported check_85b8c9d86de7_28 e :=
  review_iff check_85b8c9d86de7_28 e
example : tests check_85b8c9d86de7_28 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第十三条（节选）　绩效责任单位编制绩效管理规划、制定年度绩效目标，涉及经济社会发展的重大事项或者专业性较强的事项的，应当事先组织必要性和可行性论证。
条件履责分支核对
-/
def check_1fa10459c64f_13 : Rule := ⟨"绩效责任单位编制绩效管理规划、制定年度绩效目标，涉及经济社会发展的重大事项或者专业性较强的事项的", .caseFact, "", .duty, "事先组织必要性和可行性论证"⟩
theorem rule_1fa10459c64f_13 (e : Evidence) :
    favorable (review check_1fa10459c64f_13 e) ↔ supported check_1fa10459c64f_13 e :=
  review_iff check_1fa10459c64f_13 e
example : tests check_1fa10459c64f_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三十二条（节选）　车辆、行人通过有交通信号灯控制的交叉路口，遇放行信号时，应当让先被放行的车辆或者行人优先通行。
当时履责分支核对
-/
def check_77762c64847f_32 : Rule := ⟨"车辆、行人通过有交通信号灯控制的交叉路口，遇放行信号时", .atEvent, "", .duty, "让先被放行的车辆或者行人优先通行"⟩
theorem rule_77762c64847f_32 (e : Evidence) :
    favorable (review check_77762c64847f_32 e) ↔ supported check_77762c64847f_32 e :=
  review_iff check_77762c64847f_32 e
example : tests check_77762c64847f_32 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第十六条（节选）　市和区、县（市）人民政府根据重污染天气预警等级启动应对预案，采取停止工地土石方作业和建筑物拆除施工等措施的，非道路移动机械所有人或者使用人应当按照规定执行。
条件履责分支核对
-/
def check_3e7d1a287ad5_16 : Rule := ⟨"市和区、县（市）人民政府根据重污染天气预警等级启动应对预案，采取停止工地土石方作业和建筑物拆除施工等措施的", .caseFact, "非道路移动机械所有人或者使用人", .duty, "按照规定执行"⟩
theorem rule_3e7d1a287ad5_16 (e : Evidence) :
    favorable (review check_3e7d1a287ad5_16 e) ↔ supported check_3e7d1a287ad5_16 e :=
  review_iff check_3e7d1a287ad5_16 e
example : tests check_3e7d1a287ad5_16 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
