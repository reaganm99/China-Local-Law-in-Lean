import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第二十五条（节选）　开发建设商品房、保障性住房以及城中村、棚户区改造涉及的房屋建设等住宅建设项目，需要配套建设中小学校、幼儿园的，市、县（市、区）人民政府或者有关建设单位应当按照中小学校、幼儿园布局专项规划配建小学、初中和幼儿园。
条件履责分支核对
-/
def check_664e89766914_25 : Rule := ⟨"开发建设商品房、保障性住房以及城中村、棚户区改造涉及的房屋建设等住宅建设项目，需要配套建设中小学校、幼儿园的", .caseFact, "市、县（市、区）人民政府或者有关建设单位", .duty, "按照中小学校、幼儿园布局专项规划配建小学、初中和幼儿园"⟩
theorem rule_664e89766914_25 (e : Evidence) :
    favorable (review check_664e89766914_25 e) ↔ supported check_664e89766914_25 e :=
  review_iff check_664e89766914_25 e
example : tests check_664e89766914_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第二十六条（节选）　以出让方式供地的，建设单位自愿将其建设的中小学校、幼儿园无偿移交政府举办的，建设单位应当与教育行政部门在办理住宅建设项目配建中小学校、幼儿园用地手续前签订协议，明确配建中小学校、幼儿园的性质、建设标准和建成后无偿移交教育行政部门等内容。
条件履责分支核对
-/
def check_664e89766914_26 : Rule := ⟨"以出让方式供地的，建设单位自愿将其建设的中小学校、幼儿园无偿移交政府举办的", .caseFact, "建设单位", .duty, "与教育行政部门在办理住宅建设项目配建中小学校、幼儿园用地手续前签订协议，明确配建中小学校、幼儿园的性质、建设标准和建成后无偿移交教育行政部门等内容"⟩
theorem rule_664e89766914_26 (e : Evidence) :
    favorable (review check_664e89766914_26 e) ↔ supported check_664e89766914_26 e :=
  review_iff check_664e89766914_26 e
example : tests check_664e89766914_26 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第二十条（节选）　市、县（市、区）人民政府体育行政部门免费提供的体育设施，超出使用年限或者损坏的，其管理或者受赠单位应当向市、县（市、区）体育行政部门申请报废并更换。
条件履责分支核对
-/
def check_c7284fbcbe79_20 : Rule := ⟨"市、县（市、区）人民政府体育行政部门免费提供的体育设施，超出使用年限或者损坏的", .caseFact, "其管理或者受赠单位", .duty, "向市、县（市、区）体育行政部门申请报废并更换"⟩
theorem rule_c7284fbcbe79_20 (e : Evidence) :
    favorable (review check_c7284fbcbe79_20 e) ↔ supported check_c7284fbcbe79_20 e :=
  review_iff check_c7284fbcbe79_20 e
example : tests check_c7284fbcbe79_20 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第四十八条（节选）　对游人在公园内因意外事故造成人身伤害和财产损失的，应当分清责任，依法处理。
条件履责分支核对
-/
def check_22daefde6d10_48 : Rule := ⟨"对游人在公园内因意外事故造成人身伤害和财产损失的", .caseFact, "", .duty, "分清责任，依法处理"⟩
theorem rule_22daefde6d10_48 (e : Evidence) :
    favorable (review check_22daefde6d10_48 e) ↔ supported check_22daefde6d10_48 e :=
  review_iff check_22daefde6d10_48 e
example : tests check_22daefde6d10_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十四条（节选）　在兰村泉域水资源保护区内，无替代水源需要开凿或者更新水井的，应当报具有审批权限的部门批准。
条件履责分支核对
-/
def check_d37420083469_14 : Rule := ⟨"在兰村泉域水资源保护区内，无替代水源需要开凿或者更新水井的", .caseFact, "", .duty, "报具有审批权限的部门批准"⟩
theorem rule_d37420083469_14 (e : Evidence) :
    favorable (review check_d37420083469_14 e) ↔ supported check_d37420083469_14 e :=
  review_iff check_d37420083469_14 e
example : tests check_d37420083469_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十三条（节选）　因城乡建设确需拆除博物馆或者改变其功能、用途的，应当依照有关法律、行政法规的规定重建或者迁建，并坚持先建设后拆除的原则。
条件履责分支核对
-/
def check_d61fdf7a08d0_13 : Rule := ⟨"因城乡建设确需拆除博物馆或者改变其功能、用途的", .caseFact, "", .duty, "依照有关法律、行政法规的规定重建或者迁建，并坚持先建设后拆除的原则"⟩
theorem rule_d61fdf7a08d0_13 (e : Evidence) :
    favorable (review check_d61fdf7a08d0_13 e) ↔ supported check_d61fdf7a08d0_13 e :=
  review_iff check_d61fdf7a08d0_13 e
example : tests check_d61fdf7a08d0_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第二十四条（节选）　在新型墙体材料专项基金取消前，已缴纳专项基金的建设单位，在建筑工程中按照设计要求全部使用新型墙体材料的，市新型墙体材料管理机构或者县（市）新型墙体材料主管部门应当全额返退建设单位缴纳的专项基金；
条件履责分支核对
-/
def check_fa05841297a5_24 : Rule := ⟨"在新型墙体材料专项基金取消前，已缴纳专项基金的建设单位，在建筑工程中按照设计要求全部使用新型墙体材料的", .caseFact, "市新型墙体材料管理机构或者县（市）新型墙体材料主管部门", .duty, "全额返退建设单位缴纳的专项基金"⟩
theorem rule_fa05841297a5_24 (e : Evidence) :
    favorable (review check_fa05841297a5_24 e) ↔ supported check_fa05841297a5_24 e :=
  review_iff check_fa05841297a5_24 e
example : tests check_fa05841297a5_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第十八条（节选）　新建、改建、扩建建设项目，需要配套建设和设置城乡环境卫生设施的，建设单位应当依法建设，并与主体工程同时规划、同时设计、同时施工和同时验收。
条件履责分支核对
-/
def check_a40f2a7cf73e_18 : Rule := ⟨"新建、改建、扩建建设项目，需要配套建设和设置城乡环境卫生设施的", .caseFact, "建设单位", .duty, "依法建设，并与主体工程同时规划、同时设计、同时施工和同时验收"⟩
theorem rule_a40f2a7cf73e_18 (e : Evidence) :
    favorable (review check_a40f2a7cf73e_18 e) ↔ supported check_a40f2a7cf73e_18 e :=
  review_iff check_a40f2a7cf73e_18 e
example : tests check_a40f2a7cf73e_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
原文节选
第二十四条（节选）　进行工程施工，影响城乡环境卫生设施正常使用的，施工单位应当事先征得城乡环境卫生设施产权单位或者管理单位的同意，并在施工中采取相应保护措施保证设施的正常使用。
条件履责分支核对
-/
def check_a40f2a7cf73e_24 : Rule := ⟨"进行工程施工，影响城乡环境卫生设施正常使用的", .caseFact, "施工单位", .duty, "事先征得城乡环境卫生设施产权单位或者管理单位的同意，并在施工中采取相应保护措施保证设施的正常使用"⟩
theorem rule_a40f2a7cf73e_24 (e : Evidence) :
    favorable (review check_a40f2a7cf73e_24 e) ↔ supported check_a40f2a7cf73e_24 e :=
  review_iff check_a40f2a7cf73e_24 e
example : tests check_a40f2a7cf73e_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十二条（节选）　因基本建设等需要临时用水的，应当到县级以上人民政府行政审批部门申请临时用水计划指标，持批准文件到城市公共供水企业办理有关手续。
条件履责分支核对
-/
def check_ab59f7882512_12 : Rule := ⟨"因基本建设等需要临时用水的", .caseFact, "", .duty, "到县级以上人民政府行政审批部门申请临时用水计划指标，持批准文件到城市公共供水企业办理有关手续"⟩
theorem rule_ab59f7882512_12 (e : Evidence) :
    favorable (review check_ab59f7882512_12 e) ↔ supported check_ab59f7882512_12 e :=
  review_iff check_ab59f7882512_12 e
example : tests check_ab59f7882512_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第三十七条（节选）　经测定，确认被测房间供热温度不达标，属于供热单位原因的，供热单位应当采取措施，保证供热温度达到规定标准。
条件履责分支核对
-/
def check_0d7fe684ef23_37 : Rule := ⟨"经测定，确认被测房间供热温度不达标，属于供热单位原因的", .caseFact, "供热单位", .duty, "采取措施，保证供热温度达到规定标准"⟩
theorem rule_0d7fe684ef23_37 (e : Evidence) :
    favorable (review check_0d7fe684ef23_37 e) ↔ supported check_0d7fe684ef23_37 e :=
  review_iff check_0d7fe684ef23_37 e
example : tests check_0d7fe684ef23_37 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十七条（节选）　对城市道路造成损坏的，责任人应当根据损坏程度，按照市政工程维护定额计算的修复费用，予以赔偿。
条件履责分支核对
-/
def check_4875b17260ec_27 : Rule := ⟨"对城市道路造成损坏的", .caseFact, "责任人", .duty, "根据损坏程度，按照市政工程维护定额计算的修复费用，予以赔偿"⟩
theorem rule_4875b17260ec_27 (e : Evidence) :
    favorable (review check_4875b17260ec_27 e) ↔ supported check_4875b17260ec_27 e :=
  review_iff check_4875b17260ec_27 e
example : tests check_4875b17260ec_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十七条（节选）　钢铁、石油、有色金属、电力、焦化、建材、冶金、化工等企业生产过程中排放粉尘、硫化物和氮氧化物的，应当采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施。
条件履责分支核对
-/
def check_a835eea91058_17 : Rule := ⟨"钢铁、石油、有色金属、电力、焦化、建材、冶金、化工等企业生产过程中排放粉尘、硫化物和氮氧化物的", .caseFact, "", .duty, "采用清洁生产工艺，配套建设除尘、脱硫、脱硝等装置，或者采取技术改造等其他控制大气污染物排放的措施"⟩
theorem rule_a835eea91058_17 (e : Evidence) :
    favorable (review check_a835eea91058_17 e) ↔ supported check_a835eea91058_17 e :=
  review_iff check_a835eea91058_17 e
example : tests check_a835eea91058_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第十二条（节选）　由于人为或者自然因素，致使天然林受到毁坏的，各级人民政府应当采取补救措施，尽快恢复森林植被。
条件履责分支核对
-/
def check_66330a78c297_12 : Rule := ⟨"由于人为或者自然因素，致使天然林受到毁坏的", .caseFact, "各级人民政府", .duty, "采取补救措施，尽快恢复森林植被"⟩
theorem rule_66330a78c297_12 (e : Evidence) :
    favorable (review check_66330a78c297_12 e) ↔ supported check_66330a78c297_12 e :=
  review_iff check_66330a78c297_12 e
example : tests check_66330a78c297_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第十四条（节选）　城市新建居民区和旧城改造配套建设的幼儿园，属于政府投资的，应当在竣工验收后三个月内移交市、县（市、区）人民政府教育行政部门。
条件履责分支核对
-/
def check_b700a3725558_14 : Rule := ⟨"城市新建居民区和旧城改造配套建设的幼儿园，属于政府投资的", .caseFact, "", .duty, "在竣工验收后三个月内移交市、县（市、区）人民政府教育行政部门"⟩
theorem rule_b700a3725558_14 (e : Evidence) :
    favorable (review check_b700a3725558_14 e) ↔ supported check_b700a3725558_14 e :=
  review_iff check_b700a3725558_14 e
example : tests check_b700a3725558_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二十七条（节选）　凡车身有明显污迹，车底、车轮附有大量泥沙，影响环境卫生和市容观瞻的，应当清洗干净。
条件履责分支核对
-/
def check_978e1ca95937_27 : Rule := ⟨"凡车身有明显污迹，车底、车轮附有大量泥沙，影响环境卫生和市容观瞻的", .caseFact, "", .duty, "清洗干净"⟩
theorem rule_978e1ca95937_27 (e : Evidence) :
    favorable (review check_978e1ca95937_27 e) ↔ supported check_978e1ca95937_27 e :=
  review_iff check_978e1ca95937_27 e
example : tests check_978e1ca95937_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十四条（节选）　在晋祠泉域水资源保护区内，无替代水源需要开凿或者更新水井的，应当报具有审批权限的部门批准。
条件履责分支核对
-/
def check_5289593fbb88_14 : Rule := ⟨"在晋祠泉域水资源保护区内，无替代水源需要开凿或者更新水井的", .caseFact, "", .duty, "报具有审批权限的部门批准"⟩
theorem rule_5289593fbb88_14 (e : Evidence) :
    favorable (review check_5289593fbb88_14 e) ↔ supported check_5289593fbb88_14 e :=
  review_iff check_5289593fbb88_14 e
example : tests check_5289593fbb88_14 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十条（节选）　法规草案起草过程中，市人民代表大会有关专门委员会或者常务委员会工作机构应当提前参与法规草案起草工作，了解情况，提出建议和意见。
期间履责分支核对
-/
def check_ed9f88aacf0d_20 : Rule := ⟨"法规草案起草过程中", .during, "市人民代表大会有关专门委员会或者常务委员会工作机构", .duty, "提前参与法规草案起草工作，了解情况，提出建议和意见"⟩
theorem rule_ed9f88aacf0d_20 (e : Evidence) :
    favorable (review check_ed9f88aacf0d_20 e) ↔ supported check_ed9f88aacf0d_20 e :=
  review_iff check_ed9f88aacf0d_20 e
example : tests check_ed9f88aacf0d_20 =
    [.pending, .pending, .pending, .pending, .performed, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四十五条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，法制工作委员会可以对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_ed9f88aacf0d_45 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "法制工作委员会", .permission, "对法规案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ed9f88aacf0d_45 (e : Evidence) :
    favorable (review check_ed9f88aacf0d_45 e) ↔ supported check_ed9f88aacf0d_45 e :=
  review_iff check_ed9f88aacf0d_45 e
example : tests check_ed9f88aacf0d_45 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第六十六条（节选）　对于道路交通安全违法行为情节轻微，未影响道路通行和安全的，应当指出违法行为，给予口头警告，及时纠正后放行。
条件履责分支核对
-/
def check_58a46af76686_66 : Rule := ⟨"对于道路交通安全违法行为情节轻微，未影响道路通行和安全的", .caseFact, "", .duty, "指出违法行为，给予口头警告，及时纠正后放行"⟩
theorem rule_58a46af76686_66 (e : Evidence) :
    favorable (review check_58a46af76686_66 e) ↔ supported check_58a46af76686_66 e :=
  review_iff check_58a46af76686_66 e
example : tests check_58a46af76686_66 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
