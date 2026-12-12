import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第四十条（节选）　工会、职工或者其他有关组织和个人，发现企业在签订、履行工资集体协议过程中有违反本条例规定的，可以向人力资源和社会保障主管部门投诉或者举报。
条件授权分支核对
-/
def check_724d51797d69_40 : Rule := ⟨"工会、职工或者其他有关组织和个人，发现企业在签订、履行工资集体协议过程中有违反本条例规定的", .caseFact, "", .permission, "向人力资源和社会保障主管部门投诉或者举报"⟩
theorem rule_724d51797d69_40 (e : Evidence) :
    favorable (review check_724d51797d69_40 e) ↔ supported check_724d51797d69_40 e :=
  review_iff check_724d51797d69_40 e
example : tests check_724d51797d69_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十九条（节选）　业主大会、业主委员会作出决定以及物业服务企业履行法律、法规和本条例规定的职责，与业主、物业使用人发生纠纷的，相关当事人可以申请所在地的人民调解组织进行调处或者请求镇（乡）人民政府、街道办事处、区（县、市）物业主管等部门依法处理。
条件授权分支核对
-/
def check_b4d71d310d83_79 : Rule := ⟨"业主大会、业主委员会作出决定以及物业服务企业履行法律、法规和本条例规定的职责，与业主、物业使用人发生纠纷的", .caseFact, "相关当事人", .permission, "申请所在地的人民调解组织进行调处或者请求镇（乡）人民政府、街道办事处、区（县、市）物业主管等部门依法处理"⟩
theorem rule_b4d71d310d83_79 (e : Evidence) :
    favorable (review check_b4d71d310d83_79 e) ↔ supported check_b4d71d310d83_79 e :=
  review_iff check_b4d71d310d83_79 e
example : tests check_b4d71d310d83_79 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第十二条（节选）　确因故障、检修等原因无法运行的，应当采取停产或者减产等减污措施，并及时报告所在地生态环境主管部门。
条件履责分支核对
-/
def check_9ffaadf3ac04_12 : Rule := ⟨"确因故障、检修等原因无法运行的", .caseFact, "", .duty, "采取停产或者减产等减污措施，并及时报告所在地生态环境主管部门"⟩
theorem rule_9ffaadf3ac04_12 (e : Evidence) :
    favorable (review check_9ffaadf3ac04_12 e) ↔ supported check_9ffaadf3ac04_12 e :=
  review_iff check_9ffaadf3ac04_12 e
example : tests check_9ffaadf3ac04_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第十五条（节选）　信息化工程竣工后，建设单位应当按照国家标准或者行业标准进行性能测试，并按照国家有关规定进行验收。
事后履责分支核对
-/
def check_ee8ab006d478_15 : Rule := ⟨"信息化工程竣工后", .after, "建设单位", .duty, "按照国家标准或者行业标准进行性能测试，并按照国家有关规定进行验收"⟩
theorem rule_ee8ab006d478_15 (e : Evidence) :
    favorable (review check_ee8ab006d478_15 e) ↔ supported check_ee8ab006d478_15 e :=
  review_iff check_ee8ab006d478_15 e
example : tests check_ee8ab006d478_15 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三十五条（节选）　道路停车泊位实行收费使用的，应当在明显位置设立收费停放标志牌，标明按照价格主管部门核定的停车费价格，并根据需要配备专业管理人员或者自动收费装置。
条件履责分支核对
-/
def check_26dac7a75827_35 : Rule := ⟨"道路停车泊位实行收费使用的", .caseFact, "", .duty, "在明显位置设立收费停放标志牌，标明按照价格主管部门核定的停车费价格，并根据需要配备专业管理人员或者自动收费装置"⟩
theorem rule_26dac7a75827_35 (e : Evidence) :
    favorable (review check_26dac7a75827_35 e) ↔ supported check_26dac7a75827_35 e :=
  review_iff check_26dac7a75827_35 e
example : tests check_26dac7a75827_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第十九条（节选）　租赁期间，承租人经出租人同意将出租房的全部或者部分转租的，应当以书面形式明确转租后租赁关系各方当事人的消防安全责任。
条件履责分支核对
-/
def check_51ede8742c23_19 : Rule := ⟨"租赁期间，承租人经出租人同意将出租房的全部或者部分转租的", .caseFact, "", .duty, "以书面形式明确转租后租赁关系各方当事人的消防安全责任"⟩
theorem rule_51ede8742c23_19 (e : Evidence) :
    favorable (review check_51ede8742c23_19 e) ↔ supported check_51ede8742c23_19 e :=
  review_iff check_51ede8742c23_19 e
example : tests check_51ede8742c23_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第四十三条（节选）　拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对地方性法规草案中主要制度规范的可行性、地方性法规的出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_ff1c158752a9_43 : Rule := ⟨"拟提请常务委员会审议通过的地方性法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对地方性法规草案中主要制度规范的可行性、地方性法规的出台时机、地方性法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_ff1c158752a9_43 (e : Evidence) :
    favorable (review check_ff1c158752a9_43 e) ↔ supported check_ff1c158752a9_43 e :=
  review_iff check_ff1c158752a9_43 e
example : tests check_ff1c158752a9_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十八条（节选）　国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的，可以向常务委员会提出修改或者废止的意见、建议。
条件授权分支核对
-/
def check_ff1c158752a9_58 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民发现地方性法规的内容与法律、行政法规相抵触，或者与相关地方性法规不协调，或者不适应新的形势要求的", .caseFact, "", .permission, "向常务委员会提出修改或者废止的意见、建议"⟩
theorem rule_ff1c158752a9_58 (e : Evidence) :
    favorable (review check_ff1c158752a9_58 e) ↔ supported check_ff1c158752a9_58 e :=
  review_iff check_ff1c158752a9_58 e
example : tests check_ff1c158752a9_58 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第二十六条（节选）　当事人不愿协商、调解的，或者协商、调解不成的，可以依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁。
条件授权分支核对
-/
def check_3009c9eba3c9_26 : Rule := ⟨"当事人不愿协商、调解的，或者协商、调解不成的", .caseFact, "", .permission, "依据合同中的仲裁条款或者事后达成的书面仲裁协议，提交仲裁机构仲裁"⟩
theorem rule_3009c9eba3c9_26 (e : Evidence) :
    favorable (review check_3009c9eba3c9_26 e) ↔ supported check_3009c9eba3c9_26 e :=
  review_iff check_3009c9eba3c9_26 e
example : tests check_3009c9eba3c9_26 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第五十条（节选）　在符合规划要求的前提下，有关单位或者个人在原址上重建、改建房屋的，应当依法取得建设工程规划许可证或者乡村建设规划许可证。
条件履责分支核对
-/
def check_b3a1bd18e58b_50 : Rule := ⟨"在符合规划要求的前提下，有关单位或者个人在原址上重建、改建房屋的", .caseFact, "", .duty, "依法取得建设工程规划许可证或者乡村建设规划许可证"⟩
theorem rule_b3a1bd18e58b_50 (e : Evidence) :
    favorable (review check_b3a1bd18e58b_50 e) ↔ supported check_b3a1bd18e58b_50 e :=
  review_iff check_b3a1bd18e58b_50 e
example : tests check_b3a1bd18e58b_50 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第三十一条（节选）　学校、医院、体育场馆、车站、商场等大型公共建筑交付使用后，其房屋使用安全责任人在房屋使用年限达到合理使用年限三分之二时，应当申请房屋安全鉴定。
当时履责分支核对
-/
def check_2106932b6914_31 : Rule := ⟨"学校、医院、体育场馆、车站、商场等大型公共建筑交付使用后，其房屋使用安全责任人在房屋使用年限达到合理使用年限三分之二时", .atEvent, "", .duty, "申请房屋安全鉴定"⟩
theorem rule_2106932b6914_31 (e : Evidence) :
    favorable (review check_2106932b6914_31 e) ↔ supported check_2106932b6914_31 e :=
  review_iff check_2106932b6914_31 e
example : tests check_2106932b6914_31 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第三十五条（节选）　房屋安全鉴定机构受理申请并现场勘察后，认为需要申请人提供房屋检测、测绘或者设计复核资料的，应当告知申请人委托具有相应资质的单位进行检测、测绘或者设计复核。
条件履责分支核对
-/
def check_2106932b6914_35 : Rule := ⟨"房屋安全鉴定机构受理申请并现场勘察后，认为需要申请人提供房屋检测、测绘或者设计复核资料的", .caseFact, "", .duty, "告知申请人委托具有相应资质的单位进行检测、测绘或者设计复核"⟩
theorem rule_2106932b6914_35 (e : Evidence) :
    favorable (review check_2106932b6914_35 e) ↔ supported check_2106932b6914_35 e :=
  review_iff check_2106932b6914_35 e
example : tests check_2106932b6914_35 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第四十二条（节选）　市和县（市）区人民政府依照城乡规划法律、法规的有关规定，组织实施对国有土地上危险房屋集中地段进行旧城区改建的，可以对危险房屋依法征收和补偿。
条件授权分支核对
-/
def check_2106932b6914_42 : Rule := ⟨"市和县（市）区人民政府依照城乡规划法律、法规的有关规定，组织实施对国有土地上危险房屋集中地段进行旧城区改建的", .caseFact, "", .permission, "对危险房屋依法征收和补偿"⟩
theorem rule_2106932b6914_42 (e : Evidence) :
    favorable (review check_2106932b6914_42 e) ↔ supported check_2106932b6914_42 e :=
  review_iff check_2106932b6914_42 e
example : tests check_2106932b6914_42 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十八条（节选）　城市更新项目在符合国土空间详细规划的前提下，依法改变用地性质、容积率等规划条件的，应当重新签订土地使用权出让合同或者对原合同进行变更。
条件履责分支核对
-/
def check_f29068d5e79f_48 : Rule := ⟨"城市更新项目在符合国土空间详细规划的前提下，依法改变用地性质、容积率等规划条件的", .caseFact, "", .duty, "重新签订土地使用权出让合同或者对原合同进行变更"⟩
theorem rule_f29068d5e79f_48 (e : Evidence) :
    favorable (review check_f29068d5e79f_48 e) ↔ supported check_f29068d5e79f_48 e :=
  review_iff check_f29068d5e79f_48 e
example : tests check_f29068d5e79f_48 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十条（节选）　在用机动车经修理或者采用控制技术后，大气污染物排放仍不符合在用机动车排放标准的，或者在检测有效期届满后连续三个检验周期内未能取得机动车检验合格标志的，应当按照国家规定强制报废。
条件履责分支核对
-/
def check_32273f68a95a_40 : Rule := ⟨"在用机动车经修理或者采用控制技术后，大气污染物排放仍不符合在用机动车排放标准的，或者在检测有效期届满后连续三个检验周期内未能取得机动车检验合格标志的", .caseFact, "", .duty, "按照国家规定强制报废"⟩
theorem rule_32273f68a95a_40 (e : Evidence) :
    favorable (review check_32273f68a95a_40 e) ↔ supported check_32273f68a95a_40 e :=
  review_iff check_32273f68a95a_40 e
example : tests check_32273f68a95a_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第十五条（节选）　社区配套建设的居家养老服务用房，经验收合格后，建设单位应当按照土地出让合同等约定，及时移交给镇（乡）人民政府、街道办事处管理；
事后履责分支核对
-/
def check_ee6df81f37b6_15 : Rule := ⟨"社区配套建设的居家养老服务用房，经验收合格后", .after, "建设单位", .duty, "按照土地出让合同等约定，及时移交给镇（乡）人民政府、街道办事处管理"⟩
theorem rule_ee6df81f37b6_15 (e : Evidence) :
    favorable (review check_ee6df81f37b6_15 e) ↔ supported check_ee6df81f37b6_15 e :=
  review_iff check_ee6df81f37b6_15 e
example : tests check_ee6df81f37b6_15 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第四十条（节选）　老年人的子女和其他依法负有赡养、扶养义务的人，拒绝履行赡养、扶养义务的，村民委员会、居民委员会、老年人组织或者赡养人、扶养人所在单位应当给予批评教育，并督促其履行。
条件履责分支核对
-/
def check_ee6df81f37b6_40 : Rule := ⟨"老年人的子女和其他依法负有赡养、扶养义务的人，拒绝履行赡养、扶养义务的", .caseFact, "村民委员会、居民委员会、老年人组织或者赡养人、扶养人所在单位", .duty, "给予批评教育，并督促其履行"⟩
theorem rule_ee6df81f37b6_40 (e : Evidence) :
    favorable (review check_ee6df81f37b6_40 e) ↔ supported check_ee6df81f37b6_40 e :=
  review_iff check_ee6df81f37b6_40 e
example : tests check_ee6df81f37b6_40 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十三条（节选）　工会劳动保障法律监督员工作成绩显著的，工会应当予以表彰奖励。
条件履责分支核对
-/
def check_832f856add25_13 : Rule := ⟨"工会劳动保障法律监督员工作成绩显著的", .caseFact, "工会", .duty, "予以表彰奖励"⟩
theorem rule_832f856add25_13 (e : Evidence) :
    favorable (review check_832f856add25_13 e) ↔ supported check_832f856add25_13 e :=
  review_iff check_832f856add25_13 e
example : tests check_832f856add25_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十七条（节选）　为慈善事业做出较大贡献的个人或者其近亲属面临生活困难，向慈善组织提出帮扶申请的，慈善组织可以优先给予帮扶。
条件授权分支核对
-/
def check_f432637d663b_27 : Rule := ⟨"为慈善事业做出较大贡献的个人或者其近亲属面临生活困难，向慈善组织提出帮扶申请的", .caseFact, "慈善组织", .permission, "优先给予帮扶"⟩
theorem rule_f432637d663b_27 (e : Evidence) :
    favorable (review check_f432637d663b_27 e) ↔ supported check_f432637d663b_27 e :=
  review_iff check_f432637d663b_27 e
example : tests check_f432637d663b_27 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第三十条（节选）　有关部门和单位未按照本条例规定履行文明行为促进工作职责，情节严重，社会反响强烈的，可以对其不履行职责的违法情形采取适当方式予以曝光。
条件授权分支核对
-/
def check_c76c2ac3b521_30 : Rule := ⟨"有关部门和单位未按照本条例规定履行文明行为促进工作职责，情节严重，社会反响强烈的", .caseFact, "", .permission, "对其不履行职责的违法情形采取适当方式予以曝光"⟩
theorem rule_c76c2ac3b521_30 (e : Evidence) :
    favorable (review check_c76c2ac3b521_30 e) ↔ supported check_c76c2ac3b521_30 e :=
  review_iff check_c76c2ac3b521_30 e
example : tests check_c76c2ac3b521_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第十五条（节选）　交通、规划、建设、城市管理等管理部门在制定道路建设规划、客运线路及站点规划时，应当兼顾旅游发展需要，合理安排旅游景区至市（城）区的公交客运线路、设置公共停车场（站）以及交通引导标识牌等配套设施。
当时履责分支核对
-/
def check_3973bc4a6843_15 : Rule := ⟨"交通、规划、建设、城市管理等管理部门在制定道路建设规划、客运线路及站点规划时", .atEvent, "", .duty, "兼顾旅游发展需要，合理安排旅游景区至市（城）区的公交客运线路、设置公共停车场（站）以及交通引导标识牌等配套设施"⟩
theorem rule_3973bc4a6843_15 (e : Evidence) :
    favorable (review check_3973bc4a6843_15 e) ↔ supported check_3973bc4a6843_15 e :=
  review_iff check_3973bc4a6843_15 e
example : tests check_3973bc4a6843_15 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第十七条（节选）　确需改变原批准用途的，应当按本条例规定重新办理手续。
条件履责分支核对
-/
def check_f9bcf2b6665a_17 : Rule := ⟨"确需改变原批准用途的", .caseFact, "", .duty, "按本条例规定重新办理手续"⟩
theorem rule_f9bcf2b6665a_17 (e : Evidence) :
    favorable (review check_f9bcf2b6665a_17 e) ↔ supported check_f9bcf2b6665a_17 e :=
  review_iff check_f9bcf2b6665a_17 e
example : tests check_f9bcf2b6665a_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第二十六条（节选）　气象、城乡规划、住房和城乡建设、城市管理、水利等机构和部门在编制相关规划时，应当因地制宜采取屋顶绿化、透水铺装、增加雨水收集利用设施等措施，有效控制雨水径流，实现雨水自然积存、自然渗透、自然净化的城市发展方式。
当时履责分支核对
-/
def check_ef22c24a3374_26 : Rule := ⟨"气象、城乡规划、住房和城乡建设、城市管理、水利等机构和部门在编制相关规划时", .atEvent, "", .duty, "因地制宜采取屋顶绿化、透水铺装、增加雨水收集利用设施等措施，有效控制雨水径流，实现雨水自然积存、自然渗透、自然净化的城市发展方式"⟩
theorem rule_ef22c24a3374_26 (e : Evidence) :
    favorable (review check_ef22c24a3374_26 e) ↔ supported check_ef22c24a3374_26 e :=
  review_iff check_ef22c24a3374_26 e
example : tests check_ef22c24a3374_26 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十八条（节选）　在水库、渠道设置或者扩大排污口，排污单位在向环境保护部门申报之前，必须征得水行政主管部门的同意。
事前履责分支核对
-/
def check_684860845023_28 : Rule := ⟨"在水库、渠道设置或者扩大排污口，排污单位在向环境保护部门申报之前", .before, "", .duty, "征得水行政主管部门的同意"⟩
theorem rule_684860845023_28 (e : Evidence) :
    favorable (review check_684860845023_28 e) ↔ supported check_684860845023_28 e :=
  review_iff check_684860845023_28 e
example : tests check_684860845023_28 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第十五条（节选）　水行政主管部门在开展河道日常巡查监管中，发现重点污染物排放总量超过控制指标的，或者水功能区的水质未达到水域使用功能对水质的要求的，应当及时向生态环境主管部门通报，并报告本级人民政府。
条件履责分支核对
-/
def check_4b613b7f200e_15 : Rule := ⟨"水行政主管部门在开展河道日常巡查监管中，发现重点污染物排放总量超过控制指标的，或者水功能区的水质未达到水域使用功能对水质的要求的", .caseFact, "", .duty, "及时向生态环境主管部门通报，并报告本级人民政府"⟩
theorem rule_4b613b7f200e_15 (e : Evidence) :
    favorable (review check_4b613b7f200e_15 e) ↔ supported check_4b613b7f200e_15 e :=
  review_iff check_4b613b7f200e_15 e
example : tests check_4b613b7f200e_15 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第三十四条（节选）　需要在地下室、半地下室等区域或者人员密集的公共场所安装燃气设施的，应当按照国家标准和技术规范安装燃气泄漏报警和紧急切断等装置，并定期检测或者维修、更新。
条件履责分支核对
-/
def check_96e9ff15fea7_34 : Rule := ⟨"需要在地下室、半地下室等区域或者人员密集的公共场所安装燃气设施的", .caseFact, "", .duty, "按照国家标准和技术规范安装燃气泄漏报警和紧急切断等装置，并定期检测或者维修、更新"⟩
theorem rule_96e9ff15fea7_34 (e : Evidence) :
    favorable (review check_96e9ff15fea7_34 e) ↔ supported check_96e9ff15fea7_34 e :=
  review_iff check_96e9ff15fea7_34 e
example : tests check_96e9ff15fea7_34 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第二十二条（节选）　管理责任人发现单位和个人未按照本条例第十六条规定投放生活垃圾的，应当及时劝阻，督促其按规定分类投放；
条件履责分支核对
-/
def check_1532cc55f251_22 : Rule := ⟨"管理责任人发现单位和个人未按照本条例第十六条规定投放生活垃圾的", .caseFact, "", .duty, "及时劝阻，督促其按规定分类投放"⟩
theorem rule_1532cc55f251_22 (e : Evidence) :
    favorable (review check_1532cc55f251_22 e) ↔ supported check_1532cc55f251_22 e :=
  review_iff check_1532cc55f251_22 e
example : tests check_1532cc55f251_22 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第十一条（节选）　市和沿象山港县（市）、区海洋、渔业、海事等行政主管部门在巡航监视中发现有违反法律、法规和本条例规定的行为时，应当立即制止，并采取必要措施，防止污染损害事态的扩大；
当时履责分支核对
-/
def check_28c97f0a803d_11 : Rule := ⟨"市和沿象山港县（市）、区海洋、渔业、海事等行政主管部门在巡航监视中发现有违反法律、法规和本条例规定的行为时", .atEvent, "", .duty, "立即制止，并采取必要措施，防止污染损害事态的扩大"⟩
theorem rule_28c97f0a803d_11 (e : Evidence) :
    favorable (review check_28c97f0a803d_11 e) ↔ supported check_28c97f0a803d_11 e :=
  review_iff check_28c97f0a803d_11 e
example : tests check_28c97f0a803d_11 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
