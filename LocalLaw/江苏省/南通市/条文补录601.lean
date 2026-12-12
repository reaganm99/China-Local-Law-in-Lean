import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第六条（节选）　不附法规草案文本的，应当提出立法的必要性、有关依据和规范的主要内容。
分句条件义务
-/
def check_c2046ba81427_6 : Branch := ⟨.d, "不附法规草案文本的", "", "提出立法的必要性、有关依据和规范的主要内容", ""⟩
theorem rule_c2046ba81427_6 (e) :
    evaluate check_c2046ba81427_6 e = .opposed ↔ Violated check_c2046ba81427_6 e :=
  conflict_iff _ _
example : tests check_c2046ba81427_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十五条（节选）　市场监督管理、人力资源和社会保障、税务、海关、商务等有关部门应当共享市场主体年度报告有关信息，不得要求市场主体重复提交。
义务与禁止
-/
def check_2def7840c361_15 : Branch := ⟨.db, "", "市场监督管理、人力资源和社会保障、税务、海关、商务等有关部门", "共享市场主体年度报告有关信息", "要求市场主体重复提交"⟩
theorem rule_2def7840c361_15 (e) :
    evaluate check_2def7840c361_15 e = .opposed ↔ Violated check_2def7840c361_15 e :=
  conflict_iff _ _
example : tests check_2def7840c361_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第十九条（节选）　任何单位不得擅自扩大收费范围、提高收费标准，不得向企业变相收费。
两项禁止
-/
def check_2def7840c361_19 : Branch := ⟨.bb, "", "任何单位", "擅自扩大收费范围、提高收费标准", "向企业变相收费"⟩
theorem rule_2def7840c361_19 (e) :
    evaluate check_2def7840c361_19 e = .opposed ↔ Violated check_2def7840c361_19 e :=
  conflict_iff _ _
example : tests check_2def7840c361_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第三十五条（节选）　住宅专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金。
分句条件义务
-/
def check_2af68e9d832a_35 : Branch := ⟨.d, "住宅专项维修资金余额不足首期筹集金额百分之三十的", "业主", "按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金", ""⟩
theorem rule_2af68e9d832a_35 (e) :
    evaluate check_2af68e9d832a_35 e = .opposed ↔ Violated check_2af68e9d832a_35 e :=
  conflict_iff _ _
example : tests check_2af68e9d832a_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第四十四条（节选）　实行政府指导价的，发展改革部门应当会同物业管理主管部门每三年内对物业服务等级标准以及相应的基准价与浮动幅度进行评估，并根据评估结果适时动态调整。
条件下的两项义务
-/
def check_2af68e9d832a_44 : Branch := ⟨.dd, "实行政府指导价的", "发展改革部门", "会同物业管理主管部门每三年内对物业服务等级标准以及相应的基准价与浮动幅度进行评估", "根据评估结果适时动态调整"⟩
theorem rule_2af68e9d832a_44 (e) :
    evaluate check_2af68e9d832a_44 e = .opposed ↔ Violated check_2af68e9d832a_44 e :=
  conflict_iff _ _
example : tests check_2af68e9d832a_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第三十四条（节选）　养老机构内部设置诊所、卫生所（室）、医务室或者护理站的，应当按照国家医养结合机构审批登记相关规定向卫生健康部门备案，符合条件的纳入基本医疗保险定点范围。
分句条件义务
-/
def check_0b0128ef2a8e_34 : Branch := ⟨.d, "养老机构内部设置诊所、卫生所（室）、医务室或者护理站的", "", "按照国家医养结合机构审批登记相关规定向卫生健康部门备案，符合条件的纳入基本医疗保险定点范围", ""⟩
theorem rule_0b0128ef2a8e_34 (e) :
    evaluate check_0b0128ef2a8e_34 e = .opposed ↔ Violated check_0b0128ef2a8e_34 e :=
  conflict_iff _ _
example : tests check_0b0128ef2a8e_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第七条（节选）　不能直接利用的，应当由具备相应条件的生产经营者进行综合利用或者无害化处置。
分句条件义务
-/
def check_3024b1473153_7 : Branch := ⟨.d, "不能直接利用的", "", "由具备相应条件的生产经营者进行综合利用或者无害化处置", ""⟩
theorem rule_3024b1473153_7 (e) :
    evaluate check_3024b1473153_7 e = .opposed ↔ Violated check_3024b1473153_7 e :=
  conflict_iff _ _
example : tests check_3024b1473153_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第二十六条（节选）　建筑垃圾中转调配场所、资源化利用场所、固定填埋场所达到原设计容量或者因其他原因导致无法继续从事贮存、利用、处置活动的，应当在停止运营三十日前告知所在地的县级人民政府城市管理部门，并采取措施防止污染环境。
条件下的两项义务
-/
def check_3024b1473153_26 : Branch := ⟨.dd, "建筑垃圾中转调配场所、资源化利用场所、固定填埋场所达到原设计容量或者因其他原因导致无法继续从事贮存、利用、处置活动的", "", "在停止运营三十日前告知所在地的县级人民政府城市管理部门", "采取措施防止污染环境"⟩
theorem rule_3024b1473153_26 (e) :
    evaluate check_3024b1473153_26 e = .opposed ↔ Violated check_3024b1473153_26 e :=
  conflict_iff _ _
example : tests check_3024b1473153_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第十二条（节选）　装饰装修涉及房屋楼面结构变动的，房屋使用安全责任人应当委托具有相应资质的施工单位按照许可决定内容进行施工，并经房屋使用安全责任人、设计单位、施工单位验收合格。
条件下的两项义务
-/
def check_e2a012d66b7d_12 : Branch := ⟨.dd, "装饰装修涉及房屋楼面结构变动的", "房屋使用安全责任人", "委托具有相应资质的施工单位按照许可决定内容进行施工", "经房屋使用安全责任人、设计单位、施工单位验收合格"⟩
theorem rule_e2a012d66b7d_12 (e) :
    evaluate check_e2a012d66b7d_12 e = .opposed ↔ Violated check_e2a012d66b7d_12 e :=
  conflict_iff _ _
example : tests check_e2a012d66b7d_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第十三条（节选）　劝阻、制止无效的，应当及时报告房屋所在地镇人民政府（街道办事处）或者有关部门。
分句条件义务
-/
def check_e2a012d66b7d_13 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告房屋所在地镇人民政府（街道办事处）或者有关部门", ""⟩
theorem rule_e2a012d66b7d_13 (e) :
    evaluate check_e2a012d66b7d_13 e = .opposed ↔ Violated check_e2a012d66b7d_13 e :=
  conflict_iff _ _
example : tests check_e2a012d66b7d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858512fb281211
原文节选
第二十条（节选）　经鉴定属于危险房屋的，房屋使用安全责任人应当按照危险房屋治理通知书提出的意见和期限完成治理，消除危险；
分句条件义务
-/
def check_e2a012d66b7d_20 : Branch := ⟨.d, "经鉴定属于危险房屋的", "房屋使用安全责任人", "按照危险房屋治理通知书提出的意见和期限完成治理，消除危险", ""⟩
theorem rule_e2a012d66b7d_20 (e) :
    evaluate check_e2a012d66b7d_20 e = .opposed ↔ Violated check_e2a012d66b7d_20 e :=
  conflict_iff _ _
example : tests check_e2a012d66b7d_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第三十五条（节选）　停车场经营管理者应当保障所获取的个人信息安全，不得侵害他人合法权益。
义务与禁止
-/
def check_ce0b4a0c23b1_35 : Branch := ⟨.db, "", "停车场经营管理者", "保障所获取的个人信息安全", "侵害他人合法权益"⟩
theorem rule_ce0b4a0c23b1_35 (e) :
    evaluate check_ce0b4a0c23b1_35 e = .opposed ↔ Violated check_ce0b4a0c23b1_35 e :=
  conflict_iff _ _
example : tests check_ce0b4a0c23b1_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第十九条（节选）　任何单位和个人应当遵守法律、法规关于水利工程保护的规定，不得从事影响水利工程运行、危害防洪安全、影响河势稳定和破坏水环境的活动。
义务与禁止
-/
def check_39f3af7ad3ce_19 : Branch := ⟨.db, "", "任何单位和个人", "遵守法律、法规关于水利工程保护的规定", "从事影响水利工程运行、危害防洪安全、影响河势稳定和破坏水环境的活动"⟩
theorem rule_39f3af7ad3ce_19 (e) :
    evaluate check_39f3af7ad3ce_19 e = .opposed ↔ Violated check_39f3af7ad3ce_19 e :=
  conflict_iff _ _
example : tests check_39f3af7ad3ce_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十四条（节选）　确需利用堤顶以及水闸、抽水站交通桥兼作道路的，应当经过技术论证，不得危及水利工程的安全和正常运行。
条件下的义务与禁止
-/
def check_39f3af7ad3ce_24 : Branch := ⟨.db, "确需利用堤顶以及水闸、抽水站交通桥兼作道路的", "", "经过技术论证", "危及水利工程的安全和正常运行"⟩
theorem rule_39f3af7ad3ce_24 (e) :
    evaluate check_39f3af7ad3ce_24 e = .opposed ↔ Violated check_39f3af7ad3ce_24 e :=
  conflict_iff _ _
example : tests check_39f3af7ad3ce_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十二条（节选）　建设、施工、工程监理等有关单位应当按照各自职责对施工现场消防产品和有防火性能要求的建筑构件、建筑材料、室内装修装饰材料查验合格证明并存档备查，不得使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑构件、建筑材料、室内装修装饰材料。
义务与禁止
-/
def check_499aab650e6e_12 : Branch := ⟨.db, "", "建设、施工、工程监理等有关单位", "按照各自职责对施工现场消防产品和有防火性能要求的建筑构件、建筑材料、室内装修装饰材料查验合格证明并存档备查", "使用不合格的消防产品、国家明令淘汰的消防产品和防火性能不符合消防安全要求的建筑构件、建筑材料、室内装修装饰材料"⟩
theorem rule_499aab650e6e_12 (e) :
    evaluate check_499aab650e6e_12 e = .opposed ↔ Violated check_499aab650e6e_12 e :=
  conflict_iff _ _
example : tests check_499aab650e6e_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十条（节选）　对厂房、仓库进行装修、改造或者改变用途的，应当符合消防安全要求，并依法办理相关审批手续。
条件下的两项义务
-/
def check_499aab650e6e_20 : Branch := ⟨.dd, "对厂房、仓库进行装修、改造或者改变用途的", "", "符合消防安全要求", "依法办理相关审批手续"⟩
theorem rule_499aab650e6e_20 (e) :
    evaluate check_499aab650e6e_20 e = .opposed ↔ Violated check_499aab650e6e_20 e :=
  conflict_iff _ _
example : tests check_499aab650e6e_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市生态环境损害赔偿程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084109b2e20d4
原文节选
第十二条（节选）　赔偿义务人同意磋商的，赔偿权利人指定的部门或者机构应当及时与赔偿义务人进行磋商；
分句条件义务
-/
def check_7e454b7ad512_12 : Branch := ⟨.d, "赔偿义务人同意磋商的", "赔偿权利人指定的部门或者机构", "及时与赔偿义务人进行磋商", ""⟩
theorem rule_7e454b7ad512_12 (e) :
    evaluate check_7e454b7ad512_12 e = .opposed ↔ Violated check_7e454b7ad512_12 e :=
  conflict_iff _ _
example : tests check_7e454b7ad512_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第三十八条（节选）　组织和个人参与政府投资、政府采购和招标投标、政府资金扶持、参评政府奖项等活动的，应当作出不侵犯他人知识产权的承诺，并在签订协议时约定违反承诺的责任。
条件下的两项义务
-/
def check_6d630212b1b1_38 : Branch := ⟨.dd, "组织和个人参与政府投资、政府采购和招标投标、政府资金扶持、参评政府奖项等活动的", "", "作出不侵犯他人知识产权的承诺", "在签订协议时约定违反承诺的责任"⟩
theorem rule_6d630212b1b1_38 (e) :
    evaluate check_6d630212b1b1_38 e = .opposed ↔ Violated check_6d630212b1b1_38 e :=
  conflict_iff _ _
example : tests check_6d630212b1b1_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第十条（节选）　确需变更的，应当按照规定程序报批。
分句条件义务
-/
def check_512384e65fdf_10 : Branch := ⟨.d, "确需变更的", "", "按照规定程序报批", ""⟩
theorem rule_512384e65fdf_10 (e) :
    evaluate check_512384e65fdf_10 e = .opposed ↔ Violated check_512384e65fdf_10 e :=
  conflict_iff _ _
example : tests check_512384e65fdf_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第十六条（节选）　轨道交通沿线及车站周边用地尚未出让或者划拨的，自然资源和规划主管部门应当将整体设计要求纳入土地的规划条件；
分句条件义务
-/
def check_512384e65fdf_16 : Branch := ⟨.d, "轨道交通沿线及车站周边用地尚未出让或者划拨的", "自然资源和规划主管部门", "将整体设计要求纳入土地的规划条件", ""⟩
theorem rule_512384e65fdf_16 (e) :
    evaluate check_512384e65fdf_16 e = .opposed ↔ Violated check_512384e65fdf_16 e :=
  conflict_iff _ _
example : tests check_512384e65fdf_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
