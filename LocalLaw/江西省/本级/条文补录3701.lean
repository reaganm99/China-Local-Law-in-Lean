import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第十三条（节选）　对政府财政资金支持的科技计划项目，可能产生专利的，科技等有关部门应当与项目承担单位约定专利目标，将获得专利的情况纳入科技计划项目的验收内容。
条件履责分支核对
-/
def check_a0df11f840b3_13 : Rule := ⟨"对政府财政资金支持的科技计划项目，可能产生专利的", .caseFact, "科技等有关部门", .duty, "与项目承担单位约定专利目标，将获得专利的情况纳入科技计划项目的验收内容"⟩
theorem rule_a0df11f840b3_13 (e : Evidence) :
    favorable (review check_a0df11f840b3_13 e) ↔ supported check_a0df11f840b3_13 e :=
  review_iff check_a0df11f840b3_13 e
example : tests check_a0df11f840b3_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十三条（节选）　代表联名提出的，应当署名，第一署名人为领衔提案人。
条件履责分支核对
-/
def check_c00bf9c04d49_23 : Rule := ⟨"代表联名提出的", .caseFact, "", .duty, "署名，第一署名人为领衔提案人"⟩
theorem rule_c00bf9c04d49_23 (e : Evidence) :
    favorable (review check_c00bf9c04d49_23 e) ↔ supported check_c00bf9c04d49_23 e :=
  review_iff check_c00bf9c04d49_23 e
example : tests check_c00bf9c04d49_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十四条（节选）　职工与企业发生劳动争议请求企业工会帮助的，企业工会应当参与或者协助其与企业进行协商。
条件履责分支核对
-/
def check_12f2dd1ceadb_34 : Rule := ⟨"职工与企业发生劳动争议请求企业工会帮助的", .caseFact, "企业工会", .duty, "参与或者协助其与企业进行协商"⟩
theorem rule_12f2dd1ceadb_34 (e : Evidence) :
    favorable (review check_12f2dd1ceadb_34 e) ↔ supported check_12f2dd1ceadb_34 e :=
  review_iff check_12f2dd1ceadb_34 e
example : tests check_12f2dd1ceadb_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十九条（节选）　企业无正当理由拖延或者拒不拨缴工会经费的，企业工会或者上级工会可以向当地人民法院申请支付令；
条件授权分支核对
-/
def check_12f2dd1ceadb_39 : Rule := ⟨"企业无正当理由拖延或者拒不拨缴工会经费的", .caseFact, "企业工会或者上级工会", .permission, "向当地人民法院申请支付令"⟩
theorem rule_12f2dd1ceadb_39 (e : Evidence) :
    favorable (review check_12f2dd1ceadb_39 e) ↔ supported check_12f2dd1ceadb_39 e :=
  review_iff check_12f2dd1ceadb_39 e
example : tests check_12f2dd1ceadb_39 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第十五条（节选）　国外进口产品存在倾销、补贴的情形，并对相关产业造成实质损害或者产生实质损害威胁时，企业可以自行或者委托企业代表组织向国家商务主管部门提出反倾销、反补贴调查申请。
当时授权分支核对
-/
def check_0b1dfaaef8bd_15 : Rule := ⟨"国外进口产品存在倾销、补贴的情形，并对相关产业造成实质损害或者产生实质损害威胁时", .atEvent, "企业", .permission, "自行或者委托企业代表组织向国家商务主管部门提出反倾销、反补贴调查申请"⟩
theorem rule_0b1dfaaef8bd_15 (e : Evidence) :
    favorable (review check_0b1dfaaef8bd_15 e) ↔ supported check_0b1dfaaef8bd_15 e :=
  review_iff check_0b1dfaaef8bd_15 e
example : tests check_0b1dfaaef8bd_15 =
    [.pending, .pending, .pending, .permitted, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第十五条（节选）　传统村落批准公布后，所在地县级人民政府应当自批准公布之日起一年内，组织编制完成传统村落保护发展规划，并报上一级人民政府审批。
事后履责分支核对
-/
def check_ec49ceb88006_15 : Rule := ⟨"传统村落批准公布后", .after, "所在地县级人民政府", .duty, "自批准公布之日起一年内，组织编制完成传统村落保护发展规划，并报上一级人民政府审批"⟩
theorem rule_ec49ceb88006_15 (e : Evidence) :
    favorable (review check_ec49ceb88006_15 e) ↔ supported check_ec49ceb88006_15 e :=
  review_iff check_ec49ceb88006_15 e
example : tests check_ec49ceb88006_15 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第三十七条（节选）　已经实施开发的，应当加强保护，严格控制开发力度。
条件履责分支核对
-/
def check_ec49ceb88006_37 : Rule := ⟨"已经实施开发的", .caseFact, "", .duty, "加强保护，严格控制开发力度"⟩
theorem rule_ec49ceb88006_37 (e : Evidence) :
    favorable (review check_ec49ceb88006_37 e) ↔ supported check_ec49ceb88006_37 e :=
  review_iff check_ec49ceb88006_37 e
example : tests check_ec49ceb88006_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第十四条（节选）　无法避让的，应当采取修建生态廊道、过鱼设施等措施，消除或者减少对候鸟的不利影响。
条件履责分支核对
-/
def check_8654a3aeaf9c_14 : Rule := ⟨"无法避让的", .caseFact, "", .duty, "采取修建生态廊道、过鱼设施等措施，消除或者减少对候鸟的不利影响"⟩
theorem rule_8654a3aeaf9c_14 (e : Evidence) :
    favorable (review check_8654a3aeaf9c_14 e) ↔ supported check_8654a3aeaf9c_14 e :=
  review_iff check_8654a3aeaf9c_14 e
example : tests check_8654a3aeaf9c_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第十九条（节选）　因城乡建设确需拆除公共文化设施，或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则。
条件履责分支核对
-/
def check_4043d8a9983f_19 : Rule := ⟨"因城乡建设确需拆除公共文化设施，或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建、改建，并坚持先建设后拆除或者建设拆除同时进行的原则"⟩
theorem rule_4043d8a9983f_19 (e : Evidence) :
    favorable (review check_4043d8a9983f_19 e) ↔ supported check_4043d8a9983f_19 e :=
  review_iff check_4043d8a9983f_19 e
example : tests check_4043d8a9983f_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第二十七条（节选）　规划铁路、水利、供电、给排水、通信、管线等设施时，需要上跨、下穿或者并行于既有或者规划公路的，应当征求有管辖权的交通运输主管部门或者公路管理机构、高速公路经营管理者的意见，并做好安全防护措施，保证既有公路的安全畅通和规划的相互协调。
条件履责分支核对
-/
def check_831da815302e_27 : Rule := ⟨"规划铁路、水利、供电、给排水、通信、管线等设施时，需要上跨、下穿或者并行于既有或者规划公路的", .caseFact, "", .duty, "征求有管辖权的交通运输主管部门或者公路管理机构、高速公路经营管理者的意见，并做好安全防护措施，保证既有公路的安全畅通和规划的相互协调"⟩
theorem rule_831da815302e_27 (e : Evidence) :
    favorable (review check_831da815302e_27 e) ↔ supported check_831da815302e_27 e :=
  review_iff check_831da815302e_27 e
example : tests check_831da815302e_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第十四条（节选）　交通运输综合执法人员在公路、公路用地、公路两侧建筑控制区依法实施监督检查时，有关单位和个人应当予以配合，接受检查。
当时履责分支核对
-/
def check_ce5dd1c93fb7_14 : Rule := ⟨"交通运输综合执法人员在公路、公路用地、公路两侧建筑控制区依法实施监督检查时", .atEvent, "有关单位和个人", .duty, "予以配合，接受检查"⟩
theorem rule_ce5dd1c93fb7_14 (e : Evidence) :
    favorable (review check_ce5dd1c93fb7_14 e) ↔ supported check_ce5dd1c93fb7_14 e :=
  review_iff check_ce5dd1c93fb7_14 e
example : tests check_ce5dd1c93fb7_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第二十六条（节选）　经依法审批进行本条例第二十一条所列活动的单位和个人，占用、挖掘公路，使公路改线或者对公路造成损坏的，应当根据公路法的有关规定，按照不低于该段公路原有的技术标准予以修复、改建或者给予补偿。
条件履责分支核对
-/
def check_ce5dd1c93fb7_26 : Rule := ⟨"经依法审批进行本条例第二十一条所列活动的单位和个人，占用、挖掘公路，使公路改线或者对公路造成损坏的", .caseFact, "", .duty, "根据公路法的有关规定，按照不低于该段公路原有的技术标准予以修复、改建或者给予补偿"⟩
theorem rule_ce5dd1c93fb7_26 (e : Evidence) :
    favorable (review check_ce5dd1c93fb7_26 e) ↔ supported check_ce5dd1c93fb7_26 e :=
  review_iff check_ce5dd1c93fb7_26 e
example : tests check_ce5dd1c93fb7_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第四十二条（节选）　自然资源等主管部门在实施有关行政许可或者建设用地审批时，涉及公路两侧建筑控制区的，应当严格按照本条例第三十七条的规定办理，并在批准文件中注明建筑物与公路的控制距离。
条件履责分支核对
-/
def check_ce5dd1c93fb7_42 : Rule := ⟨"自然资源等主管部门在实施有关行政许可或者建设用地审批时，涉及公路两侧建筑控制区的", .caseFact, "", .duty, "严格按照本条例第三十七条的规定办理，并在批准文件中注明建筑物与公路的控制距离"⟩
theorem rule_ce5dd1c93fb7_42 (e : Evidence) :
    favorable (review check_ce5dd1c93fb7_42 e) ↔ supported check_ce5dd1c93fb7_42 e :=
  review_iff check_ce5dd1c93fb7_42 e
example : tests check_ce5dd1c93fb7_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第二十二条（节选）　无计量设施，不能实行计量收费的，可以按照实际灌溉面积收费。
条件授权分支核对
-/
def check_be3134af0827_22 : Rule := ⟨"无计量设施，不能实行计量收费的", .caseFact, "", .permission, "按照实际灌溉面积收费"⟩
theorem rule_be3134af0827_22 (e : Evidence) :
    favorable (review check_be3134af0827_22 e) ↔ supported check_be3134af0827_22 e :=
  review_iff check_be3134af0827_22 e
example : tests check_be3134af0827_22 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二十三条（节选）　人力资源和社会保障主管部门在实施劳动保障监察时，应当有两名以上劳动保障监察人员共同进行，出示合法有效的执法证件，并告知用人单位或者职业介绍机构劳动保障监察的内容、要求和方法。
当时履责分支核对
-/
def check_03cd4416a7de_23 : Rule := ⟨"人力资源和社会保障主管部门在实施劳动保障监察时", .atEvent, "", .duty, "有两名以上劳动保障监察人员共同进行，出示合法有效的执法证件，并告知用人单位或者职业介绍机构劳动保障监察的内容、要求和方法"⟩
theorem rule_03cd4416a7de_23 (e : Evidence) :
    favorable (review check_03cd4416a7de_23 e) ↔ supported check_03cd4416a7de_23 e :=
  review_iff check_03cd4416a7de_23 e
example : tests check_03cd4416a7de_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第二十二条（节选）　承办单位研究办理代表建议、批评和意见过程中，应当加强与代表的沟通联系，通过走访、调研、座谈等多种方式充分听取代表意见。
期间履责分支核对
-/
def check_69e05ddb7c53_22 : Rule := ⟨"承办单位研究办理代表建议、批评和意见过程中", .during, "", .duty, "加强与代表的沟通联系，通过走访、调研、座谈等多种方式充分听取代表意见"⟩
theorem rule_69e05ddb7c53_22 (e : Evidence) :
    favorable (review check_69e05ddb7c53_22 e) ↔ supported check_69e05ddb7c53_22 e :=
  review_iff check_69e05ddb7c53_22 e
example : tests check_69e05ddb7c53_22 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第二十三条（节选）　监督检查部门依法查封、扣押与涉嫌不正当竞争行为有关的财物或者查询涉嫌不正当竞争行为的经营者银行账户的，应当通过纸质形式或者电子办公系统向设区的市级以上人民政府监督检查部门主要负责人书面报告，并经批准。
条件履责分支核对
-/
def check_d7b7cc1a341d_23 : Rule := ⟨"监督检查部门依法查封、扣押与涉嫌不正当竞争行为有关的财物或者查询涉嫌不正当竞争行为的经营者银行账户的", .caseFact, "", .duty, "通过纸质形式或者电子办公系统向设区的市级以上人民政府监督检查部门主要负责人书面报告，并经批准"⟩
theorem rule_d7b7cc1a341d_23 (e : Evidence) :
    favorable (review check_d7b7cc1a341d_23 e) ↔ supported check_d7b7cc1a341d_23 e :=
  review_iff check_d7b7cc1a341d_23 e
example : tests check_d7b7cc1a341d_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第二十六条（节选）　经营者涉嫌实施不正当竞争行为的，监督检查部门可以对其有关负责人进行约谈，要求其说明情况、提出改进措施；
条件授权分支核对
-/
def check_d7b7cc1a341d_26 : Rule := ⟨"经营者涉嫌实施不正当竞争行为的", .caseFact, "监督检查部门", .permission, "对其有关负责人进行约谈，要求其说明情况、提出改进措施"⟩
theorem rule_d7b7cc1a341d_26 (e : Evidence) :
    favorable (review check_d7b7cc1a341d_26 e) ↔ supported check_d7b7cc1a341d_26 e :=
  review_iff check_d7b7cc1a341d_26 e
example : tests check_d7b7cc1a341d_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十八条（节选）　因国家建设需要，提前收回个体工商户、私营企业土地使用权，或者拆迁属于个体工商户、私营企业所有的地上建筑物及其附属物的，应当依法给予安置和补偿。
条件履责分支核对
-/
def check_68b5880eb965_18 : Rule := ⟨"因国家建设需要，提前收回个体工商户、私营企业土地使用权，或者拆迁属于个体工商户、私营企业所有的地上建筑物及其附属物的", .caseFact, "", .duty, "依法给予安置和补偿"⟩
theorem rule_68b5880eb965_18 (e : Evidence) :
    favorable (review check_68b5880eb965_18 e) ↔ supported check_68b5880eb965_18 e :=
  review_iff check_68b5880eb965_18 e
example : tests check_68b5880eb965_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第十八条（节选）　建设项目依法征占用古树名木生长地的土地的，应当按照本条例的规定对古树名木进行保护和养护，并给原古树名木的所有者以适当补偿。
条件履责分支核对
-/
def check_eebe8a9883e1_18 : Rule := ⟨"建设项目依法征占用古树名木生长地的土地的", .caseFact, "", .duty, "按照本条例的规定对古树名木进行保护和养护，并给原古树名木的所有者以适当补偿"⟩
theorem rule_eebe8a9883e1_18 (e : Evidence) :
    favorable (review check_eebe8a9883e1_18 e) ↔ supported check_eebe8a9883e1_18 e :=
  review_iff check_eebe8a9883e1_18 e
example : tests check_eebe8a9883e1_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第二十四条（节选）　对本条例规定的司法鉴定事项需要委托鉴定机构进行司法鉴定的，应当采取当事人双方协商或者随机抽取的方式，从司法行政部门编制和公告的鉴定机构、鉴定人名册中进行选取。
条件履责分支核对
-/
def check_f31bf9506cb9_24 : Rule := ⟨"对本条例规定的司法鉴定事项需要委托鉴定机构进行司法鉴定的", .caseFact, "", .duty, "采取当事人双方协商或者随机抽取的方式，从司法行政部门编制和公告的鉴定机构、鉴定人名册中进行选取"⟩
theorem rule_f31bf9506cb9_24 (e : Evidence) :
    favorable (review check_f31bf9506cb9_24 e) ↔ supported check_f31bf9506cb9_24 e :=
  review_iff check_f31bf9506cb9_24 e
example : tests check_f31bf9506cb9_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十三条（节选）　在县级以下人民代表大会代表选举期间，港澳台同胞和旅居国外的中华人民共和国公民，在本省行政区域内的，可以在原籍地或者原居住地参加选民登记。
条件授权分支核对
-/
def check_a29e12877af3_23 : Rule := ⟨"在县级以下人民代表大会代表选举期间，港澳台同胞和旅居国外的中华人民共和国公民，在本省行政区域内的", .caseFact, "", .permission, "在原籍地或者原居住地参加选民登记"⟩
theorem rule_a29e12877af3_23 (e : Evidence) :
    favorable (review check_a29e12877af3_23 e) ↔ supported check_a29e12877af3_23 e :=
  review_iff check_a29e12877af3_23 e
example : tests check_a29e12877af3_23 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十七条（节选）　提供的基本情况不实的，选举委员会或者大会主席团应当向选民或者代表通报。
条件履责分支核对
-/
def check_a29e12877af3_27 : Rule := ⟨"提供的基本情况不实的", .caseFact, "选举委员会或者大会主席团", .duty, "向选民或者代表通报"⟩
theorem rule_a29e12877af3_27 (e : Evidence) :
    favorable (review check_a29e12877af3_27 e) ↔ supported check_a29e12877af3_27 e :=
  review_iff check_a29e12877af3_27 e
example : tests check_a29e12877af3_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第十五条（节选）　土地使用者按本条例第十四条规定付清土地使用权出让金的，土地主管部门应当在一个月内提供出让的土地；
条件履责分支核对
-/
def check_0a05f7f7fd9a_15 : Rule := ⟨"土地使用者按本条例第十四条规定付清土地使用权出让金的", .caseFact, "土地主管部门", .duty, "在一个月内提供出让的土地"⟩
theorem rule_0a05f7f7fd9a_15 (e : Evidence) :
    favorable (review check_0a05f7f7fd9a_15 e) ↔ supported check_0a05f7f7fd9a_15 e :=
  review_iff check_0a05f7f7fd9a_15 e
example : tests check_0a05f7f7fd9a_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十六条（节选）　设定房地产抵押权的土地使用权是以划拨方式取得的，依法拍卖该房地产后，应当从拍卖所得的价款中缴纳相当于应缴纳的土地使用权出让金。
事后履责分支核对
-/
def check_0a05f7f7fd9a_26 : Rule := ⟨"设定房地产抵押权的土地使用权是以划拨方式取得的，依法拍卖该房地产后", .after, "", .duty, "从拍卖所得的价款中缴纳相当于应缴纳的土地使用权出让金"⟩
theorem rule_0a05f7f7fd9a_26 (e : Evidence) :
    favorable (review check_0a05f7f7fd9a_26 e) ↔ supported check_0a05f7f7fd9a_26 e :=
  review_iff check_0a05f7f7fd9a_26 e
example : tests check_0a05f7f7fd9a_26 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十九条（节选）　土地使用权转让或者变更时，地上没有房屋或者房屋还没有建成的，双方当事人应当凭交易手续向颁发土地使用权证书的人民政府土地主管部门申请变更登记；
条件履责分支核对
-/
def check_0a05f7f7fd9a_29 : Rule := ⟨"土地使用权转让或者变更时，地上没有房屋或者房屋还没有建成的", .caseFact, "双方当事人", .duty, "凭交易手续向颁发土地使用权证书的人民政府土地主管部门申请变更登记"⟩
theorem rule_0a05f7f7fd9a_29 (e : Evidence) :
    favorable (review check_0a05f7f7fd9a_29 e) ↔ supported check_0a05f7f7fd9a_29 e :=
  review_iff check_0a05f7f7fd9a_29 e
example : tests check_0a05f7f7fd9a_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二十六条（节选）　擅自挪用商品房预售款，致使商品房不能按期竣工的，应当承担违约责任。
条件履责分支核对
-/
def check_8f8537c30b88_26 : Rule := ⟨"擅自挪用商品房预售款，致使商品房不能按期竣工的", .caseFact, "", .duty, "承担违约责任"⟩
theorem rule_8f8537c30b88_26 (e : Evidence) :
    favorable (review check_8f8537c30b88_26 e) ↔ supported check_8f8537c30b88_26 e :=
  review_iff check_8f8537c30b88_26 e
example : tests check_8f8537c30b88_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十四条（节选）　城市更新专项规划、片区策划方案报送批准前，组织编制机关应当予以公告，并通过召开论证会、听证会或者公开征求意见等方式，收集有关专家、社会公众的意见；
事前履责分支核对
-/
def check_17ff11528cde_14 : Rule := ⟨"城市更新专项规划、片区策划方案报送批准前", .before, "组织编制机关", .duty, "予以公告，并通过召开论证会、听证会或者公开征求意见等方式，收集有关专家、社会公众的意见"⟩
theorem rule_17ff11528cde_14 (e : Evidence) :
    favorable (review check_17ff11528cde_14 e) ↔ supported check_17ff11528cde_14 e :=
  review_iff check_17ff11528cde_14 e
example : tests check_17ff11528cde_14 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十条（节选）　因学校教职工在教育教学活动中造成学生人身伤害事故的，学校赔偿损失后，可以向有故意或者重大过失的教职工进行追偿。
事后授权分支核对
-/
def check_16bc05201aec_50 : Rule := ⟨"因学校教职工在教育教学活动中造成学生人身伤害事故的，学校赔偿损失后", .after, "", .permission, "向有故意或者重大过失的教职工进行追偿"⟩
theorem rule_16bc05201aec_50 (e : Evidence) :
    favorable (review check_16bc05201aec_50 e) ↔ supported check_16bc05201aec_50 e :=
  review_iff check_16bc05201aec_50 e
example : tests check_16bc05201aec_50 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第六条（节选）　代表在出席本级人民代表大会会议前，应当围绕会议将要审议的议题开展视察或者调研，听取人民群众的意见和建议，为会议期间执行代表职务做好准备。
事前履责分支核对
-/
def check_edbfb52739d6_6 : Rule := ⟨"代表在出席本级人民代表大会会议前", .before, "", .duty, "围绕会议将要审议的议题开展视察或者调研，听取人民群众的意见和建议，为会议期间执行代表职务做好准备"⟩
theorem rule_edbfb52739d6_6 (e : Evidence) :
    favorable (review check_edbfb52739d6_6 e) ↔ supported check_edbfb52739d6_6 e :=
  review_iff check_edbfb52739d6_6 e
example : tests check_edbfb52739d6_6 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第十四条（节选）　农业技术推广机构的人员编制，经县级以上人民政府编制部门核定后，应当及时配备。
事后履责分支核对
-/
def check_87477599c5d5_14 : Rule := ⟨"农业技术推广机构的人员编制，经县级以上人民政府编制部门核定后", .after, "", .duty, "及时配备"⟩
theorem rule_87477599c5d5_14 (e : Evidence) :
    favorable (review check_87477599c5d5_14 e) ↔ supported check_87477599c5d5_14 e :=
  review_iff check_87477599c5d5_14 e
example : tests check_87477599c5d5_14 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第十六条（节选）　对在乡（镇）、村从事农业技术推广工作的专业科技人员，在评定职称时，应当主要考核其从事农业技术推广工作的业务技术水平和实绩。
当时履责分支核对
-/
def check_87477599c5d5_16 : Rule := ⟨"对在乡（镇）、村从事农业技术推广工作的专业科技人员，在评定职称时", .atEvent, "", .duty, "主要考核其从事农业技术推广工作的业务技术水平和实绩"⟩
theorem rule_87477599c5d5_16 (e : Evidence) :
    favorable (review check_87477599c5d5_16 e) ↔ supported check_87477599c5d5_16 e :=
  review_iff check_87477599c5d5_16 e
example : tests check_87477599c5d5_16 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十五条（节选）　工程建设占用林地或者临时使用林地的，县级以上人民政府林业主管部门按照《中华人民共和国森林法》规定审核同意或者批准后，应当将审核同意书或者批准文件抄送有关人民政府自然资源主管部门。
事后履责分支核对
-/
def check_a99591739121_45 : Rule := ⟨"工程建设占用林地或者临时使用林地的，县级以上人民政府林业主管部门按照《中华人民共和国森林法》规定审核同意或者批准后", .after, "", .duty, "将审核同意书或者批准文件抄送有关人民政府自然资源主管部门"⟩
theorem rule_a99591739121_45 (e : Evidence) :
    favorable (review check_a99591739121_45 e) ↔ supported check_a99591739121_45 e :=
  review_iff check_a99591739121_45 e
example : tests check_a99591739121_45 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第六十三条（节选）　没有合同及交易凭据、当事人拒不提供或者提供的合同及交易凭据所列价款明显不符合实际，且没有其他证据证明价款的，可以根据有相应资质的评估机构评估结果确定违法所得。
条件授权分支核对
-/
def check_a99591739121_63 : Rule := ⟨"没有合同及交易凭据、当事人拒不提供或者提供的合同及交易凭据所列价款明显不符合实际，且没有其他证据证明价款的", .caseFact, "", .permission, "根据有相应资质的评估机构评估结果确定违法所得"⟩
theorem rule_a99591739121_63 (e : Evidence) :
    favorable (review check_a99591739121_63 e) ↔ supported check_a99591739121_63 e :=
  review_iff check_a99591739121_63 e
example : tests check_a99591739121_63 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第四十二条（节选）　男女双方办理结婚登记时，婚姻登记机构应当提供婚姻法律法规、家庭美德等方面的婚姻家庭辅导服务，引导当事人建立平等、和睦、文明的婚姻家庭关系。
当时履责分支核对
-/
def check_59500a935225_42 : Rule := ⟨"男女双方办理结婚登记时", .atEvent, "婚姻登记机构", .duty, "提供婚姻法律法规、家庭美德等方面的婚姻家庭辅导服务，引导当事人建立平等、和睦、文明的婚姻家庭关系"⟩
theorem rule_59500a935225_42 (e : Evidence) :
    favorable (review check_59500a935225_42 e) ↔ supported check_59500a935225_42 e :=
  review_iff check_59500a935225_42 e
example : tests check_59500a935225_42 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第二十一条（节选）　职工向人民法院起诉的，工会应当给予支持和帮助。
条件履责分支核对
-/
def check_3d0fd4af6e80_21 : Rule := ⟨"职工向人民法院起诉的", .caseFact, "工会", .duty, "给予支持和帮助"⟩
theorem rule_3d0fd4af6e80_21 (e : Evidence) :
    favorable (review check_3d0fd4af6e80_21 e) ↔ supported check_3d0fd4af6e80_21 e :=
  review_iff check_3d0fd4af6e80_21 e
example : tests check_3d0fd4af6e80_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十条（节选）　回本省工作的华侨留学人才，其随迁子女在本省参加中考或者参加高考并报考省内院校的，招生部门应当按照有关规定在录取分数上给予照顾。
条件履责分支核对
-/
def check_4fac66943432_20 : Rule := ⟨"回本省工作的华侨留学人才，其随迁子女在本省参加中考或者参加高考并报考省内院校的", .caseFact, "招生部门", .duty, "按照有关规定在录取分数上给予照顾"⟩
theorem rule_4fac66943432_20 (e : Evidence) :
    favorable (review check_4fac66943432_20 e) ↔ supported check_4fac66943432_20 e :=
  review_iff check_4fac66943432_20 e
example : tests check_4fac66943432_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第五十九条（节选）　消费者在购买、使用商品时，其合法权益受到侵害的，可以向销售者要求赔偿。
条件授权分支核对
-/
def check_35382b1984c0_59 : Rule := ⟨"消费者在购买、使用商品时，其合法权益受到侵害的", .caseFact, "", .permission, "向销售者要求赔偿"⟩
theorem rule_35382b1984c0_59 (e : Evidence) :
    favorable (review check_35382b1984c0_59 e) ↔ supported check_35382b1984c0_59 e :=
  review_iff check_35382b1984c0_59 e
example : tests check_35382b1984c0_59 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第六十八条（节选）　经消费者权益保护委员会和有关行政主管部门调解，消费者与经营者达不成一致意见的，消费者可以申请仲裁或者向人民法院提起诉讼。
条件授权分支核对
-/
def check_35382b1984c0_68 : Rule := ⟨"经消费者权益保护委员会和有关行政主管部门调解，消费者与经营者达不成一致意见的", .caseFact, "消费者", .permission, "申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_35382b1984c0_68 (e : Evidence) :
    favorable (review check_35382b1984c0_68 e) ↔ supported check_35382b1984c0_68 e :=
  review_iff check_35382b1984c0_68 e
example : tests check_35382b1984c0_68 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第四十五条（节选）　国家机关、事业单位、国有企业所属的文化体育设施或者场地，具备条件的，可以在固定时段对老年人免费开放。
条件授权分支核对
-/
def check_a0a3e8b3a550_45 : Rule := ⟨"国家机关、事业单位、国有企业所属的文化体育设施或者场地，具备条件的", .caseFact, "", .permission, "在固定时段对老年人免费开放"⟩
theorem rule_a0a3e8b3a550_45 (e : Evidence) :
    favorable (review check_a0a3e8b3a550_45 e) ↔ supported check_a0a3e8b3a550_45 e :=
  review_iff check_a0a3e8b3a550_45 e
example : tests check_a0a3e8b3a550_45 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第十八条（节选）　机动车安全技术检验不合格，经修理和调整仍不符合机动车安全技术国家标准对在用车有关要求的，或者在检验有效期届满后连续三个机动车检验周期内未取得机动车检验合格标志的，应当强制报废。
条件履责分支核对
-/
def check_618dfc6ecd17_18 : Rule := ⟨"机动车安全技术检验不合格，经修理和调整仍不符合机动车安全技术国家标准对在用车有关要求的，或者在检验有效期届满后连续三个机动车检验周期内未取得机动车检验合格标志的", .caseFact, "", .duty, "强制报废"⟩
theorem rule_618dfc6ecd17_18 (e : Evidence) :
    favorable (review check_618dfc6ecd17_18 e) ↔ supported check_618dfc6ecd17_18 e :=
  review_iff check_618dfc6ecd17_18 e
example : tests check_618dfc6ecd17_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十四条（节选）　车辆通过有交通信号控制的交叉路口，遇放行信号时，应当让先于本放行信号放行的车辆先行。
当时履责分支核对
-/
def check_618dfc6ecd17_44 : Rule := ⟨"车辆通过有交通信号控制的交叉路口，遇放行信号时", .atEvent, "", .duty, "让先于本放行信号放行的车辆先行"⟩
theorem rule_618dfc6ecd17_44 (e : Evidence) :
    favorable (review check_618dfc6ecd17_44 e) ↔ supported check_618dfc6ecd17_44 e :=
  review_iff check_618dfc6ecd17_44 e
example : tests check_618dfc6ecd17_44 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四十二条（节选）　审计机关依法封存被审计单位有关资料和违反国家规定取得的资产的，应当持县级以上人民政府审计机关负责人签发的封存通知书，并在法定的期限内依法收集与审计事项相关的证明材料或者采取其他措施后解除封存。
条件履责分支核对
-/
def check_b27ad4300a79_42 : Rule := ⟨"审计机关依法封存被审计单位有关资料和违反国家规定取得的资产的", .caseFact, "", .duty, "持县级以上人民政府审计机关负责人签发的封存通知书，并在法定的期限内依法收集与审计事项相关的证明材料或者采取其他措施后解除封存"⟩
theorem rule_b27ad4300a79_42 (e : Evidence) :
    favorable (review check_b27ad4300a79_42 e) ↔ supported check_b27ad4300a79_42 e :=
  review_iff check_b27ad4300a79_42 e
example : tests check_b27ad4300a79_42 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三十三条（节选）　建筑工程合同造价确定以后，因人工、材料、机械台班及其他费用发生变化确需调整的，应当根据合同条款，并依据修编的工程定额和发布的调整系数、价格信息进行调整。
条件履责分支核对
-/
def check_8d837087e819_33 : Rule := ⟨"建筑工程合同造价确定以后，因人工、材料、机械台班及其他费用发生变化确需调整的", .caseFact, "", .duty, "根据合同条款，并依据修编的工程定额和发布的调整系数、价格信息进行调整"⟩
theorem rule_8d837087e819_33 (e : Evidence) :
    favorable (review check_8d837087e819_33 e) ↔ supported check_8d837087e819_33 e :=
  review_iff check_8d837087e819_33 e
example : tests check_8d837087e819_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十四条（节选）　志愿者因提供志愿服务受伤、致残或者死亡，符合见义勇为人员确认、工伤认定、烈士评定条件的，县级以上人民政府及其有关部门应当依照国家和本省有关规定及时予以确认、认定、评定，并落实相应待遇。
条件履责分支核对
-/
def check_d543a621503f_44 : Rule := ⟨"志愿者因提供志愿服务受伤、致残或者死亡，符合见义勇为人员确认、工伤认定、烈士评定条件的", .caseFact, "县级以上人民政府及其有关部门", .duty, "依照国家和本省有关规定及时予以确认、认定、评定，并落实相应待遇"⟩
theorem rule_d543a621503f_44 (e : Evidence) :
    favorable (review check_d543a621503f_44 e) ↔ supported check_d543a621503f_44 e :=
  review_iff check_d543a621503f_44 e
example : tests check_d543a621503f_44 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第三十二条（节选）　市、县人民政府在本条例实施前未制定户外广告设施设置规划的，应当在本条例实施后六个月内制定，并对现有的不符合规划的户外广告限期清理。
条件履责分支核对
-/
def check_c1007b3c4dc5_32 : Rule := ⟨"市、县人民政府在本条例实施前未制定户外广告设施设置规划的", .caseFact, "", .duty, "在本条例实施后六个月内制定，并对现有的不符合规划的户外广告限期清理"⟩
theorem rule_c1007b3c4dc5_32 (e : Evidence) :
    favorable (review check_c1007b3c4dc5_32 e) ↔ supported check_c1007b3c4dc5_32 e :=
  review_iff check_c1007b3c4dc5_32 e
example : tests check_c1007b3c4dc5_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第二十六条（节选）　非职务技术成果的转让收入归个人所有，使用了单位的仪器、设备、能源和内部资料的，应当按规定向单位交纳费用。
条件履责分支核对
-/
def check_36dcc2842532_26 : Rule := ⟨"非职务技术成果的转让收入归个人所有，使用了单位的仪器、设备、能源和内部资料的", .caseFact, "", .duty, "按规定向单位交纳费用"⟩
theorem rule_36dcc2842532_26 (e : Evidence) :
    favorable (review check_36dcc2842532_26 e) ↔ supported check_36dcc2842532_26 e :=
  review_iff check_36dcc2842532_26 e
example : tests check_36dcc2842532_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第二十条（节选）　文物保护单位被辟为参观游览场所的，其管理或者使用机构应当按照文物保护法律法规的有关规定，负责修缮、保养和安全管理，并接受文物行政部门的监督检查。
条件履责分支核对
-/
def check_bd47c9e6c64a_20 : Rule := ⟨"文物保护单位被辟为参观游览场所的", .caseFact, "其管理或者使用机构", .duty, "按照文物保护法律法规的有关规定，负责修缮、保养和安全管理，并接受文物行政部门的监督检查"⟩
theorem rule_bd47c9e6c64a_20 (e : Evidence) :
    favorable (review check_bd47c9e6c64a_20 e) ↔ supported check_bd47c9e6c64a_20 e :=
  review_iff check_bd47c9e6c64a_20 e
example : tests check_bd47c9e6c64a_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省旅游者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4654d18928af
原文节选
第三十三条（节选）　本省行政区域内的旅游搜索引擎提供者为旅行社及其旅游产品提供付费搜索信息服务的，应当核实相关信息，保证其真实、准确，对付费搜索信息逐条加注显著标识。
条件履责分支核对
-/
def check_eaf6eb99cbef_33 : Rule := ⟨"本省行政区域内的旅游搜索引擎提供者为旅行社及其旅游产品提供付费搜索信息服务的", .caseFact, "", .duty, "核实相关信息，保证其真实、准确，对付费搜索信息逐条加注显著标识"⟩
theorem rule_eaf6eb99cbef_33 (e : Evidence) :
    favorable (review check_eaf6eb99cbef_33 e) ↔ supported check_eaf6eb99cbef_33 e :=
  review_iff check_eaf6eb99cbef_33 e
example : tests check_eaf6eb99cbef_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第三十三条（节选）　当选人数不足三人，不能组成村民委员会的，应当在一个月内就未选出的名额重新选举。
条件履责分支核对
-/
def check_996a48c15d98_33 : Rule := ⟨"当选人数不足三人，不能组成村民委员会的", .caseFact, "", .duty, "在一个月内就未选出的名额重新选举"⟩
theorem rule_996a48c15d98_33 (e : Evidence) :
    favorable (review check_996a48c15d98_33 e) ↔ supported check_996a48c15d98_33 e :=
  review_iff check_996a48c15d98_33 e
example : tests check_996a48c15d98_33 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十三条（节选）　对暂不具备制定地方标准条件，又需要统一技术要求的，省人民政府标准化主管部门可以参照地方标准制定程序，制定地方标准化指导性技术文件，供科研、设计、生产和管理等人员参考使用。
条件授权分支核对
-/
def check_21da0d8f9015_13 : Rule := ⟨"对暂不具备制定地方标准条件，又需要统一技术要求的", .caseFact, "省人民政府标准化主管部门", .permission, "参照地方标准制定程序，制定地方标准化指导性技术文件，供科研、设计、生产和管理等人员参考使用"⟩
theorem rule_21da0d8f9015_13 (e : Evidence) :
    favorable (review check_21da0d8f9015_13 e) ↔ supported check_21da0d8f9015_13 e :=
  review_iff check_21da0d8f9015_13 e
example : tests check_21da0d8f9015_13 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省档案条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a382cbe9d4ded
原文节选
第四十六条（节选）　经档案馆同意，未到国家规定移交进馆期限的电子档案，明确划分在移交期限届满前该电子档案所涉及的利用、转换、迁移等权责后，可以提前交档案馆保管。
事后授权分支核对
-/
def check_df63097d177b_46 : Rule := ⟨"经档案馆同意，未到国家规定移交进馆期限的电子档案，明确划分在移交期限届满前该电子档案所涉及的利用、转换、迁移等权责后", .after, "", .permission, "提前交档案馆保管"⟩
theorem rule_df63097d177b_46 (e : Evidence) :
    favorable (review check_df63097d177b_46 e) ↔ supported check_df63097d177b_46 e :=
  review_iff check_df63097d177b_46 e
example : tests check_df63097d177b_46 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第十四条（节选）　森林公园设立后，需要合并、分立、撤销或者改变地域范围的，应当按照设立程序报原审批机关批准。
条件履责分支核对
-/
def check_afc61c98027f_14 : Rule := ⟨"森林公园设立后，需要合并、分立、撤销或者改变地域范围的", .caseFact, "", .duty, "按照设立程序报原审批机关批准"⟩
theorem rule_afc61c98027f_14 (e : Evidence) :
    favorable (review check_afc61c98027f_14 e) ↔ supported check_afc61c98027f_14 e :=
  review_iff check_afc61c98027f_14 e
example : tests check_afc61c98027f_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第四十条（节选）　对符合城乡最低生活保障条件的残疾人家庭，或者依靠父母和兄弟姐妹供养的成年重度残疾人单独立户的，各级人民政府和民政主管部门应当按照规定纳入最低生活保障范围。
条件履责分支核对
-/
def check_2d81521eaaf1_40 : Rule := ⟨"对符合城乡最低生活保障条件的残疾人家庭，或者依靠父母和兄弟姐妹供养的成年重度残疾人单独立户的", .caseFact, "各级人民政府和民政主管部门", .duty, "按照规定纳入最低生活保障范围"⟩
theorem rule_2d81521eaaf1_40 (e : Evidence) :
    favorable (review check_2d81521eaaf1_40 e) ↔ supported check_2d81521eaaf1_40 e :=
  review_iff check_2d81521eaaf1_40 e
example : tests check_2d81521eaaf1_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0fd4163de9
原文节选
第四十二条（节选）　船舶、浮动设施、航空器及其人员在水上遇险，以及从事水上水下作业或者其他活动，造成或者可能造成人员伤亡等突发事件时，各级人民政府应当组织水上搜救工作。
当时履责分支核对
-/
def check_44737141bb83_42 : Rule := ⟨"船舶、浮动设施、航空器及其人员在水上遇险，以及从事水上水下作业或者其他活动，造成或者可能造成人员伤亡等突发事件时", .atEvent, "各级人民政府", .duty, "组织水上搜救工作"⟩
theorem rule_44737141bb83_42 (e : Evidence) :
    favorable (review check_44737141bb83_42 e) ↔ supported check_44737141bb83_42 e :=
  review_iff check_44737141bb83_42 e
example : tests check_44737141bb83_42 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十四条（节选）　在河道管理范围内兴建工程或者进行其他作业活动，需破挖大堤或者损害其他河道工程时，应当报告堤防管理单位，并经有管辖权的河道主管机关审查同意。
当时履责分支核对
-/
def check_228549236539_14 : Rule := ⟨"在河道管理范围内兴建工程或者进行其他作业活动，需破挖大堤或者损害其他河道工程时", .atEvent, "", .duty, "报告堤防管理单位，并经有管辖权的河道主管机关审查同意"⟩
theorem rule_228549236539_14 (e : Evidence) :
    favorable (review check_228549236539_14 e) ↔ supported check_228549236539_14 e :=
  review_iff check_228549236539_14 e
example : tests check_228549236539_14 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十条（节选）　刑事诉讼中，公诉案件的被害人及其法定代理人或者近亲属、自诉案件的自诉人及其法定代理人、刑事附带民事诉讼案件的原告人及其法定代理人，因经济困难没有委托诉讼代理人的，可以向法律援助机构申请法律援助。
条件授权分支核对
-/
def check_95320414b178_10 : Rule := ⟨"刑事诉讼中，公诉案件的被害人及其法定代理人或者近亲属、自诉案件的自诉人及其法定代理人、刑事附带民事诉讼案件的原告人及其法定代理人，因经济困难没有委托诉讼代理人的", .caseFact, "", .permission, "向法律援助机构申请法律援助"⟩
theorem rule_95320414b178_10 (e : Evidence) :
    favorable (review check_95320414b178_10 e) ↔ supported check_95320414b178_10 e :=
  review_iff check_95320414b178_10 e
example : tests check_95320414b178_10 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十二条（节选）　确需修改的，建设单位应当向住房和城乡建设主管部门重新申请消防设计审查，或者向有关部门重新提供满足施工需要的消防设计图纸及技术资料。
条件履责分支核对
-/
def check_af7a4912421b_32 : Rule := ⟨"确需修改的", .caseFact, "建设单位", .duty, "向住房和城乡建设主管部门重新申请消防设计审查，或者向有关部门重新提供满足施工需要的消防设计图纸及技术资料"⟩
theorem rule_af7a4912421b_32 (e : Evidence) :
    favorable (review check_af7a4912421b_32 e) ↔ supported check_af7a4912421b_32 e :=
  review_iff check_af7a4912421b_32 e
example : tests check_af7a4912421b_32 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第十四条（节选）　承包农民集体所有或者国家所有依法由农民集体使用的水域、滩涂从事水产养殖的，依法签订承包合同后，可以向县级以上人民政府渔业主管部门申请领取养殖证。
事后授权分支核对
-/
def check_1aa3b7c3a431_14 : Rule := ⟨"承包农民集体所有或者国家所有依法由农民集体使用的水域、滩涂从事水产养殖的，依法签订承包合同后", .after, "", .permission, "向县级以上人民政府渔业主管部门申请领取养殖证"⟩
theorem rule_1aa3b7c3a431_14 (e : Evidence) :
    favorable (review check_1aa3b7c3a431_14 e) ↔ supported check_1aa3b7c3a431_14 e :=
  review_iff check_1aa3b7c3a431_14 e
example : tests check_1aa3b7c3a431_14 =
    [.pending, .pending, .permitted, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第十五条（节选）　因公共利益需要，提前收回已依法许可单位或者个人使用的国家所有养殖水域、滩涂的，应当依法对水产养殖单位或者个人予以补偿。
条件履责分支核对
-/
def check_1aa3b7c3a431_15 : Rule := ⟨"因公共利益需要，提前收回已依法许可单位或者个人使用的国家所有养殖水域、滩涂的", .caseFact, "", .duty, "依法对水产养殖单位或者个人予以补偿"⟩
theorem rule_1aa3b7c3a431_15 (e : Evidence) :
    favorable (review check_1aa3b7c3a431_15 e) ↔ supported check_1aa3b7c3a431_15 e :=
  review_iff check_1aa3b7c3a431_15 e
example : tests check_1aa3b7c3a431_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十六条（节选）　县级以上人民政府水行政主管部门在制定水资源利用规划和调度水资源时，应当维持江河的合理流量和湖泊、水库的合理水位，维护水体的自然净化能力，保障湿地的生态功能。
当时履责分支核对
-/
def check_017f367cf7cb_26 : Rule := ⟨"县级以上人民政府水行政主管部门在制定水资源利用规划和调度水资源时", .atEvent, "", .duty, "维持江河的合理流量和湖泊、水库的合理水位，维护水体的自然净化能力，保障湿地的生态功能"⟩
theorem rule_017f367cf7cb_26 (e : Evidence) :
    favorable (review check_017f367cf7cb_26 e) ↔ supported check_017f367cf7cb_26 e :=
  review_iff check_017f367cf7cb_26 e
example : tests check_017f367cf7cb_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第二十条（节选）　生活垃圾填埋场停止使用的，设区的市、县（市、区）人民政府生活垃圾管理部门应当自行或者督促运行管理部门按照国家和本省有关规定做好生态修复等封场工作，以及后续的维护管理。
条件履责分支核对
-/
def check_65e1f07e5d9b_20 : Rule := ⟨"生活垃圾填埋场停止使用的", .caseFact, "设区的市、县（市、区）人民政府生活垃圾管理部门", .duty, "自行或者督促运行管理部门按照国家和本省有关规定做好生态修复等封场工作，以及后续的维护管理"⟩
theorem rule_65e1f07e5d9b_20 (e : Evidence) :
    favorable (review check_65e1f07e5d9b_20 e) ↔ supported check_65e1f07e5d9b_20 e :=
  review_iff check_65e1f07e5d9b_20 e
example : tests check_65e1f07e5d9b_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第六十条（节选）　村民无法自行处理的，村民委员会或者乡（镇）人民政府可以根据实际情况，选用符合生态环境保护要求的方式进行处理，减少生活垃圾的外运量。
条件授权分支核对
-/
def check_65e1f07e5d9b_60 : Rule := ⟨"村民无法自行处理的", .caseFact, "村民委员会或者乡（镇）人民政府", .permission, "根据实际情况，选用符合生态环境保护要求的方式进行处理，减少生活垃圾的外运量"⟩
theorem rule_65e1f07e5d9b_60 (e : Evidence) :
    favorable (review check_65e1f07e5d9b_60 e) ↔ supported check_65e1f07e5d9b_60 e :=
  review_iff check_65e1f07e5d9b_60 e
example : tests check_65e1f07e5d9b_60 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第二十三条（节选）　有关部门或者单位在编制城镇道路、公路、轨道交通、铁路、电力、水利、燃气等公共设施项目的规划、建设方案时，应当事先通知省通信管理机构和电信业务经营者，并根据国家通信工程建设强制性标准，同步设计并预留电信管线及配套设施位置。
当时履责分支核对
-/
def check_e12f1ac97a7b_23 : Rule := ⟨"有关部门或者单位在编制城镇道路、公路、轨道交通、铁路、电力、水利、燃气等公共设施项目的规划、建设方案时", .atEvent, "", .duty, "事先通知省通信管理机构和电信业务经营者，并根据国家通信工程建设强制性标准，同步设计并预留电信管线及配套设施位置"⟩
theorem rule_e12f1ac97a7b_23 (e : Evidence) :
    favorable (review check_e12f1ac97a7b_23 e) ↔ supported check_e12f1ac97a7b_23 e :=
  review_iff check_e12f1ac97a7b_23 e
example : tests check_e12f1ac97a7b_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第十一条（节选）　持卡人办理政务服务和居民服务事务，政府有关部门及公共服务机构能够依托政务服务平台获取信息的，不得要求持卡人提供纸质文件资料或者相应证明材料。
条件禁令分支核对
-/
def check_d885dd701812_11 : Rule := ⟨"持卡人办理政务服务和居民服务事务，政府有关部门及公共服务机构能够依托政务服务平台获取信息的", .caseFact, "", .ban, "要求持卡人提供纸质文件资料或者相应证明材料"⟩
theorem rule_d885dd701812_11 (e : Evidence) :
    favorable (review check_d885dd701812_11 e) ↔ supported check_d885dd701812_11 e :=
  review_iff check_d885dd701812_11 e
example : tests check_d885dd701812_11 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第三十七条（节选）　人民检察院在履行职责中发现负有税费监督管理职责的行政机关违法行使职权或者不作为，致使国家利益或者社会公共利益受到侵害的，应当向行政机关提出检察建议，督促其依法履行职责。
条件履责分支核对
-/
def check_10edd4804f41_37 : Rule := ⟨"人民检察院在履行职责中发现负有税费监督管理职责的行政机关违法行使职权或者不作为，致使国家利益或者社会公共利益受到侵害的", .caseFact, "", .duty, "向行政机关提出检察建议，督促其依法履行职责"⟩
theorem rule_10edd4804f41_37 (e : Evidence) :
    favorable (review check_10edd4804f41_37 e) ↔ supported check_10edd4804f41_37 e :=
  review_iff check_10edd4804f41_37 e
example : tests check_10edd4804f41_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十一条（节选）　法制委员会审议报请批准的地方性法规时，应当邀请有关的专门委员会、常务委员会工作机构或者报请批准机关及有关单位、部门的人员列席会议，发表意见。
当时履责分支核对
-/
def check_797d3d25c0f4_61 : Rule := ⟨"法制委员会审议报请批准的地方性法规时", .atEvent, "", .duty, "邀请有关的专门委员会、常务委员会工作机构或者报请批准机关及有关单位、部门的人员列席会议，发表意见"⟩
theorem rule_797d3d25c0f4_61 (e : Evidence) :
    favorable (review check_797d3d25c0f4_61 e) ↔ supported check_797d3d25c0f4_61 e :=
  review_iff check_797d3d25c0f4_61 e
example : tests check_797d3d25c0f4_61 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第七条（节选）　从事国家规定实行就业准入职业的在职人员，在本条例实施前未取得职业资格证书的，应当申请职业技能考核鉴定，取得职业资格证书。
条件履责分支核对
-/
def check_1ca409835cf5_7 : Rule := ⟨"从事国家规定实行就业准入职业的在职人员，在本条例实施前未取得职业资格证书的", .caseFact, "", .duty, "申请职业技能考核鉴定，取得职业资格证书"⟩
theorem rule_1ca409835cf5_7 (e : Evidence) :
    favorable (review check_1ca409835cf5_7 e) ↔ supported check_1ca409835cf5_7 e :=
  review_iff check_1ca409835cf5_7 e
example : tests check_1ca409835cf5_7 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第二十三条（节选）　考核鉴定机构实施考核鉴定活动时，劳动保障行政部门应当指派质量督导员，负责现场督考工作。
当时履责分支核对
-/
def check_1ca409835cf5_23 : Rule := ⟨"考核鉴定机构实施考核鉴定活动时", .atEvent, "劳动保障行政部门", .duty, "指派质量督导员，负责现场督考工作"⟩
theorem rule_1ca409835cf5_23 (e : Evidence) :
    favorable (review check_1ca409835cf5_23 e) ↔ supported check_1ca409835cf5_23 e :=
  review_iff check_1ca409835cf5_23 e
example : tests check_1ca409835cf5_23 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省职业技能考核鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128266c2968f5
原文节选
第三十条（节选）　取得技师职业资格证书，并在技师岗位连续受聘三年以上或者累计受聘五年以上的，可以申请相应职业的高级技师考核鉴定。
条件授权分支核对
-/
def check_1ca409835cf5_30 : Rule := ⟨"取得技师职业资格证书，并在技师岗位连续受聘三年以上或者累计受聘五年以上的", .caseFact, "", .permission, "申请相应职业的高级技师考核鉴定"⟩
theorem rule_1ca409835cf5_30 (e : Evidence) :
    favorable (review check_1ca409835cf5_30 e) ↔ supported check_1ca409835cf5_30 e :=
  review_iff check_1ca409835cf5_30 e
example : tests check_1ca409835cf5_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第三十一条（节选）　原有企业改组为股份合作制的，可以将部分原集体资产折股后量化到职工(含离退休职工)个人，作为职工参加分红的依据。
条件授权分支核对
-/
def check_05dc7d1961b0_31 : Rule := ⟨"原有企业改组为股份合作制的", .caseFact, "", .permission, "将部分原集体资产折股后量化到职工(含离退休职工)个人，作为职工参加分红的依据"⟩
theorem rule_05dc7d1961b0_31 (e : Evidence) :
    favorable (review check_05dc7d1961b0_31 e) ↔ supported check_05dc7d1961b0_31 e :=
  review_iff check_05dc7d1961b0_31 e
example : tests check_05dc7d1961b0_31 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第八条（节选）　列入《中华人民共和国进口计量器具型式审查目录》的进口计量器具，未取得国务院市场监督管理部门颁发的型式批准证书的，不得进口、销售。
条件禁令分支核对
-/
def check_43fb2cfbb66b_8 : Rule := ⟨"列入《中华人民共和国进口计量器具型式审查目录》的进口计量器具，未取得国务院市场监督管理部门颁发的型式批准证书的", .caseFact, "", .ban, "进口、销售"⟩
theorem rule_43fb2cfbb66b_8 (e : Evidence) :
    favorable (review check_43fb2cfbb66b_8 e) ↔ supported check_43fb2cfbb66b_8 e :=
  review_iff check_43fb2cfbb66b_8 e
example : tests check_43fb2cfbb66b_8 =
    [.forbiddenAct, .pending, .pending, .pending, .pending, .refrained, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第十二条（节选）　检查组在实施财政监督检查前，应当熟悉与检查事项有关的法律、法规、规章和政策，了解被监督对象的基本情况，编制财政监督检查工作方案。
事前履责分支核对
-/
def check_423aa4a7cf33_12 : Rule := ⟨"检查组在实施财政监督检查前", .before, "", .duty, "熟悉与检查事项有关的法律、法规、规章和政策，了解被监督对象的基本情况，编制财政监督检查工作方案"⟩
theorem rule_423aa4a7cf33_12 (e : Evidence) :
    favorable (review check_423aa4a7cf33_12 e) ↔ supported check_423aa4a7cf33_12 e :=
  review_iff check_423aa4a7cf33_12 e
example : tests check_423aa4a7cf33_12 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二十七条（节选）　有关部门已经作出的调查、检查结论能够满足其他部门履行职责需要的，其他部门应当加以利用，减少重复检查。
条件履责分支核对
-/
def check_423aa4a7cf33_27 : Rule := ⟨"有关部门已经作出的调查、检查结论能够满足其他部门履行职责需要的", .caseFact, "其他部门", .duty, "加以利用，减少重复检查"⟩
theorem rule_423aa4a7cf33_27 (e : Evidence) :
    favorable (review check_423aa4a7cf33_27 e) ↔ supported check_423aa4a7cf33_27 e :=
  review_iff check_423aa4a7cf33_27 e
example : tests check_423aa4a7cf33_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第二条（节选）　在本省行政区域内从事资源综合利用及相关活动的，应当遵守本条例。
条件履责分支核对
-/
def check_2df9c29578e6_2 : Rule := ⟨"在本省行政区域内从事资源综合利用及相关活动的", .caseFact, "", .duty, "遵守本条例"⟩
theorem rule_2df9c29578e6_2 (e : Evidence) :
    favorable (review check_2df9c29578e6_2 e) ↔ supported check_2df9c29578e6_2 e :=
  review_iff check_2df9c29578e6_2 e
example : tests check_2df9c29578e6_2 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第十一条（节选）　自然人办理遗体捐献登记时，应当明确捐献遗体的全部或者器官、组织，以及捐献用途、遗体接受单位、捐献执行人等事项。
当时履责分支核对
-/
def check_81daaf1c6ef2_11 : Rule := ⟨"自然人办理遗体捐献登记时", .atEvent, "", .duty, "明确捐献遗体的全部或者器官、组织，以及捐献用途、遗体接受单位、捐献执行人等事项"⟩
theorem rule_81daaf1c6ef2_11 (e : Evidence) :
    favorable (review check_81daaf1c6ef2_11 e) ↔ supported check_81daaf1c6ef2_11 e :=
  review_iff check_81daaf1c6ef2_11 e
example : tests check_81daaf1c6ef2_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二十二条（节选）　用户交寄的邮件不符合规定的封装规格、书写格式，未正确填写邮政编码，不使用规定的邮资凭证的，邮政企业应当给予指导更正；
条件履责分支核对
-/
def check_16f0dc247c9c_22 : Rule := ⟨"用户交寄的邮件不符合规定的封装规格、书写格式，未正确填写邮政编码，不使用规定的邮资凭证的", .caseFact, "邮政企业", .duty, "给予指导更正"⟩
theorem rule_16f0dc247c9c_22 (e : Evidence) :
    favorable (review check_16f0dc247c9c_22 e) ↔ supported check_16f0dc247c9c_22 e :=
  review_iff check_16f0dc247c9c_22 e
example : tests check_16f0dc247c9c_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二十六条（节选）　邮政企业在寄递处理邮政普遍服务业务范围内的邮件和汇款过程中，发生丢失、短少、损毁或者延误的，应当采取补救措施，并依照邮政法律、法规的规定，承担赔偿责任。
条件履责分支核对
-/
def check_16f0dc247c9c_26 : Rule := ⟨"邮政企业在寄递处理邮政普遍服务业务范围内的邮件和汇款过程中，发生丢失、短少、损毁或者延误的", .caseFact, "", .duty, "采取补救措施，并依照邮政法律、法规的规定，承担赔偿责任"⟩
theorem rule_16f0dc247c9c_26 (e : Evidence) :
    favorable (review check_16f0dc247c9c_26 e) ↔ supported check_16f0dc247c9c_26 e :=
  review_iff check_16f0dc247c9c_26 e
example : tests check_16f0dc247c9c_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第五十一条（节选）　在执行职务时，应当主动出示行政执法证件，依法行政，保护邮政通信秘密和用户的合法权益。
当时履责分支核对
-/
def check_16f0dc247c9c_51 : Rule := ⟨"在执行职务时", .atEvent, "", .duty, "主动出示行政执法证件，依法行政，保护邮政通信秘密和用户的合法权益"⟩
theorem rule_16f0dc247c9c_51 (e : Evidence) :
    favorable (review check_16f0dc247c9c_51 e) ↔ supported check_16f0dc247c9c_51 e :=
  review_iff check_16f0dc247c9c_51 e
example : tests check_16f0dc247c9c_51 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018369a7cffb1c68
原文节选
第十一条（节选）　企业工会法定代表人和企业法定代表人分别担任职工一方与企业方的首席代表，因故不能担任的，应当书面委托一名代表担任。
条件履责分支核对
-/
def check_a9f5c93d8fb4_11 : Rule := ⟨"企业工会法定代表人和企业法定代表人分别担任职工一方与企业方的首席代表，因故不能担任的", .caseFact, "", .duty, "书面委托一名代表担任"⟩
theorem rule_a9f5c93d8fb4_11 (e : Evidence) :
    favorable (review check_a9f5c93d8fb4_11 e) ↔ supported check_a9f5c93d8fb4_11 e :=
  review_iff check_a9f5c93d8fb4_11 e
example : tests check_a9f5c93d8fb4_11 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第八条（节选）　在用非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的，应当加装或者更换符合要求的污染控制装置。
条件履责分支核对
-/
def check_272ee52d9bcb_8 : Rule := ⟨"在用非道路移动机械未安装污染控制装置或者污染控制装置不符合要求，不能达标排放的", .caseFact, "", .duty, "加装或者更换符合要求的污染控制装置"⟩
theorem rule_272ee52d9bcb_8 (e : Evidence) :
    favorable (review check_272ee52d9bcb_8 e) ↔ supported check_272ee52d9bcb_8 e :=
  review_iff check_272ee52d9bcb_8 e
example : tests check_272ee52d9bcb_8 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第二十一条（节选）　因龙虎山和龟峰风景名胜区及其外围保护地带内原有建设项目或者设施的拆除、迁出，给公民、法人或者其他组织的财产造成损失的，应当依法给予补偿。
条件履责分支核对
-/
def check_f49e4e0b1b01_21 : Rule := ⟨"因龙虎山和龟峰风景名胜区及其外围保护地带内原有建设项目或者设施的拆除、迁出，给公民、法人或者其他组织的财产造成损失的", .caseFact, "", .duty, "依法给予补偿"⟩
theorem rule_f49e4e0b1b01_21 (e : Evidence) :
    favorable (review check_f49e4e0b1b01_21 e) ↔ supported check_f49e4e0b1b01_21 e :=
  review_iff check_f49e4e0b1b01_21 e
example : tests check_f49e4e0b1b01_21 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十三条（节选）　高效集约发展区内的各级人民政府及有关部门，在进行开发建设决策或者建设项目审批时，应当优先考虑自然资源条件、生态环境的承载能力和上级人民政府核定的主要污染物排放总量控制指标，以法律、法规及鄱阳湖生态经济区规划、环境影响评价文件为依据。
当时履责分支核对
-/
def check_ec50cc93b5b7_33 : Rule := ⟨"高效集约发展区内的各级人民政府及有关部门，在进行开发建设决策或者建设项目审批时", .atEvent, "", .duty, "优先考虑自然资源条件、生态环境的承载能力和上级人民政府核定的主要污染物排放总量控制指标，以法律、法规及鄱阳湖生态经济区规划、环境影响评价文件为依据"⟩
theorem rule_ec50cc93b5b7_33 (e : Evidence) :
    favorable (review check_ec50cc93b5b7_33 e) ↔ supported check_ec50cc93b5b7_33 e :=
  review_iff check_ec50cc93b5b7_33 e
example : tests check_ec50cc93b5b7_33 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
