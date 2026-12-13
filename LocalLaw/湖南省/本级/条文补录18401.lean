import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第二十四条（节选）　大众传播媒介发布人力资源广告信息，应当查验委托人的营业执照（副本）或者设立批准文件，
首项明确行为的履行义务
-/
def check_06004adb6b71_24 : Rule :=
  ⟨"大众传播媒介发布人力资源广告信息，", "本分句依上下文确定的适用主体", "", "查验委托人的营业执照（副本）或者设立批准文件", .duty⟩
theorem rule_06004adb6b71_24 (e : Evidence) :
    review check_06004adb6b71_24 e = outcome check_06004adb6b71_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_06004adb6b71_24.context = .yes ∧ e.party check_06004adb6b71_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06004adb6b71_24.action = .yes ∧ qualification check_06004adb6b71_24 e = .yes :=
  review_iff check_06004adb6b71_24 e
example : tests check_06004adb6b71_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第二十二条（节选）　省人民代表大会常务委员会应当向社会公开代表建议、批评和意见内容，
首项明确行为的履行义务
-/
def check_78973d791531_22 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民代表大会常务委员会", "", "向社会公开代表建议、批评和意见内容", .duty⟩
theorem rule_78973d791531_22 (e : Evidence) :
    review check_78973d791531_22 e = outcome check_78973d791531_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_78973d791531_22.context = .yes ∧ e.party check_78973d791531_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78973d791531_22.action = .yes ∧ qualification check_78973d791531_22 e = .yes :=
  review_iff check_78973d791531_22 e
example : tests check_78973d791531_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128188817593e
原文节选
第二十一条（节选）　工资集体协商应当符合法律、法规规定，
首项明确行为的履行义务
-/
def check_89b834292f78_21 : Rule :=
  ⟨"工资集体协商", "本分句依上下文确定的适用主体", "", "符合法律、法规规定", .duty⟩
theorem rule_89b834292f78_21 (e : Evidence) :
    review check_89b834292f78_21 e = outcome check_89b834292f78_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_89b834292f78_21.context = .yes ∧ e.party check_89b834292f78_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_89b834292f78_21.action = .yes ∧ qualification check_89b834292f78_21 e = .yes :=
  review_iff check_89b834292f78_21 e
example : tests check_89b834292f78_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第八条（节选）　体育经营者应当建立健全保障体育经营活动安全的规章制度，
首项明确行为的履行义务
-/
def check_673dbdadd69f_8 : Rule :=
  ⟨"本条适用范围与共同条件", "体育经营者", "", "建立健全保障体育经营活动安全的规章制度", .duty⟩
theorem rule_673dbdadd69f_8 (e : Evidence) :
    review check_673dbdadd69f_8 e = outcome check_673dbdadd69f_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_673dbdadd69f_8.context = .yes ∧ e.party check_673dbdadd69f_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_673dbdadd69f_8.action = .yes ∧ qualification check_673dbdadd69f_8 e = .yes :=
  review_iff check_673dbdadd69f_8 e
example : tests check_673dbdadd69f_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第二十条（节选）　推广农村可再生能源新技术，必须进行试验，
首项明确行为的履行义务
-/
def check_3c4cde2b26c8_20 : Rule :=
  ⟨"推广农村可再生能源新技术，", "本分句依上下文确定的适用主体", "", "进行试验", .duty⟩
theorem rule_3c4cde2b26c8_20 (e : Evidence) :
    review check_3c4cde2b26c8_20 e = outcome check_3c4cde2b26c8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c4cde2b26c8_20.context = .yes ∧ e.party check_3c4cde2b26c8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c4cde2b26c8_20.action = .yes ∧ qualification check_3c4cde2b26c8_20 e = .yes :=
  review_iff check_3c4cde2b26c8_20 e
example : tests check_3c4cde2b26c8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第三十八条（节选）　对依法应当取得营业执照而无营业执照或者已被吊销营业执照，
首项明确行为的履行义务
-/
def check_869b89dc5a13_38 : Rule :=
  ⟨"对依法", "本分句依上下文确定的适用主体", "", "取得营业执照而无营业执照或者已被吊销营业执照", .duty⟩
theorem rule_869b89dc5a13_38 (e : Evidence) :
    review check_869b89dc5a13_38 e = outcome check_869b89dc5a13_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_869b89dc5a13_38.context = .yes ∧ e.party check_869b89dc5a13_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_869b89dc5a13_38.action = .yes ∧ qualification check_869b89dc5a13_38 e = .yes :=
  review_iff check_869b89dc5a13_38 e
example : tests check_869b89dc5a13_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三十五条（节选）　生产经营单位应当依法保障从业人员享有安全生产权利，
首项明确行为的履行义务
-/
def check_a33ab50857a3_35 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "依法", "保障从业人员享有安全生产权利", .duty⟩
theorem rule_a33ab50857a3_35 (e : Evidence) :
    review check_a33ab50857a3_35 e = outcome check_a33ab50857a3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a33ab50857a3_35.context = .yes ∧ e.party check_a33ab50857a3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a33ab50857a3_35.action = .yes ∧ qualification check_a33ab50857a3_35 e = .yes :=
  review_iff check_a33ab50857a3_35 e
example : tests check_a33ab50857a3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第十三条（节选）　省人民政府应当组织有关部门、行业组织和企业，
首项明确行为的履行义务
-/
def check_74c4c22163d5_13 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "组织有关部门、行业组织和企业", .duty⟩
theorem rule_74c4c22163d5_13 (e : Evidence) :
    review check_74c4c22163d5_13 e = outcome check_74c4c22163d5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_74c4c22163d5_13.context = .yes ∧ e.party check_74c4c22163d5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_74c4c22163d5_13.action = .yes ∧ qualification check_74c4c22163d5_13 e = .yes :=
  review_iff check_74c4c22163d5_13 e
example : tests check_74c4c22163d5_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第九条（节选）　从事公路建设项目的勘察、设计、施工、监理单位，必须依法取得相应的资格，
首项明确行为的履行义务
-/
def check_34628f8b2e6d_9 : Rule :=
  ⟨"从事公路建设项目的勘察、设计、施工、监理单位，", "本分句依上下文确定的适用主体", "依法", "取得相应的资格", .duty⟩
theorem rule_34628f8b2e6d_9 (e : Evidence) :
    review check_34628f8b2e6d_9 e = outcome check_34628f8b2e6d_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_34628f8b2e6d_9.context = .yes ∧ e.party check_34628f8b2e6d_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34628f8b2e6d_9.action = .yes ∧ qualification check_34628f8b2e6d_9 e = .yes :=
  review_iff check_34628f8b2e6d_9 e
example : tests check_34628f8b2e6d_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第十五条（节选）　承包方进行农村土地承包经营权流转，承包方或者第三方要求发包方提供协助的，发包方应当提供协助，
首项明确行为的履行义务
-/
def check_48c22238d545_15 : Rule :=
  ⟨"承包方进行农村土地承包经营权流转，承包方或者第三方要求发包方提供协助的，发包方", "本分句依上下文确定的适用主体", "", "提供协助", .duty⟩
theorem rule_48c22238d545_15 (e : Evidence) :
    review check_48c22238d545_15 e = outcome check_48c22238d545_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_48c22238d545_15.context = .yes ∧ e.party check_48c22238d545_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48c22238d545_15.action = .yes ∧ qualification check_48c22238d545_15 e = .yes :=
  review_iff check_48c22238d545_15 e
example : tests check_48c22238d545_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第三十二条（节选）　人民法院、人民检察院、公安机关、海关和工商行政管理部门依法没收的文物，应当登记造册，
首项明确行为的履行义务
-/
def check_62f449e0197c_32 : Rule :=
  ⟨"人民法院、人民检察院、公安机关、海关和工商行政管理部门依法没收的文物，", "本分句依上下文确定的适用主体", "", "登记造册", .duty⟩
theorem rule_62f449e0197c_32 (e : Evidence) :
    review check_62f449e0197c_32 e = outcome check_62f449e0197c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_62f449e0197c_32.context = .yes ∧ e.party check_62f449e0197c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_62f449e0197c_32.action = .yes ∧ qualification check_62f449e0197c_32 e = .yes :=
  review_iff check_62f449e0197c_32 e
example : tests check_62f449e0197c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十一条（节选）　食用林产品生产企业和农民专业合作经济组织应当建立生产记录，
首项明确行为的履行义务
-/
def check_476285bee129_11 : Rule :=
  ⟨"本条适用范围与共同条件", "食用林产品生产企业和农民专业合作经济组织", "", "建立生产记录", .duty⟩
theorem rule_476285bee129_11 (e : Evidence) :
    review check_476285bee129_11 e = outcome check_476285bee129_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_476285bee129_11.context = .yes ∧ e.party check_476285bee129_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_476285bee129_11.action = .yes ∧ qualification check_476285bee129_11 e = .yes :=
  review_iff check_476285bee129_11 e
example : tests check_476285bee129_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省森林防火若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016855db33810e02
原文节选
第二条（节选）　各级人民政府应当建立健全森林防火责任追究制度，
首项明确行为的履行义务
-/
def check_fed5621a1f4d_2 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "建立健全森林防火责任追究制度", .duty⟩
theorem rule_fed5621a1f4d_2 (e : Evidence) :
    review check_fed5621a1f4d_2 e = outcome check_fed5621a1f4d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_fed5621a1f4d_2.context = .yes ∧ e.party check_fed5621a1f4d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fed5621a1f4d_2.action = .yes ∧ qualification check_fed5621a1f4d_2 e = .yes :=
  review_iff check_fed5621a1f4d_2 e
example : tests check_fed5621a1f4d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939d11351844
原文节选
第六条（节选）　农业农村主管部门应当按照建设规划，
首项明确行为的履行义务
-/
def check_3b05063f65c1_6 : Rule :=
  ⟨"本条适用范围与共同条件", "农业农村主管部门", "", "按照建设规划", .duty⟩
theorem rule_3b05063f65c1_6 (e : Evidence) :
    review check_3b05063f65c1_6 e = outcome check_3b05063f65c1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b05063f65c1_6.context = .yes ∧ e.party check_3b05063f65c1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b05063f65c1_6.action = .yes ∧ qualification check_3b05063f65c1_6 e = .yes :=
  review_iff check_3b05063f65c1_6 e
example : tests check_3b05063f65c1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第六条（节选）　省人民政府和辖有民族自治地方的市人民政府及其所属有关部门，应当有计划地组织民族自治地方的科学技术工作者到经济、科技发达地区学习和培训，
首项明确行为的履行义务
-/
def check_704c6151e89b_6 : Rule :=
  ⟨"省人民政府和辖有民族自治地方的市人民政府及其所属有关部门，", "本分句依上下文确定的适用主体", "", "有计划地组织民族自治地方的科学技术工作者到经济、科技发达地区学习和培训", .duty⟩
theorem rule_704c6151e89b_6 (e : Evidence) :
    review check_704c6151e89b_6 e = outcome check_704c6151e89b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_704c6151e89b_6.context = .yes ∧ e.party check_704c6151e89b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_704c6151e89b_6.action = .yes ∧ qualification check_704c6151e89b_6 e = .yes :=
  review_iff check_704c6151e89b_6 e
example : tests check_704c6151e89b_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十六条（节选）　县级人民政府应当明确河道采砂现场管理机构，
首项明确行为的履行义务
-/
def check_21f949f58c39_26 : Rule :=
  ⟨"本条适用范围与共同条件", "县级人民政府", "", "明确河道采砂现场管理机构", .duty⟩
theorem rule_21f949f58c39_26 (e : Evidence) :
    review check_21f949f58c39_26 e = outcome check_21f949f58c39_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_21f949f58c39_26.context = .yes ∧ e.party check_21f949f58c39_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_21f949f58c39_26.action = .yes ∧ qualification check_21f949f58c39_26 e = .yes :=
  review_iff check_21f949f58c39_26 e
example : tests check_21f949f58c39_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十四条（节选）　公民向户籍所在地或者长期居住地乡镇人民政府、街道办事处申请出具经济困难证明的，乡镇人民政府、街道办事处应当在三个工作日内对申请人的家庭人口、就业情况等进行审查，
首项明确行为的履行义务
-/
def check_750fb3fb3356_14 : Rule :=
  ⟨"公民向户籍所在地或者长期居住地乡镇人民政府、街道办事处申请出具经济困难证明的", "乡镇人民政府、街道办事处", "", "在三个工作日内对申请人的家庭人口、就业情况等进行审查", .duty⟩
theorem rule_750fb3fb3356_14 (e : Evidence) :
    review check_750fb3fb3356_14 e = outcome check_750fb3fb3356_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_750fb3fb3356_14.context = .yes ∧ e.party check_750fb3fb3356_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_750fb3fb3356_14.action = .yes ∧ qualification check_750fb3fb3356_14 e = .yes :=
  review_iff check_750fb3fb3356_14 e
example : tests check_750fb3fb3356_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第二十七条（节选）　经营者以消费者购买商品或者接受有偿服务为条件提供的赠品、奖品或者免费服务，应当保证质量，
首项明确行为的履行义务
-/
def check_9719d3949c56_27 : Rule :=
  ⟨"经营者以消费者购买商品或者接受有偿服务为条件提供的赠品、奖品或者免费服务，", "本分句依上下文确定的适用主体", "", "保证质量", .duty⟩
theorem rule_9719d3949c56_27 (e : Evidence) :
    review check_9719d3949c56_27 e = outcome check_9719d3949c56_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_9719d3949c56_27.context = .yes ∧ e.party check_9719d3949c56_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9719d3949c56_27.action = .yes ∧ qualification check_9719d3949c56_27 e = .yes :=
  review_iff check_9719d3949c56_27 e
example : tests check_9719d3949c56_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第三十六条（节选）　物业服务企业应当按照物业服务合同、物业服务规范提供物业管理服务，
首项明确行为的履行义务
-/
def check_f6cb45b649f8_36 : Rule :=
  ⟨"本条适用范围与共同条件", "物业服务企业", "", "按照物业服务合同、物业服务规范提供物业管理服务", .duty⟩
theorem rule_f6cb45b649f8_36 (e : Evidence) :
    review check_f6cb45b649f8_36 e = outcome check_f6cb45b649f8_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6cb45b649f8_36.context = .yes ∧ e.party check_f6cb45b649f8_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6cb45b649f8_36.action = .yes ∧ qualification check_f6cb45b649f8_36 e = .yes :=
  review_iff check_f6cb45b649f8_36 e
example : tests check_f6cb45b649f8_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第九条（节选）　机关、团体、企业事业单位和其他组织应当加强对职工的法制教育，
首项明确行为的履行义务
-/
def check_786122e6c2d3_9 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业事业单位和其他组织", "", "加强对职工的法制教育", .duty⟩
theorem rule_786122e6c2d3_9 (e : Evidence) :
    review check_786122e6c2d3_9 e = outcome check_786122e6c2d3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_786122e6c2d3_9.context = .yes ∧ e.party check_786122e6c2d3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_786122e6c2d3_9.action = .yes ∧ qualification check_786122e6c2d3_9 e = .yes :=
  review_iff check_786122e6c2d3_9 e
example : tests check_786122e6c2d3_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第五十五条（节选）　省人民政府应当将重大科技基础设施的建设纳入年度基本建设投资计划，
首项明确行为的履行义务
-/
def check_93489db5f353_55 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "将重大科技基础设施的建设纳入年度基本建设投资计划", .duty⟩
theorem rule_93489db5f353_55 (e : Evidence) :
    review check_93489db5f353_55 e = outcome check_93489db5f353_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_93489db5f353_55.context = .yes ∧ e.party check_93489db5f353_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_93489db5f353_55.action = .yes ∧ qualification check_93489db5f353_55 e = .yes :=
  review_iff check_93489db5f353_55 e
example : tests check_93489db5f353_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省职业病防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6d4cd700d7d
原文节选
第六条（节选）　不具备配备专职或者兼职职业卫生医师和护士条件的，应当与依法取得相应资质认证的技术服务机构签订合同，
首项明确行为的履行义务
-/
def check_2d702b0d0b3c_6 : Rule :=
  ⟨"不具备配备专职或者兼职职业卫生医师和护士条件的，", "本分句依上下文确定的适用主体", "", "与依法取得相应资质认证的技术服务机构签订合同", .duty⟩
theorem rule_2d702b0d0b3c_6 (e : Evidence) :
    review check_2d702b0d0b3c_6 e = outcome check_2d702b0d0b3c_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d702b0d0b3c_6.context = .yes ∧ e.party check_2d702b0d0b3c_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d702b0d0b3c_6.action = .yes ∧ qualification check_2d702b0d0b3c_6 e = .yes :=
  review_iff check_2d702b0d0b3c_6 e
example : tests check_2d702b0d0b3c_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b295d5c43
原文节选
第十七条（节选）　血防区村（居）民委员会应当向村（居）民及流动人口宣传血防知识，
首项明确行为的履行义务
-/
def check_1d70a33be870_17 : Rule :=
  ⟨"本条适用范围与共同条件", "血防区村（居）民委员会", "", "向村（居）民及流动人口宣传血防知识", .duty⟩
theorem rule_1d70a33be870_17 (e : Evidence) :
    review check_1d70a33be870_17 e = outcome check_1d70a33be870_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_1d70a33be870_17.context = .yes ∧ e.party check_1d70a33be870_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1d70a33be870_17.action = .yes ∧ qualification check_1d70a33be870_17 e = .yes :=
  review_iff check_1d70a33be870_17 e
example : tests check_1d70a33be870_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbe3e58f5e61
原文节选
第五条（节选）　县级以上人民政府财政部门应当加强与审计、监察等部门的沟通，
首项明确行为的履行义务
-/
def check_08176057a61a_5 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府财政部门", "", "加强与审计、监察等部门的沟通", .duty⟩
theorem rule_08176057a61a_5 (e : Evidence) :
    review check_08176057a61a_5 e = outcome check_08176057a61a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_08176057a61a_5.context = .yes ∧ e.party check_08176057a61a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_08176057a61a_5.action = .yes ∧ qualification check_08176057a61a_5 e = .yes :=
  review_iff check_08176057a61a_5 e
example : tests check_08176057a61a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第二十四条（节选）　从事通用航空飞行活动的单位、个人在起飞和降落后，应当按照规定及时向飞行服务站通报起降信息，
首项明确行为的履行义务
-/
def check_32d2c9be3bea_24 : Rule :=
  ⟨"从事通用航空飞行活动的单位、个人在起飞和降落后，", "本分句依上下文确定的适用主体", "", "按照规定及时向飞行服务站通报起降信息", .duty⟩
theorem rule_32d2c9be3bea_24 (e : Evidence) :
    review check_32d2c9be3bea_24 e = outcome check_32d2c9be3bea_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_32d2c9be3bea_24.context = .yes ∧ e.party check_32d2c9be3bea_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32d2c9be3bea_24.action = .yes ∧ qualification check_32d2c9be3bea_24 e = .yes :=
  review_iff check_32d2c9be3bea_24 e
example : tests check_32d2c9be3bea_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第十七条（节选）　铁路线路安全保护区邻近区域的废品收购站、露天垃圾消纳点、堆放彩钢板等轻型材料的场所以及采用轻型材料搭建的建（构）筑物和广告牌、灯箱、塑料大棚等，其所有人、管理人或者使用人应当加强管理，
首项明确行为的履行义务
-/
def check_ae299a7a036a_17 : Rule :=
  ⟨"铁路线路安全保护区邻近区域的废品收购站、露天垃圾消纳点、堆放彩钢板等轻型材料的场所以及采用轻型材料搭建的建（构）筑物和广告牌、灯箱、塑料大棚等，其所有人、管理人或者使用人", "本分句依上下文确定的适用主体", "", "加强管理", .duty⟩
theorem rule_ae299a7a036a_17 (e : Evidence) :
    review check_ae299a7a036a_17 e = outcome check_ae299a7a036a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ae299a7a036a_17.context = .yes ∧ e.party check_ae299a7a036a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ae299a7a036a_17.action = .yes ∧ qualification check_ae299a7a036a_17 e = .yes :=
  review_iff check_ae299a7a036a_17 e
example : tests check_ae299a7a036a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第十六条（节选）　在长株潭城市群核心区建设具有区域性重大影响的建设项目，有关市人民政府或者省人民政府有关行政主管部门应当向两型社会建设试验区领导协调工作机构提出，
首项明确行为的履行义务
-/
def check_e14b7212c4f1_16 : Rule :=
  ⟨"在长株潭城市群核心区建设具有区域性重大影响的建设项目", "有关市人民政府或者省人民政府有关行政主管部门", "", "向两型社会建设试验区领导协调工作机构提出", .duty⟩
theorem rule_e14b7212c4f1_16 (e : Evidence) :
    review check_e14b7212c4f1_16 e = outcome check_e14b7212c4f1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e14b7212c4f1_16.context = .yes ∧ e.party check_e14b7212c4f1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e14b7212c4f1_16.action = .yes ∧ qualification check_e14b7212c4f1_16 e = .yes :=
  review_iff check_e14b7212c4f1_16 e
example : tests check_e14b7212c4f1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
